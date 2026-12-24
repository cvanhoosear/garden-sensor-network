#![no_std]
#![no_main]

use core::{arch::global_asm, panic::PanicInfo};

global_asm!(include_str!("start.S"));

#[panic_handler]
fn panic(_info: &PanicInfo) -> ! {
    loop {}
}

#[unsafe(no_mangle)]
pub extern "C" fn rust_main() -> ! {
    let mut counter: u32 = 0;

    loop {
        counter = counter.wrapping_add(1);
        core::hint::black_box(&mut counter);
    }
}
