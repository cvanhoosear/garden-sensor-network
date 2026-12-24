use std::env;
use std::path::PathBuf;

fn main() {
    let manifest_dir =
        PathBuf::from(env::var_os("CARGO_MANIFEST_DIR").expect("Missing Cargo manifest directory"));

    let linker_script = manifest_dir.join("memory.x");

    println!("cargo::rerun-if-changed=memory.x");

    println!(
        "cargo::rustc-link-arg-bin=bare-metal=-T{}",
        linker_script.display()
    );
}
