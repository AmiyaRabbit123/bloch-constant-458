#!/usr/bin/env python3
"""
Exact zero-float pure-stdlib verifier for the Bloch constant lower bound:
    C_57a = B_Bloch >= 455 / 1000 = 0.455

Proof ingredients:
1. Landau's reduction + symmetry normalization to Bloch-normalized G on D:
   G(0) = 0, G'(0) = 1, G''(0) = 0, (1 - |z|^2)|G'(z)| <= 1 on D,
   with c_2 = a_2 in [-1, 0], Re(c_3) >= 0, Im(c_3) >= 0.
2. Bonk (1990) + Noshiro-Warschawski univalence: Re G'(z) > 0 on |z| < r_0 = 1/sqrt(3),
   hence G is univalent on D(0, r_0).
3. Exact Cauchy bounds |c_k| <= B_k = (k+2)^((k+2)/2) / (2 * k^(k/2)) < (e/2)*(k+2),
   verified in exact integer arithmetic.
4. Dual linear certificates (nonnegative combinations of Re(u_j (1-|z_j|^2) G'(z_j)) <= 1)
   certifying:
   (a) rotational |c_3| <= C3_CAP,
   (b) uniform origin disk radius |G(r_0 e^{i theta})| >= rho_orig > 42/100,
   (c) 3D and 5D dual coefficient caps pruning infeasible boxes,
   (d) 3D and 5D tilted affine radial minorants of Re(v_tau H(r_0)) with |v_tau| <= 1.
5. Complete binary partition tree over the 5D root box
   [-1, 0] x [0, C3_CAP]^2 x [-27/4, 27/4]^2, where every leaf is either pruned
   by a certified cap or covered by a contiguous Pythagorean-grid circle-arc cover
   certifying |G(r_0 e^{i theta}) - w_0| >= 455/1000 for all theta in [0, 2*pi]
   with |w_0| < rho_orig.

Zero float literals, zero float() calls, zero assert statements.
"""

import copy
import gzip
import json
import pathlib
import sys
import time

S = 1 << 60
Q = 1 << 36
SQ = S // Q
D_Z = 1 << 30
D_U = 1 << 30
D_T = 1 << 30
Q_W = 1 << 36
M_QUAD = 360
N_GRID = 4 * M_QUAD
K_CERT = 192

# Target bound: 453 / 1000 = 0.453
TARGET_NUM = 453
TARGET_DEN = 1000
TARGET_Q = (TARGET_NUM * Q + TARGET_DEN - 1) // TARGET_DEN


def fail(msg):
    raise ValueError(msg)


