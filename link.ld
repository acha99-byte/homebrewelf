OUTPUT_FORMAT("elf32-powerpc", "elf32-powerpc", "elf32-powerpc")
OUTPUT_ARCH(powerpc:common)
ENTRY(__entry_menu)

PHDRS
{
	load PT_LOAD FLAGS(7); /* RWE */
}

SECTIONS
{
	. = 0x00802000;

	.text ALIGN(4) :
	{
		*(.init)
		*(.text*)
		*(.fini)
		. = ALIGN(4);
	} :load

	.rodata ALIGN(4) :
	{
		*(.rodata*)
		*(.sdata2*)
		. = ALIGN(4);
	} :load

	.data ALIGN(4) :
	{
		__data_start = .;
		*(.data*)
		*(.sdata*)
		__data_end = .;
		. = ALIGN(4);
	} :load

	.bss ALIGN(4) (NOLOAD) :
	{
		__bss_start = .;
		*(.bss*)
		*(.sbss*)
		*(COMMON)
		. = ALIGN(4);
		__bss_end = .;
	} :load

	__end = .;

	/DISCARD/ :
	{
		*(.comment)
		*(.gnu.attributes)
		*(.note*)
		*(.eh_frame*)
	}
}
