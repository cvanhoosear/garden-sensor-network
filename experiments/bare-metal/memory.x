ENTRY(_start)

MEMORY
{
  /* Base address = 0x4080_0000 */
  RAM (rwx) : ORIGIN = (0x4080 << 16), LENGTH = 64k
}

SECTIONS
{
  .text :
  {
    KEEP(*(.text.entry))
    *(.text .text.*)
  } > RAM

  .rodata :
  {
    *(rodata .rodata*)
  } > RAM

  .data :
  {
    *(.data .data.*)
    *(.sdata .sdata.*)
  } > RAM

  .bss (NOLOAD) :
  {
    *(.bss .bss.*)
    *(.sbss .sbss.*)
    *(COMMON)
  } > RAM

  .stack (NOLOAD) : ALIGN(16)
  {
    _stack_bottom = .;
    KEEP(*(.stack.reserve))
    _stack_top = .;
  } > RAM
}
