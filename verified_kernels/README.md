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

Bitwise ops carry no inter-limb dependency, so the fixed equal-length kernel
computes the exact full-precision result once the shorter operand is
zero-extended. Source: `SSProve-lean/bench/integration/gen_com/`.
