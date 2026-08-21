// Assemble and link the verified emitted mpn bitwise kernels (owned x86 emit
// from CatCrypt-lean, no jasminc) so the kernel `Nat`-literal extension can call
// them for `land`/`lor`/`xor`. See verified_kernels/README.md for provenance.
use std::env;
use std::path::PathBuf;
use std::process::Command;

fn main() {
    let out_dir = PathBuf::from(env::var("OUT_DIR").unwrap());
    let kernels = [
        "mpn_and_n_loop_owned",
        "mpn_ior_n_loop_owned",
        "mpn_xor_n_loop_owned",
        "mpn_add_n_loop_owned",
        "mpn_sub_n_loop_owned",
        "mpn_cmp_loop_owned",
        "mpn_mul_basecase_rt_owned",
    ];
    let mut objs = Vec::new();
    for k in kernels {
        let src = format!("verified_kernels/{}.s", k);
        let obj = out_dir.join(format!("{}.o", k));
        let status = Command::new("cc")
            .args(["-c", &src, "-o"])
            .arg(&obj)
            .status()
            .expect("failed to invoke cc to assemble a verified kernel");
        assert!(status.success(), "assembling {} failed", src);
        objs.push(obj);
        println!("cargo:rerun-if-changed={}", src);
    }
    // Archive into a static lib and link it.
    let lib = out_dir.join("libverified_mpn.a");
    let mut ar = Command::new("ar");
    ar.arg("crs").arg(&lib);
    for o in &objs {
        ar.arg(o);
    }
    assert!(ar.status().expect("ar failed").success(), "archiving verified kernels failed");
    println!("cargo:rustc-link-search=native={}", out_dir.display());
    println!("cargo:rustc-link-lib=static=verified_mpn");
    println!("cargo:rerun-if-changed=build.rs");
}
