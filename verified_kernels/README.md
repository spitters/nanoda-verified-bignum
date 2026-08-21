# Verified emitted mpn kernels

These `.s` files are the owned x86-64 emit (no jasminc) of the mpn bitwise
kernels from the CatCrypt-lean compiler, machine-checked against their integer
specs (`bignumVal (zipWith <op> a b) = Nat.<op> …`). `build.rs` assembles and
links them; `src/util.rs` calls them from the kernel `Nat`-literal extension for
`land`/`lor`/`xor`.

| symbol | contract | ABI |
|---|---|---|
| `mpn_and_n_loop_owned` | `rp[i] = s1[i] & s2[i]` | `(rp, s1, s2, n)`, u64 limbs |
| `mpn_ior_n_loop_owned` | `rp[i] = s1[i] \| s2[i]` | same |
| `mpn_xor_n_loop_owned` | `rp[i] = s1[i] ^ s2[i]` | same |
| `mpn_add_n_loop_owned` | `rp = (s1 + s2) mod 2^(64n)` (carry-out dropped) | same |
| `mpn_sub_n_loop_owned` | `rp = (s1 - s2) mod 2^(64n)` (borrow dropped) | same |
| `mpn_cmp_loop_owned` | returns `1` / `0` / `-1` for `s1` `>` / `=` / `<` `s2` | `(s1, s2, n) -> i64` |
| `mpn_mul_basecase_rt_owned` | `rp[0..un+vn) = up[0..un) * vp[0..vn)` (full product) | `(rp, up, vp, un, vn)`; `rp` holds `un+vn+1` words zeroed on entry |

Bitwise ops carry no inter-limb dependency, so the fixed equal-length kernel is
exact once the shorter operand is zero-extended. The add/sub kernels write the
low `n` result limbs and drop the carry/borrow; `src/util.rs` recovers it from
the verified compare (add: carry iff `result < s1`; saturating sub: `0` iff
`s1 < s2`, else exact). Source: `SSProve-lean/bench/integration/gen_com/`.