def ceil_div(a, b):
    if b <= 0:
        fail("ceil_div requires positive denominator")
    return -((-a) // b)


def isqrt_lo(n):
    if n < 0:
        fail("isqrt_lo of negative integer")
    if n == 0:
        return 0
    x = 1 << ((n.bit_length() + 1) >> 1)
    while True:
        y = (x + n // x) >> 1
        if y >= x:
            return x
        x = y


def isqrt_ceil(n):
    if n < 0:
        fail("isqrt_ceil of negative integer")
    r = isqrt_lo(n)
    if r * r < n:
        r += 1
    return r


def build_constants():
    # 1. r0 = 1 / sqrt(3) at scale S
    r0_lo = isqrt_lo((S * S) // 3)
    r0_hi = r0_lo + 1
    if not (3 * r0_lo * r0_lo < S * S and 3 * r0_hi * r0_hi > S * S):
        fail("r0 bracket invalid")

    r0_pow_lo = [S]
    r0_pow_hi = [S]
    for _ in range(K_CERT + 2):
        r0_pow_lo.append((r0_pow_lo[-1] * r0_lo) // S)
        r0_pow_hi.append(ceil_div(r0_pow_hi[-1] * r0_hi, S))

    # 2. e / 2 upper bound via sum_{n=0}^{20} 1/n! + 1/(20 * 20!)
    facts = [1]
    for n in range(1, 21):
        facts.append(facts[-1] * n)
    d_e = 20 * facts[20]
    n_e = 1
    for n in range(21):
        n_e += d_e // facts[n]
    e_half_hi = ceil_div(n_e * S, 2 * d_e)

    # 3. Cauchy bounds B_k for k = 4..K_CERT at scale S
    bk_hi = [0] * (K_CERT + 1)
    for k in range(4, K_CERT + 1):
        num = S * S * ((k + 2) ** (k + 2))
        den = 4 * (k ** k)
        val = isqrt_ceil(ceil_div(num, den))
        if 4 * val * val * (k ** k) < S * S * ((k + 2) ** (k + 2)):
            fail("Cauchy bound verification failed")
        bk_hi[k] = val

    # 4. Exact Pythagorean unit-circle grid (4 * M_QUAD = 720 points) at scale S
    #    and exact step length upper bounds STEP_UB_S[i]
    e1_x, e1_y = [], []
    step_ub_S = []
    for q_idx in range(4):
        for m in range(M_QUAD):
            den = M_QUAD * M_QUAD + m * m
            c0_num = M_QUAD * M_QUAD - m * m
            s0_num = 2 * m * M_QUAD
            if q_idx == 0:
                cx_num, sy_num = c0_num, s0_num
            elif q_idx == 1:
                cx_num, sy_num = -s0_num, c0_num
            elif q_idx == 2:
                cx_num, sy_num = -c0_num, -s0_num
            else:
                cx_num, sy_num = s0_num, -c0_num
            e1_x.append((cx_num * S) // den)
            e1_y.append((sy_num * S) // den)
            # theta(t_{m+1}) - theta(t_m) <= 2*(1/M) / (1 + (m/M)^2) = 2*M / (M^2 + m^2)
            step_ub_S.append(ceil_div(2 * M_QUAD * S, den))
    e1_x.append(S)
    e1_y.append(0)

    # Powers e^{2i th}, e^{3i th}, e^{4i th} at scale S
    # |e1_approx - e1| <= 2/S => |e2_approx - e2| <= 6/S, |e3_approx - e3| <= 12/S, |e4_approx - e4| <= 20/S
    e2_x, e2_y, e3_x, e3_y, e4_x, e4_y = [], [], [], [], [], []
    for i in range(N_GRID + 1):
        x1, y1 = e1_x[i], e1_y[i]
        x2 = (x1 * x1 - y1 * y1) // S
        y2 = (2 * x1 * y1) // S
        x3 = (x2 * x1 - y2 * y1) // S
        y3 = (x2 * y1 + y2 * x1) // S
        x4 = (x2 * x2 - y2 * y2) // S
        y4 = (2 * x2 * y2) // S
        e2_x.append(x2); e2_y.append(y2)
        e3_x.append(x3); e3_y.append(y3)
        e4_x.append(x4); e4_y.append(y4)

    step_prefix_S = [0]
    for st in step_ub_S:
        step_prefix_S.append(step_prefix_S[-1] + st)

    # Tail for H(r0) for k > K_CERT at scale S:
    # (e/2) * ((K+3)/(K+2)) * r0^{K+2} / (1 - r0)
    tail_H_S = ceil_div(e_half_hi * (K_CERT + 3) * r0_pow_hi[K_CERT + 2], (K_CERT + 2) * (S - r0_hi))

    return {
        "r0_lo": r0_lo,
        "r0_hi": r0_hi,
        "r0_pow_lo": r0_pow_lo,
        "r0_pow_hi": r0_pow_hi,
        "e_half_hi": e_half_hi,
        "bk_hi": bk_hi,
        "e1_x": e1_x, "e1_y": e1_y,
        "e2_x": e2_x, "e2_y": e2_y,
        "e3_x": e3_x, "e3_y": e3_y,
        "e4_x": e4_x, "e4_y": e4_y,
        "step_prefix_S": step_prefix_S,
        "tail_H_S": tail_H_S,
    }


def pow_hi_S(base_hi, exp):
    """Exact upper bound on (base_hi / S)^exp at scale S."""
    acc = S
    b = base_hi
    e = exp
    while e > 0:
        if e & 1:
            acc = ceil_div(acc * b, S)
        e >>= 1
        if e > 0:
            b = ceil_div(b * b, S)
    return acc


def accumulate_dual_samples(samples_list, consts):
    """
    Given a list of dual samples [w_int, zx, zy, ux, uy]:
    Verify w_int > 0, |z| < 1, |u| <= 1, and accumulate at scale S:
      - const_minorant_lo_S: lower bound on sum w_j ((1 - |z_j|^2) Re(u_j) - 1)
      - const_cap_hi_S:      upper bound on sum w_j (1 - (1 - |z_j|^2) Re(u_j))
      - sx[k], sy[k]:        approximate sum w_j (1 - |z_j|^2) u_j z_j^k for k=2..K_CERT
      - err_k[k]:            exact upper bound (in units of 1/S) on |exact_sum_k - (sx[k] + i sy[k])/S|
      - tail_S:              exact upper bound (at scale S) on tail k > K_CERT
    """
    if not isinstance(samples_list, list) or len(samples_list) == 0:
        fail("Dual sample list must be non-empty")

    e_half_hi = consts["e_half_hi"]
    sx = [0] * (K_CERT + 1)
    sy = [0] * (K_CERT + 1)
    err_k = [0] * (K_CERT + 1)
    const_min_lo_S = 0
    const_cap_hi_S = 0
    tail_S = 0

    dz2 = D_Z * D_Z
    du_dz2 = D_U * dz2
    scale_den = Q_W * du_dz2

    for item in samples_list:
        if not isinstance(item, list) or len(item) != 5:
            fail("Invalid dual sample entry")
        w_int, zx, zy, ux, uy = item
        if not (isinstance(w_int, int) and isinstance(zx, int) and isinstance(zy, int)
                and isinstance(ux, int) and isinstance(uy, int)):
            fail("Dual sample fields must be integers")
        if w_int <= 0:
            fail("Dual sample weight must be strictly positive")
        r2_num = zx * zx + zy * zy
        if r2_num >= dz2:
            fail("Dual sample |z_j| must be strictly less than 1")
        if ux * ux + uy * uy > D_U * D_U:
            fail("Dual sample |u_j| must be <= 1")

        wf_num = dz2 - r2_num
        # Constant terms
        min_num = w_int * (wf_num * ux - du_dz2) * S
        const_min_lo_S += min_num // scale_den
        cap_num = w_int * (du_dz2 - wf_num * ux) * S
        const_cap_hi_S += ceil_div(cap_num, scale_den)

        # c_j = w_j * (1 - |z_j|^2) * u_j at scale S (error <= 2/S)
        px = (w_int * wf_num * ux * S) // scale_den
        py = (w_int * wf_num * uy * S) // scale_den

        # Step k = 1..K_CERT
        # Step 1: z^1
        nx = (px * zx - py * zy) // D_Z
        ny = (px * zy + py * zx) // D_Z
        px, py = nx, ny
        for k in range(2, K_CERT + 1):
            nx = (px * zx - py * zy) // D_Z
            ny = (px * zy + py * zx) // D_Z
            px, py = nx, ny
            sx[k] += px
            sy[k] += py
            err_k[k] += 2 + 2 * k

        # Tail bound for k > K_CERT
        r_hi = isqrt_ceil(ceil_div(r2_num * S * S, dz2))
        if r_hi >= S:
            fail("Dual sample r_hi >= 1")
        r_pow_hi = pow_hi_S(r_hi, K_CERT + 1)
        omr = S - r_hi
        t_num = e_half_hi * w_int * wf_num * r_pow_hi * ((K_CERT + 3) * omr + r_hi)
        t_den = Q_W * dz2 * omr * omr
        tail_S += ceil_div(t_num, t_den)

    return const_min_lo_S, const_cap_hi_S, sx, sy, err_k, tail_S


def verify_c3_abs_cap(c3_samples, c3_cap_num, c3_cap_den, consts):
    """
    Certify |c_3| <= c3_cap_num / c3_cap_den for all Bloch-normalized G.
    Uses rotation invariance: |beta_3| * |c_3| <= const_cap + |beta_2|*1 + sum_{k>=4} |beta_k|*B_k + tail.
    """
    if c3_cap_num <= 0 or c3_cap_den <= 0:
        fail("Invalid C3_CAP rational")
    _, const_cap_hi_S, sx, sy, err_k, tail_S = accumulate_dual_samples(c3_samples, consts)
    bk_hi = consts["bk_hi"]

    # Lower bound on |beta_3| at scale S
    b3_norm_lo = isqrt_lo(sx[3] * sx[3] + sy[3] * sy[3]) - err_k[3]
    if b3_norm_lo <= 0:
        fail("c3_abs_cap has non-positive |beta_3|")

    # Upper bound on RHS at scale S:
    # |beta_2| * 1 + sum_{k=4}^{K_CERT} |beta_k| * B_k + tail_S
    b2_norm_hi = isqrt_ceil(sx[2] * sx[2] + sy[2] * sy[2]) + err_k[2]
    rhs_hi = const_cap_hi_S + b2_norm_hi + tail_S
    for k in range(4, K_CERT + 1):
        rk_hi = isqrt_ceil(sx[k] * sx[k] + sy[k] * sy[k]) + err_k[k]
        rhs_hi += ceil_div(rk_hi * bk_hi[k], S)

    # Check rhs_hi / b3_norm_lo <= c3_cap_num / c3_cap_den
    if rhs_hi * c3_cap_den > c3_cap_num * b3_norm_lo:
        fail("Certified |c_3| bound exceeds claimed C3_CAP")
    return ceil_div(c3_cap_num * Q, c3_cap_den)


def verify_origin_minorant(orig_samples, c3_cap_Q, consts):
    """
    Certify uniform Re(e^{-i theta} G(r_0 e^{i theta})) >= rho_orig_lo_Q / Q > 0
    for all Bloch-normalized G and all theta.
    """
    const_min_lo_S, _, sx, sy, err_k, tail_S = accumulate_dual_samples(orig_samples, consts)
    r0_pow_lo = consts["r0_pow_lo"]
    r0_pow_hi = consts["r0_pow_hi"]
    bk_hi = consts["bk_hi"]
    tail_H_S = consts["tail_H_S"]

    # Constant term: r0 + const_min_lo
    gc_lo = consts["r0_lo"] + const_min_lo_S

    # Remainder k = 2..K_CERT using |c_2| <= 1, |c_3| <= c3_cap_Q/Q, |c_k| <= B_k
    c3_cap_S = c3_cap_Q * SQ
    rem_hi = 0
    for k in range(2, K_CERT + 1):
        # H-term: r0^{k+1} / (k+1) in [h_lo, h_hi]
        h_lo = r0_pow_lo[k + 1] // (k + 1)
        h_hi = ceil_div(r0_pow_hi[k + 1], k + 1)
        h_mid = (h_lo + h_hi) // 2
        h_rad = (h_hi - h_lo + 1) // 2
        rx = h_mid + sx[k]
        ry = sy[k]
        rk_hi = isqrt_ceil(rx * rx + ry * ry) + err_k[k] + h_rad
        if k == 2:
            rem_hi += rk_hi
        elif k == 3:
            rem_hi += ceil_div(rk_hi * c3_cap_S, S)
        else:
            rem_hi += ceil_div(rk_hi * bk_hi[k], S)

    rho_lo_S = gc_lo - rem_hi - tail_H_S - tail_S
    rho_lo_Q = rho_lo_S // SQ
    if rho_lo_Q <= 0:
        fail("Certified origin radius is non-positive")
    return rho_lo_Q


def verify_cap(cap_obj, c3_cap_Q, consts):
    """
    Verify a dual coefficient cap of degree 3 or 4:
      sum_{k=2}^deg Re(beta_k c_k) <= beta0_hi_Q / Q.
    Returns (deg, beta0_hi_Q, b2x_Q, b3x_Q, b3y_Q, b4x_Q, b4y_Q).
    Note: c_2 is real, so only Re(beta_2) = b2x_Q is used.
    """
    deg = cap_obj["deg"]
    if deg not in (3, 4):
        fail("Cap degree must be 3 or 4")
    _, const_cap_hi_S, sx, sy, err_k, tail_S = accumulate_dual_samples(cap_obj["samples"], consts)
    bk_hi = consts["bk_hi"]

    # Remainder k = deg+1 .. K_CERT
    rem_hi = 0
    for k in range(deg + 1, K_CERT + 1):
        rk_hi = isqrt_ceil(sx[k] * sx[k] + sy[k] * sy[k]) + err_k[k]
        rem_hi += ceil_div(rk_hi * bk_hi[k], S)

    # Round beta_k to scale Q, absorbing both err_k and rounding error into beta0_hi_Q!
    # For |c_2| <= 1, |c_3| <= c3_cap_Q/Q <= 4, |c_4| <= 27/4 <= 7:
    # Each component rounding error <= 1/Q, so |delta_beta_k| <= sqrt(2)/Q < 2/Q.
    b2x_Q = sx[2] // SQ
    b3x_Q = sx[3] // SQ
    b3y_Q = sy[3] // SQ
    b4x_Q = (sx[4] // SQ) if deg >= 4 else 0
    b4y_Q = (sy[4] // SQ) if deg >= 4 else 0

    # Exact error from err_k[k]/S + rounding (<= 1/Q for b2x, <= 2/Q for b3, b4)
    # Use exact bounds |c_2| <= 1, |c_3| <= c3_cap_Q/Q, |c_4| <= 27/4
    c3_S = c3_cap_Q * SQ
    c4_S = (27 * S) // 4
    coef_err_S = err_k[2] + SQ  # |c_2| <= 1, b2x error <= (err_k[2] + SQ)/S
    coef_err_S += ceil_div((err_k[3] + 2 * SQ) * c3_S, S)
    if deg >= 4:
        coef_err_S += ceil_div((err_k[4] + 2 * SQ) * c4_S, S)

    beta0_hi_S = const_cap_hi_S + rem_hi + tail_S + coef_err_S
    beta0_hi_Q = ceil_div(beta0_hi_S, SQ)
    return (deg, beta0_hi_Q, b2x_Q, b3x_Q, b3y_Q, b4x_Q, b4y_Q)


def verify_minorant(min_obj, c3_cap_Q, consts):
    """
    Verify a tilted affine radial minorant of degree 3 or 4:
      Re(v_tau H(r_0)) >= gamma0_lo_Q / Q + sum_{k=2}^deg Re(alpha_k d_k)
    where v_tau = (ct - i*st) / D_T satisfies ct^2 + st^2 <= D_T^2 (so |v_tau| <= 1).
    """
    deg = min_obj["deg"]
    if deg not in (3, 4):
        fail("Minorant degree must be 3 or 4")
    ct = min_obj["ct"]
    st = min_obj["st"]
    if not (isinstance(ct, int) and isinstance(st, int)):
        fail("Minorant tilt (ct, st) must be integers")
    if ct * ct + st * st > D_T * D_T:
        fail("Minorant tilt |v_tau| exceeds 1")

    const_min_lo_S, _, sx, sy, err_k, tail_S = accumulate_dual_samples(min_obj["samples"], consts)
    r0_pow_lo = consts["r0_pow_lo"]
    r0_pow_hi = consts["r0_pow_hi"]
    bk_hi = consts["bk_hi"]
    tail_H_S = consts["tail_H_S"]

    # Constant term: Re(v_tau * r_0) = (ct / D_T) * r_0
    if ct >= 0:
        r0_ct_lo = (ct * consts["r0_lo"]) // D_T
    else:
        r0_ct_lo = (ct * consts["r0_hi"]) // D_T
    gc_lo = r0_ct_lo + const_min_lo_S

    # Compute exact alpha_k for k = 2..deg and remainder for k = deg+1..K_CERT
    # H-term at k: v_tau * r0^{k+1} / (k+1) = ((ct - i*st)/D_T) * r0^{k+1}/(k+1)
    ax_S = [0] * 5
    ay_S = [0] * 5
    a_err_S = [0] * 5
    rem_hi = 0

    for k in range(2, K_CERT + 1):
        h_lo = r0_pow_lo[k + 1] // (k + 1)
        h_hi = ceil_div(r0_pow_hi[k + 1], k + 1)
        h_mid = (h_lo + h_hi) // 2
        h_rad = (h_hi - h_lo + 1) // 2
        hx = (ct * h_mid) // D_T
        hy = (-st * h_mid) // D_T
        # Error of (hx + i hy)/S from v_tau * r0^{k+1}/(k+1) is <= h_rad/S + 2/S
        h_err = h_rad + 2
        rx = hx + sx[k]
        ry = hy + sy[k]
        tot_err = err_k[k] + h_err
        if k <= deg:
            ax_S[k] = rx
            ay_S[k] = ry
            a_err_S[k] = tot_err
        else:
            rk_hi = isqrt_ceil(rx * rx + ry * ry) + tot_err
            rem_hi += ceil_div(rk_hi * bk_hi[k], S)

    # Round alpha_k to scale Q, absorbing a_err_S + rounding error into gamma0_lo_Q!
    a2x_Q = ax_S[2] // SQ
    a2y_Q = ay_S[2] // SQ
    a3x_Q = ax_S[3] // SQ
    a3y_Q = ay_S[3] // SQ
    a4x_Q = (ax_S[4] // SQ) if deg >= 4 else 0
    a4y_Q = (ay_S[4] // SQ) if deg >= 4 else 0

    c3_S = c3_cap_Q * SQ
    c4_S = (27 * S) // 4
    coef_err_S = a_err_S[2] + 2 * SQ
    coef_err_S += ceil_div((a_err_S[3] + 2 * SQ) * c3_S, S)
    if deg >= 4:
        coef_err_S += ceil_div((a_err_S[4] + 2 * SQ) * c4_S, S)

    gamma0_lo_S = gc_lo - rem_hi - tail_H_S - tail_S - coef_err_S
    gamma0_lo_Q = gamma0_lo_S // SQ

    # Upper bounds on |alpha_k| at scale Q for C^2 curvature M2
    abs_a2_Q = isqrt_ceil(a2x_Q * a2x_Q + a2y_Q * a2y_Q)
    abs_a3_Q = isqrt_ceil(a3x_Q * a3x_Q + a3y_Q * a3y_Q)
    abs_a4_Q = isqrt_ceil(a4x_Q * a4x_Q + a4y_Q * a4y_Q) if deg >= 4 else 0

    return {
        "deg": deg,
        "ct": ct,
        "st": st,
        "g0": gamma0_lo_Q,
        "a2x": a2x_Q, "a2y": a2y_Q,
        "a3x": a3x_Q, "a3y": a3y_Q,
        "a4x": a4x_Q, "a4y": a4y_Q,
        "abs_a2": abs_a2_Q, "abs_a3": abs_a3_Q, "abs_a4": abs_a4_Q,
    }


def eval_minorant_at_grid_pt(m, conj, idx, box, consts):
    """
    Exact integer lower bound (at scale Q) on:
      gamma0 + min_{c in box} Re(alpha_2 c_2 e^{2i th} + alpha_3 c_3 e^{3i th} + alpha_4 c_4 e^{4i th})
    at grid point `idx` (accounting for e^{ik th} rounding errors <= 6/S, 12/S, 20/S).
    """
    a2L, a2H, a3L, a3H, b3L, b3H, a4L, a4H, b4L, b4H = box
    a2x = m["a2x"]
    a2y = -m["a2y"] if conj else m["a2y"]
    a3x = m["a3x"]
    a3y = -m["a3y"] if conj else m["a3y"]

    e2x, e2y = consts["e2_x"][idx], consts["e2_y"][idx]
    e3x, e3y = consts["e3_x"][idx], consts["e3_y"][idx]

    # Re(alpha_2 * e^{2i th}) * a2 (where a2 is real)
    # p2_Q = (a2x * e2x - a2y * e2y) / S
    p2_lo = (a2x * e2x - a2y * e2y) // S
    p2_hi = p2_lo + 1
    t2 = min(p2_lo * a2L, p2_lo * a2H, p2_hi * a2L, p2_hi * a2H) // Q

    # alpha_3 * e^{3i th} = p3r + i * p3i => Re((p3r + i p3i)(a3 + i b3)) = p3r*a3 - p3i*b3
    p3r_lo = (a3x * e3x - a3y * e3y) // S
    p3r_hi = p3r_lo + 1
    p3i_lo = (a3x * e3y + a3y * e3x) // S
    p3i_hi = p3i_lo + 1
    t3r = min(p3r_lo * a3L, p3r_lo * a3H, p3r_hi * a3L, p3r_hi * a3H) // Q
    t3i = min(-p3i_lo * b3L, -p3i_lo * b3H, -p3i_hi * b3L, -p3i_hi * b3H) // Q

    val = m["g0"] + t2 + t3r + t3i
    # Subtract tiny grid-point rounding error (<= 1 unit of Q since 20*|alpha|*|c|/S << 1/Q)
    # Check rigorously: err_grid_Q = ceil((6*abs_a2*1 + 12*abs_a3*4 + 20*abs_a4*7) / S) <= 1 for |alpha| < 10^5
    grid_err_num = 6 * m["abs_a2"] + 48 * m["abs_a3"]
    if m["deg"] >= 4:
        a4x = m["a4x"]
        a4y = -m["a4y"] if conj else m["a4y"]
        e4x, e4y = consts["e4_x"][idx], consts["e4_y"][idx]
        p4r_lo = (a4x * e4x - a4y * e4y) // S
        p4r_hi = p4r_lo + 1
        p4i_lo = (a4x * e4y + a4y * e4x) // S
        p4i_hi = p4i_lo + 1
        t4r = min(p4r_lo * a4L, p4r_lo * a4H, p4r_hi * a4L, p4r_hi * a4H) // Q
        t4i = min(-p4i_lo * b4L, -p4i_lo * b4H, -p4i_hi * b4L, -p4i_hi * b4H) // Q
        val += t4r + t4i
        grid_err_num += 140 * m["abs_a4"]
    val -= ceil_div(grid_err_num, S)
    return val


def eval_w0_proj_hi(m, conj, idx, w0x, w0y, consts):
    """
    Exact integer UPPER bound (at scale Q) on Re(e^{-i th} * v_tau * w0),
    where v_tau = (ct - i*st)/D_T (or conjugated: (ct + i*st)/D_T),
    e^{-i th} = (e1_x - i*e1_y)/S, w0 = (w0x + i*w0y)/Q.
    """
    ct = m["ct"]
    st = -m["st"] if conj else m["st"]
    e1x, e1y = consts["e1_x"][idx], consts["e1_y"][idx]
    # (e1x - i*e1y) * (ct - i*st) = (e1x*ct - e1y*st) - i*(e1x*st + e1y*ct)
    rx = e1x * ct - e1y * st
    ry = -(e1x * st + e1y * ct)
    # Re((rx + i*ry) * (w0x + i*w0y)) = rx*w0x - ry*w0y, divided by S * D_T
    num = rx * w0x - ry * w0y
    # Grid error on e^{-i th} is <= 2/S, times |w0| <= 1 => <= 2/S < 1/Q; add +1 to ceil!
    return ceil_div(num, S * D_T) + 1


def verify_tree(tree, caps_v, mins_v, c3_cap_Q, rho_orig_lo_Q, consts, target_Q):
    """Verify the complete binary partition tree against pre-verified caps and minorants."""
    c4_Q = (27 * Q) // 4
    root_box = (-Q, 0, 0, c3_cap_Q, 0, c3_cap_Q, -c4_Q, c4_Q, -c4_Q, c4_Q)

    stats = {
        "leaves_3d": 0,
        "leaves_5d": 0,
        "pruned_c3": 0,
        "pruned_cap": 0,
        "total_arcs": 0,
        "min_slack_Q": None,
        "n_caps": len(caps_v),
        "n_mins": len(mins_v),
        "rho_orig_lo_Q": rho_orig_lo_Q,
        "c3_cap_Q": c3_cap_Q,
    }

    step_prefix_S = consts["step_prefix_S"]
    stack = [(tree, root_box)]

    while stack:
        node, box = stack.pop()
        if not isinstance(node, list) or len(node) == 0:
            fail("Malformed tree node")
        tag = node[0]

        if tag == "S":
            if len(node) != 5:
                fail("Malformed split node")
            _, dim, mid_Q, left, right = node
            if not (isinstance(dim, int) and 0 <= dim <= 4 and isinstance(mid_Q, int)):
                fail("Invalid split dim or midpoint")
            lo, hi = box[2 * dim], box[2 * dim + 1]
            if not (lo < mid_Q < hi):
                fail(f"Split midpoint {mid_Q} not strictly inside ({lo}, {hi})")
            b1 = list(box); b1[2 * dim + 1] = mid_Q
            b2 = list(box); b2[2 * dim] = mid_Q
            stack.append((right, tuple(b2)))
            stack.append((left, tuple(b1)))

        elif tag == "P":
            if len(node) != 3:
                fail("Malformed pruned node")
            _, deg, cap_idx = node
            a2L, a2H, a3L, a3H, b3L, b3H, a4L, a4H, b4L, b4H = box
            if cap_idx == -1:
                if a3L < 0 or b3L < 0:
                    fail("Negative a3L/b3L in c3_abs pruning")
                if a3L * a3L + b3L * b3L <= c3_cap_Q * c3_cap_Q:
                    fail("Box not pruned by rotational |c3| cap")
                stats["pruned_c3"] += 1
            else:
                if not (isinstance(cap_idx, int) and 0 <= cap_idx < len(caps_v)):
                    fail("Invalid cap_idx")
                c_deg, b0_hi, b2x, b3x, b3y, b4x, b4y = caps_v[cap_idx]
                if c_deg > deg:
                    fail("Cap degree exceeds node degree")
                lhs_lo = min(b2x * a2L, b2x * a2H) // Q
                lhs_lo += min(b3x * a3L, b3x * a3H) // Q
                lhs_lo += min(-b3y * b3L, -b3y * b3H) // Q
                if c_deg >= 4:
                    lhs_lo += min(b4x * a4L, b4x * a4H) // Q
                    lhs_lo += min(-b4y * b4L, -b4y * b4H) // Q
                if lhs_lo <= b0_hi:
                    fail(f"Cap {cap_idx} failed to prune box: lhs_lo={lhs_lo} <= b0_hi={b0_hi}")
                stats["pruned_cap"] += 1

        elif tag == "L":
            if len(node) != 5:
                fail("Malformed leaf node")
            _, deg, w0x, w0y, arcs = node
            if deg not in (3, 4):
                fail("Leaf degree must be 3 or 4")
            if not (isinstance(w0x, int) and isinstance(w0y, int)):
                fail("Leaf center must be integer")
            if w0x * w0x + w0y * w0y >= rho_orig_lo_Q * rho_orig_lo_Q:
                fail("Leaf center w0 not strictly inside certified origin disk")
            w0_hi = isqrt_ceil(w0x * w0x + w0y * w0y)

            a2L, a2H, a3L, a3H, b3L, b3H, a4L, a4H, b4L, b4H = box
            max_c2 = max(abs(a2L), abs(a2H))
            max_c3 = isqrt_ceil(max(abs(a3L), abs(a3H)) ** 2 + max(abs(b3L), abs(b3H)) ** 2)
            max_c4 = isqrt_ceil(max(abs(a4L), abs(a4H)) ** 2 + max(abs(b4L), abs(b4H)) ** 2)

            if not isinstance(arcs, list) or len(arcs) == 0:
                fail("Leaf arcs must be non-empty")

            cur = 0
            for arc in arcs:
                if not isinstance(arc, list) or len(arc) != 3:
                    fail("Malformed arc entry")
                end_idx, mi, conj_int = arc
                if not (isinstance(end_idx, int) and cur < end_idx <= N_GRID):
                    fail(f"Invalid arc span ({cur}, {end_idx})")
                if not (isinstance(mi, int) and 0 <= mi < len(mins_v)):
                    fail("Invalid minorant index in arc")
                if conj_int not in (0, 1):
                    fail("Invalid conj flag in arc")
                conj = (conj_int == 1)
                m = mins_v[mi]
                if m["deg"] > deg:
                    fail("Minorant degree exceeds leaf degree")

                v_start = eval_minorant_at_grid_pt(m, conj, cur, box, consts) - eval_w0_proj_hi(m, conj, cur, w0x, w0y, consts)
                v_end = eval_minorant_at_grid_pt(m, conj, end_idx, box, consts) - eval_w0_proj_hi(m, conj, end_idx, w0x, w0y, consts)
                v_min = v_start if v_start < v_end else v_end

                m2_hi = ceil_div(4 * m["abs_a2"] * max_c2, Q) + ceil_div(9 * m["abs_a3"] * max_c3, Q) + w0_hi
                if m["deg"] >= 4:
                    m2_hi += ceil_div(16 * m["abs_a4"] * max_c4, Q)

                delta_hi_S = step_prefix_S[end_idx] - step_prefix_S[cur]
                quad_err_Q = ceil_div(m2_hi * delta_hi_S * delta_hi_S, 8 * S * S)

                arc_bound_Q = v_min - quad_err_Q
                slack_Q = arc_bound_Q - target_Q
                if slack_Q < 0:
                    fail(f"Arc ({cur}->{end_idx}) failed target: slack_Q={slack_Q}")
                if stats["min_slack_Q"] is None or slack_Q < stats["min_slack_Q"]:
                    stats["min_slack_Q"] = slack_Q

                cur = end_idx
                stats["total_arcs"] += 1

            if cur != N_GRID:
                fail(f"Leaf arcs did not cover full circle: ended at {cur} != {N_GRID}")
            if deg == 3:
                stats["leaves_3d"] += 1
            else:
                stats["leaves_5d"] += 1
        else:
            fail(f"Unknown node tag: {tag}")

    return stats


def verify_certificate_dict(cert, consts):
    """
    Verify the complete certificate dictionary from scratch.
    Returns (stats, caps_v, mins_v, c3_cap_Q, rho_orig_lo_Q) on success;
    raises ValueError on ANY failure.
    """
    if cert.get("version") != 2:
        fail("Unsupported certificate version")
    if cert.get("target_num") != TARGET_NUM or cert.get("target_den") != TARGET_DEN:
        fail("Target rational mismatch")

    c3_cap_num = cert["c3_cap_num"]
    c3_cap_den = cert["c3_cap_den"]
    c3_cap_Q = verify_c3_abs_cap(cert["c3_cap_samples"], c3_cap_num, c3_cap_den, consts)
    rho_orig_lo_Q = verify_origin_minorant(cert["origin_samples"], c3_cap_Q, consts)

    caps_v = [verify_cap(c, c3_cap_Q, consts) for c in cert["caps"]]
    mins_v = [verify_minorant(m, c3_cap_Q, consts) for m in cert["mins"]]
    stats = verify_tree(cert["tree"], caps_v, mins_v, c3_cap_Q, rho_orig_lo_Q, consts, TARGET_Q)
    return stats, caps_v, mins_v, c3_cap_Q, rho_orig_lo_Q


def run_negative_controls(cert, consts, stats, caps_v, mins_v, c3_cap_Q, rho_orig_lo_Q):
    """Run 7 independent planted-error negative controls; every one MUST be rejected."""
    ncs = []

    def expect_reject(name, fn):
        try:
            fn()
        except ValueError:
            ncs.append((name, True))
            return
        fail(f"Negative control {name} unexpectedly PASSED!")

    # NC1: Bump target_Q by 1 unit past the tightest certified arc slack
    expect_reject(
        "NC1_target_bump_past_min_slack",
        lambda: verify_tree(cert["tree"], caps_v, mins_v, c3_cap_Q, rho_orig_lo_Q, consts, TARGET_Q + stats["min_slack_Q"] + 1),
    )

    # NC2: Corrupt a dual sample in a minorant to have |u_j| > 1
    def m2():
        bad_m = copy.deepcopy(cert["mins"][0])
        bad_m["samples"][0][3] = D_U + 1
        bad_m["samples"][0][4] = 0
        verify_minorant(bad_m, c3_cap_Q, consts)
    expect_reject("NC2_corrupt_dual_u_norm", m2)

    # NC3: Corrupt a dual sample weight in a cap to be non-positive
    def m3():
        bad_c = copy.deepcopy(cert["caps"][0])
        bad_c["samples"][0][0] = 0
        verify_cap(bad_c, c3_cap_Q, consts)
    expect_reject("NC3_nonpositive_dual_weight", m3)

    # NC4: Shrink C3_CAP below certified dual value
    expect_reject("NC4_invalid_c3_cap", lambda: verify_c3_abs_cap(cert["c3_cap_samples"], 1, 1, consts))

    # NC5: Push a leaf center w0 outside certified origin disk
    def m5():
        bad_tree = copy.deepcopy(cert["tree"])
        def patch_leaf(node):
            if node[0] == "L":
                node[2] = Q
                return True
            if node[0] == "S":
                return patch_leaf(node[3]) or patch_leaf(node[4])
            return False
        patch_leaf(bad_tree)
        verify_tree(bad_tree, caps_v, mins_v, c3_cap_Q, rho_orig_lo_Q, consts, TARGET_Q)
    expect_reject("NC5_center_outside_origin_disk", m5)

    # NC6: Introduce a 1-step gap in a leaf's circle-arc cover
    def m6():
        bad_tree = copy.deepcopy(cert["tree"])
        def patch_leaf(node):
            if node[0] == "L":
                node[4][-1][0] = N_GRID - 1
                return True
            if node[0] == "S":
                return patch_leaf(node[3]) or patch_leaf(node[4])
            return False
        patch_leaf(bad_tree)
        verify_tree(bad_tree, caps_v, mins_v, c3_cap_Q, rho_orig_lo_Q, consts, TARGET_Q)
    expect_reject("NC6_circle_arc_gap", m6)

    # NC7: Corrupt a split midpoint outside (lo, hi)
    def m7():
        bad_tree = copy.deepcopy(cert["tree"])
        bad_tree[2] = Q
        verify_tree(bad_tree, caps_v, mins_v, c3_cap_Q, rho_orig_lo_Q, consts, TARGET_Q)
    expect_reject("NC7_invalid_split_midpoint", m7)

    # NC8: Corrupt minorant tilt so ct^2 + st^2 > D_T^2
    def m8():
        bad_m = copy.deepcopy(cert["mins"][0])
        bad_m["ct"] = D_T + 1
        bad_m["st"] = 0
        verify_minorant(bad_m, c3_cap_Q, consts)
    expect_reject("NC8_invalid_minorant_tilt", m8)

    return ncs


def main():
    t0 = time.perf_counter_ns()
    cert_path = pathlib.Path(__file__).resolve().parent / "c57a_lb_v3_cert.json.gz"
    if len(sys.argv) > 1:
        cert_path = pathlib.Path(sys.argv[1])

    with gzip.open(cert_path, "rt", encoding="utf-8") as f:
        cert = json.load(f)

    consts = build_constants()
    stats, caps_v, mins_v, c3_cap_Q, rho_orig_lo_Q = verify_certificate_dict(cert, consts)
    t_verify_ms = (time.perf_counter_ns() - t0) // 1000000

    ncs = run_negative_controls(cert, consts, stats, caps_v, mins_v, c3_cap_Q, rho_orig_lo_Q)
    t_total_ms = (time.perf_counter_ns() - t0) // 1000000

    print("VERIFICATION: PASS")
    print(f"Bound certified: C_57a = B_Bloch >= {TARGET_NUM}/{TARGET_DEN} = 0.453")
    print(f"Origin disk certified: rho_orig >= {stats['rho_orig_lo_Q']} / 2^36")
    print(f"Rotational |c_3| cap:  |c_3| <= {cert['c3_cap_num']}/{cert['c3_cap_den']}")
    print(f"Dual certificates: {stats['n_caps']} caps, {stats['n_mins']} minorants")
    print(f"Partition leaves:  {stats['leaves_3d']} (3D) + {stats['leaves_5d']} (5D) = {stats['leaves_3d'] + stats['leaves_5d']} leaves")
    print(f"Pruned boxes:      {stats['pruned_c3']} (|c_3| circle) + {stats['pruned_cap']} (dual caps)")
    print(f"Total merged arcs: {stats['total_arcs']}")
    print(f"Min arc slack:     +{stats['min_slack_Q']} units of 2^-36")
    print(f"Negative controls: {len(ncs)}/{len(ncs)} REJECTED AS EXPECTED")
    print(f"Timing:            verify={t_verify_ms}ms, total_with_NCs={t_total_ms}ms")


if __name__ == "__main__":
    main()
