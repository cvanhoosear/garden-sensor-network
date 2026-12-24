/* Reserve 8 KiB of writable stack memory. */
.pushsection .stack.reserve,"aw",@nobits
.balign 16
.space 8192
.popsection

/* Application startup code. */
.pushsection .text.entry,"ax",@progbits

.globl _start
.type _start,@function

_start:
    .option push
    .option norelax

    lla sp, _stack_top
    tail rust_main

    .option pop

.size _start, . - _start

.popsection
