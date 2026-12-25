; ==========================================================================
; Mashou no Yakata Gabalin - ROM de 64 KB
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l5c27h:	equ 0x05c27
l5c3ah:	equ 0x05c3a
l5e1bh:	equ 0x05e1b
l5e35h:	equ 0x05e35
l648bh:	equ 0x0648b
l64b7h:	equ 0x064b7
l684ch:	equ 0x0684c

; ----------------------------------------------------------------------
; DATOS ret_de_la_bios: 0xC9 (`ret`) de punta a punta: si algo llamase aqui a
;   la BIOS con el cartucho puesto en la pagina 0, volveria sin hacer nada. No
;   lo lee nada en las partidas medidas
;   0x0000..0x0600  (1536 bytes)
DATA_ret_de_la_bios:
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0000  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0010  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0020  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0030  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0040  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0050  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0060  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0070  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0080  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0090  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 00a0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 00b0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 00c0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 00d0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 00e0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 00f0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0100  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0110  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0120  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0130  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0140  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0150  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0160  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0170  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0180  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0190  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 01a0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 01b0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 01c0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 01d0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 01e0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 01f0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0200  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0210  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0220  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0230  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0240  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0250  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0260  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0270  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0280  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0290  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 02a0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 02b0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 02c0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 02d0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 02e0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 02f0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0300  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0310  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0320  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0330  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0340  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0350  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0360  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0370  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0380  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0390  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 03a0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 03b0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 03c0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 03d0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 03e0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 03f0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0400  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0410  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0420  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0430  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0440  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0450  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0460  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0470  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0480  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0490  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 04a0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 04b0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 04c0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 04d0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 04e0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 04f0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0500  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0510  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0520  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0530  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0540  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0550  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0560  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0570  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0580  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 0590  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 05a0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 05b0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 05c0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 05d0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 05e0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 05f0  ................

; ----------------------------------------------------------------------
; DATOS color_letras: los colores de las 144 letras 0x70-0xFF del cartel (8
;   bytes cada una). 0x8DE7 los sube a la VRAM
;   0x0600..0x0a80  (1152 bytes)
DATA_color_letras:
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0600  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0608  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0610  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0618  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0620  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0628  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0630  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0638  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0640  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0648  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0650  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0658  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0660  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0668  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0670  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0678  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0680  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0688  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0690  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0698  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 06a0  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 06a8  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 06b0  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 06b8  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 06c0  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 06c8  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 06d0  ........
	defb 0a1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 06d8  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 06e0  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 06e8  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 06f0  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 06f8  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0700  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0708  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0710  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0718  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0720  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0728  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0730  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0738  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0740  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0748  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0750  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0758  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0760  ........
	defb 0a1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0768  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0770  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0778  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0780  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0788  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0790  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0798  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 07a0  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 07a8  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 07b0  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 07b8  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 07c0  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 07c8  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 07d0  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 07d8  ........
	defb 0f1h,0f1h,0f1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 07e0  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 07e8  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 07f0  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 07f8  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0800  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0808  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0810  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0818  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0820  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0828  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0830  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0838  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0840  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0848  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0850  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0858  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0860  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0868  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0870  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0878  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0880  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0888  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0890  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0898  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 08a0  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 08a8  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 08b0  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 08b8  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 08c0  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 08c8  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 08d0  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 08d8  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 08e0  ........
	defb 0a1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 08e8  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 08f0  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 08f8  ........
	defb 071h,071h,071h,071h,071h,071h,071h,071h	; 0900  qqqqqqqq
	defb 071h,071h,071h,071h,071h,071h,071h,071h	; 0908  qqqqqqqq
	defb 071h,071h,071h,071h,071h,071h,071h,071h	; 0910  qqqqqqqq
	defb 071h,071h,071h,071h,071h,071h,071h,071h	; 0918  qqqqqqqq
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 0920  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 0928  aaaaaaaa
	defb 0a1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 0930  ........
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; 0938  ........
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; 0940  ........
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,061h,061h,061h	; 0948  .....aaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 0950  aaaaaaaa
	defb 0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h	; 0958  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0960  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0968  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0970  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0978  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0980  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0988  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0990  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0998  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 09a0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 09a8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 09b0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 09b8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 09c0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 09c8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 09d0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 09d8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 09e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 09e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 09f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 09f8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0a00  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0a08  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0a10  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0a18  ........
	defb 01fh,01fh,01fh,01fh,01fh,0efh,00fh,00fh	; 0a20  ........
	defb 00fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; 0a28  ........
	defb 01fh,01fh,01fh,01fh,06fh,01fh,01fh,01fh	; 0a30  ....o...
	defb 00fh,00fh,01fh,01fh,06fh,06fh,06fh,00fh	; 0a38  ....ooo.
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; 0a40  ........
	defb 00fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; 0a48  ........
	defb 010h,010h,010h,010h,010h,0e0h,000h,000h	; 0a50  ........
	defb 000h,010h,010h,010h,010h,010h,010h,010h	; 0a58  ........
	defb 010h,010h,010h,010h,060h,010h,010h,010h	; 0a60  ....`...
	defb 000h,000h,010h,010h,060h,060h,060h,000h	; 0a68  ....```.
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; 0a70  ........
	defb 000h,010h,010h,010h,010h,010h,010h,010h	; 0a78  ........

; ----------------------------------------------------------------------
; DATOS dibujo_letras: los dibujos de esas 144 letras: katakana desde 0x70,
;   hiragana desde 0x9F, dakuten 0x9D, los trozos de la bola de cristal
;   (0xD0-0xD5) y del martillo (0xD7-0xDA). Los colores de los objetos del
;   panel se sacan con 0x0600 + n
;   0x0a80..0x0f00  (1152 bytes)
DATA_dibujo_letras:
	defb 000h,07fh,001h,00ah,00eh,018h,030h,000h	; 0a80  ......0.
	defb 002h,00eh,038h,068h,008h,008h,008h,000h	; 0a88  ..8h....
	defb 008h,07fh,041h,042h,002h,006h,01ch,000h	; 0a90  ..AB....
	defb 000h,07fh,008h,008h,008h,008h,07fh,000h	; 0a98  ........
	defb 002h,07fh,006h,00eh,01ah,032h,042h,000h	; 0aa0  .....2B.
	defb 010h,07fh,011h,011h,011h,031h,067h,000h	; 0aa8  .....1g.
	defb 008h,07fh,008h,008h,07fh,008h,008h,000h	; 0ab0  ........
	defb 010h,03fh,021h,041h,002h,00eh,038h,000h	; 0ab8  .?!A..8.
	defb 020h,03fh,022h,062h,002h,006h,01ch,000h	; 0ac0   ?"b....
	defb 000h,07eh,002h,002h,002h,002h,07eh,000h	; 0ac8  .~....~.
	defb 024h,024h,0ffh,024h,024h,00ch,038h,000h	; 0ad0  $$.$$.8.
	defb 000h,042h,022h,042h,026h,00ch,078h,000h	; 0ad8  .B"B&.x.
	defb 000h,07eh,002h,004h,00ch,01ah,061h,000h	; 0ae0  .~....a.
	defb 020h,07fh,022h,024h,020h,020h,03fh,000h	; 0ae8   ."$  ?.
	defb 000h,042h,042h,022h,006h,00ch,038h,000h	; 0af0  .BB"..8.
	defb 020h,03eh,062h,052h,00ah,006h,07ch,000h	; 0af8   >bR..|.
	defb 03eh,008h,07fh,008h,008h,018h,030h,000h	; 0b00  >.....0.
	defb 028h,029h,029h,001h,003h,006h,03ch,000h	; 0b08  ())...<.
	defb 03eh,000h,07fh,008h,008h,018h,010h,000h	; 0b10  >.......
	defb 030h,030h,038h,034h,032h,030h,030h,000h	; 0b18  0084200.
	defb 008h,008h,07fh,008h,008h,018h,030h,000h	; 0b20  ......0.
	defb 000h,03eh,000h,000h,000h,000h,07fh,000h	; 0b28  .>......
	defb 000h,07fh,002h,026h,01ch,016h,062h,000h	; 0b30  ...&..b.
	defb 008h,07fh,002h,00ch,01ah,069h,008h,000h	; 0b38  .....i..
	defb 000h,004h,004h,004h,00ch,018h,070h,000h	; 0b40  ......p.
	defb 000h,022h,022h,022h,022h,063h,041h,000h	; 0b48  .""""cA.
	defb 020h,020h,03fh,020h,020h,020h,03fh,000h	; 0b50    ?   ?.
	defb 000h,07eh,002h,002h,006h,00ch,038h,000h	; 0b58  .~....8.
	defb 000h,010h,038h,06ch,046h,003h,001h,000h	; 0b60  ..8lF...
	defb 008h,008h,07fh,008h,02ah,029h,049h,000h	; 0b68  ....*)I.
	defb 000h,07fh,002h,014h,008h,004h,002h,000h	; 0b70  ........
	defb 000h,03eh,000h,038h,006h,000h,07fh,000h	; 0b78  .>.8....
	defb 008h,018h,010h,030h,020h,062h,07fh,000h	; 0b80  ...0 b..
	defb 002h,002h,026h,01ch,00ch,012h,060h,000h	; 0b88  ..&...`.
	defb 07eh,010h,010h,07fh,010h,010h,01eh,000h	; 0b90  ~.......
	defb 020h,07fh,011h,012h,018h,008h,00ch,000h	; 0b98   .......
	defb 03ch,004h,004h,004h,004h,00ch,07fh,000h	; 0ba0  <.......
	defb 07eh,002h,002h,07eh,002h,002h,07eh,000h	; 0ba8  ~..~..~.
	defb 03eh,000h,07fh,001h,003h,006h,03ch,000h	; 0bb0  >.....<.
	defb 022h,022h,022h,022h,002h,006h,01ch,000h	; 0bb8  """"....
	defb 028h,028h,028h,028h,029h,06ah,04ch,000h	; 0bc0  (((()jL.
	defb 030h,030h,030h,030h,032h,034h,038h,000h	; 0bc8  0000248.
	defb 07eh,042h,042h,042h,042h,042h,07eh,000h	; 0bd0  ~BBBBB~.
	defb 07eh,042h,042h,042h,002h,006h,03ch,000h	; 0bd8  ~BBB..<.
	defb 000h,021h,011h,001h,003h,006h,03ch,000h	; 0be0  .!....<.
	defb 000h,000h,000h,000h,000h,002h,009h,004h	; 0be8  ........
	defb 000h,000h,000h,000h,006h,009h,009h,006h	; 0bf0  ........
	defb 010h,07ch,011h,03eh,055h,059h,02ah,000h	; 0bf8  .|.>UY*.
	defb 000h,042h,041h,041h,061h,021h,010h,000h	; 0c00  .BAAa!..
	defb 03ch,000h,07eh,003h,001h,003h,03eh,000h	; 0c08  <.~...>.
	defb 03ch,000h,07eh,004h,008h,01ch,077h,000h	; 0c10  <.~...w.
	defb 008h,07eh,009h,03eh,051h,051h,076h,000h	; 0c18  .~.>QQv.
	defb 010h,012h,07dh,012h,012h,032h,066h,000h	; 0c20  ..}..2f.
	defb 008h,03fh,004h,03fh,002h,060h,03fh,000h	; 0c28  .?.?.`?.
	defb 003h,00eh,038h,060h,038h,00eh,003h,000h	; 0c30  ..8`8...
	defb 042h,05fh,042h,042h,062h,006h,01ch,000h	; 0c38  B_BBb...
	defb 000h,07fh,002h,000h,000h,041h,03eh,000h	; 0c40  .....A>.
	defb 008h,07fh,004h,006h,042h,060h,03fh,000h	; 0c48  ....B`?.
	defb 000h,040h,040h,040h,041h,063h,03eh,000h	; 0c50  .@@@Ac>.
	defb 004h,0ffh,01ch,024h,03ch,00ch,038h,000h	; 0c58  ...$<.8.
	defb 024h,024h,07fh,024h,024h,020h,03eh,000h	; 0c60  $$.$$ >.
	defb 022h,022h,014h,07fh,018h,010h,01eh,000h	; 0c68  ""......
	defb 010h,07eh,010h,02fh,020h,040h,04fh,000h	; 0c70  .~./ @O.
	defb 010h,07fh,010h,03eh,003h,003h,07eh,000h	; 0c78  ...>..~.
	defb 000h,07eh,003h,003h,006h,00ch,038h,000h	; 0c80  .~....8.
	defb 000h,07fh,006h,00ch,018h,030h,01eh,000h	; 0c88  .....0..
	defb 000h,042h,02ch,018h,020h,060h,07eh,000h	; 0c90  .B,. `~.
	defb 022h,079h,022h,042h,04eh,013h,01ch,000h	; 0c98  "y"BN...
	defb 040h,05fh,042h,040h,040h,058h,04fh,000h	; 0ca0  @_B@@XO.
	defb 024h,03eh,06ah,059h,04ah,055h,066h,000h	; 0ca8  $>jYJUf.
	defb 020h,02eh,072h,022h,06eh,02bh,02eh,000h	; 0cb0   .r"n+..
	defb 01ch,02bh,049h,049h,059h,072h,024h,000h	; 0cb8  .+IIYr$.
	defb 042h,05fh,042h,042h,04eh,053h,04eh,000h	; 0cc0  B_BBNSN.
	defb 000h,063h,022h,022h,022h,036h,01ch,000h	; 0cc8  .c"""6..
	defb 03ch,004h,008h,012h,049h,045h,05dh,000h	; 0cd0  <...IE].
	defb 000h,010h,038h,06ch,046h,003h,001h,000h	; 0cd8  ..8lF...
	defb 05fh,042h,05fh,042h,04eh,053h,04eh,000h	; 0ce0  _B_BNSN.
	defb 008h,07fh,008h,07fh,018h,02ch,03ah,000h	; 0ce8  .....,:.
	defb 070h,012h,012h,07fh,052h,052h,074h,000h	; 0cf0  p...RRt.
	defb 010h,07ch,012h,071h,050h,072h,03ch,000h	; 0cf8  .|.qPr<.
	defb 000h,024h,03eh,065h,059h,051h,062h,000h	; 0d00  .$>eYQb.
	defb 010h,07fh,010h,07fh,010h,011h,00eh,000h	; 0d08  ........
	defb 028h,07fh,029h,022h,010h,010h,008h,000h	; 0d10  (.)"....
	defb 008h,05eh,06bh,049h,059h,00eh,018h,000h	; 0d18  .^kIY...
	defb 008h,008h,00fh,008h,03ch,06fh,03ch,000h	; 0d20  ....<o<.
	defb 00ch,024h,020h,03eh,001h,001h,03eh,000h	; 0d28  .$ >..>.
	defb 022h,022h,022h,032h,002h,006h,03ch,000h	; 0d30  """2..<.
	defb 07eh,008h,018h,026h,059h,029h,03eh,000h	; 0d38  ~..&Y)>.
	defb 010h,077h,019h,031h,032h,052h,013h,000h	; 0d40  .w.12R..
	defb 03eh,004h,008h,01eh,021h,001h,03eh,000h	; 0d48  >...!.>.
	defb 010h,076h,019h,011h,031h,053h,016h,000h	; 0d50  .v..1S..
	defb 008h,008h,010h,030h,03ch,065h,046h,000h	; 0d58  ...0<eF.
	defb 008h,07fh,018h,024h,01fh,024h,03fh,000h	; 0d60  ...$.$?.
	defb 000h,000h,004h,006h,01ch,016h,00ch,000h	; 0d68  ........
	defb 000h,000h,000h,008h,01eh,00ah,008h,000h	; 0d70  ........
	defb 000h,000h,000h,02ah,02ah,002h,01ch,000h	; 0d78  ...**...
	defb 000h,000h,000h,003h,00fh,01fh,01fh,03fh	; 0d80  .......?
	defb 02fh,02fh,02fh,03fh,017h,01bh,00fh,003h	; 0d88  ///?....
	defb 000h,000h,000h,0c0h,0f0h,0f8h,0f8h,0fch	; 0d90  ........
	defb 0fch,0fch,0fch,0ech,0e8h,0d8h,0f0h,0c0h	; 0d98  ........
	defb 00fh,01fh,01bh,031h,071h,063h,001h,000h	; 0da0  ...1qc..
	defb 0f0h,0f8h,0d8h,08ch,08eh,0c6h,080h,000h	; 0da8  ........
	defb 000h,07eh,002h,03eh,002h,004h,038h,000h	; 0db0  .~.>..8.
	defb 000h,000h,003h,007h,00fh,01fh,07dh,038h	; 0db8  ......}8
	defb 018h,008h,000h,000h,000h,000h,000h,000h	; 0dc0  ........
	defb 000h,0e0h,0f0h,080h,000h,080h,0c0h,0e0h	; 0dc8  ........
	defb 070h,038h,01ch,00eh,007h,003h,000h,000h	; 0dd0  p8......
	defb 066h,0dbh,0a5h,05ah,05ah,0a5h,0dbh,066h	; 0dd8  f..ZZ..f
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0de0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0de8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0df0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0df8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0e00  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0e08  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0e10  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0e18  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0e20  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0e28  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0e30  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0e38  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0e40  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0e48  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0e50  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0e58  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0e60  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0e68  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0e70  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0e78  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0e80  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0e88  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0e90  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 0e98  ........
	defb 000h,013h,01fh,003h,001h,000h,000h,000h	; 0ea0  ........
	defb 000h,0d0h,0e0h,0f0h,070h,0f8h,038h,038h	; 0ea8  ....p.88
	defb 000h,000h,040h,07fh,003h,000h,000h,000h	; 0eb0  ..@.....
	defb 000h,000h,020h,0f0h,0feh,01eh,00eh,000h	; 0eb8  .. .....
	defb 000h,003h,061h,07fh,07fh,07fh,006h,006h	; 0ec0  ..a.....
	defb 000h,0c0h,002h,0feh,0feh,0feh,0e2h,060h	; 0ec8  .......`
	defb 000h,013h,01fh,003h,001h,000h,000h,000h	; 0ed0  ........
	defb 000h,0d0h,0e0h,0f0h,070h,0f8h,038h,038h	; 0ed8  ....p.88
	defb 000h,000h,040h,07fh,003h,000h,000h,000h	; 0ee0  ..@.....
	defb 000h,000h,020h,0f0h,0feh,01eh,00eh,000h	; 0ee8  .. .....
	defb 000h,003h,061h,07fh,07fh,07fh,006h,006h	; 0ef0  ..a.....
	defb 000h,0c0h,002h,0feh,0feh,0feh,0e2h,060h	; 0ef8  .......`

; ----------------------------------------------------------------------
; DATOS carteles_habitacion: las 16 habitaciones que tienen cartel (valores de
;   0xDAF7)
;   0x0f00..0x0f20  (32 bytes)
DATA_carteles_habitacion:
	defw 0a252h,0a258h,0a25eh,0a936h,0a942h,0b020h,0b704h,0bcc8h	; 0f00
	defw 0a12ch,0a38ah,0a264h,0ab82h,0ab8eh,0acbah,0b5cch,0a36ch	; 0f10

; ----------------------------------------------------------------------
; DATOS carteles_texto: y su cartel
;   0x0f20..0x0f40  (32 bytes)
DATA_carteles_texto:
	defw 00f40h,00f8fh,00fc2h,00ff2h,01038h,01079h,010c4h,0112dh	; 0f20
	defw 0117ch,0117ch,0117ch,0117ch,0117ch,0117ch,011bdh,011ffh	; 0f30

; ----------------------------------------------------------------------
; DATOS carteles: los carteles: modo (0 = con las bolas recogidas, 1 = solo
;   texto, 2 = con el martillo), direccion de VRAM, filas, columnas y las
;   letras. Cierran con 0xFF
;   0x0f40..0x1263  (803 bytes)
DATA_carteles:
	defb 001h,066h,018h,005h,00eh	; 0f40
	defb 05fh,053h,054h,041h,047h,045h,05dh,031h,05fh,047h,04fh,05ch,05fh,05fh	; 0f45  _STAGE]1_GO\__
	defb 0b7h,0c9h,0cah,0c8h,0aeh,0c2h,0a4h,0aeh,0bbh,05fh,0c4h,0a1h,0a8h,0adh	; 0f53  ........._....
	defb 07bh,09dh,08fh,05dh,0cch,0a4h,0a2h,0aah,0b1h,0bch,0aah,0a7h,0c8h,0b8h	; 0f61  {..]..........
	defb 09dh,05fh,0b9h,0beh,0b0h,0b7h,0b2h,0b9h,09dh,0c5h,0cch,0a9h,0a4h,09dh	; 0f6f  ._............
	defb 0aah,0b1h,0beh,0c9h,05fh,050h,055h,053h,048h,05fh,042h,055h,054h,054h	; 0f7d  ...._PUSH_BUTT
	defb 04fh,04eh,05fh,05fh,001h,066h,018h,003h,00fh,05fh,053h,054h,041h,047h	; 0f8b  ON__.f..._STAG
	defb 045h,05dh,032h,05fh,047h,04fh,05ch,05fh,05fh,05fh,0bch,0cbh,0b2h,0a1h	; 0f99  E]2_GO\___....
	defb 0b7h,0b7h,0c9h,0a0h,0b8h,0a8h,0c8h,0a4h,0c5h,0aeh,09dh,05fh,05fh,050h	; 0fa7  ...........__P
	defb 055h,053h,048h,05fh,042h,055h,054h,054h,04fh,04eh,05fh,05fh,05fh,001h	; 0fb5  USH_BUTTON___.
	defb 066h,018h,003h,00eh,05fh,053h,054h,041h,047h,045h,05dh,033h,05fh,047h	; 0fc3  f..._STAGE]3_G
	defb 04fh,05ch,05fh,05fh,0b9h,0beh,0b0h,0b7h,09bh,05dh,08bh,09eh,08dh,05dh	; 0fd1  O\__.....]...]
	defb 098h,0cch,0b0h,0a4h,0a2h,05fh,050h,055h,053h,048h,05fh,042h,055h,054h	; 0fdf  ....._PUSH_BUT
	defb 054h,04fh,04eh,05fh,05fh,001h,064h,018h,004h,010h,05fh,05fh,053h,054h	; 0fed  TON__.d...__ST
	defb 041h,047h,045h,05dh,034h,05fh,047h,04fh,05ch,05fh,05fh,05fh,0abh,0a0h	; 0ffb  AGE]4_GO\___..
	defb 0aah,0cdh,0a1h,0aeh,09dh,0bdh,0b8h,0b3h,0b4h,0a4h,0b9h,0a4h,0c7h,0c1h	; 1009  ..............
	defb 0b7h,0b4h,05fh,0b8h,0cbh,0b7h,0a1h,0abh,0c7h,05fh,05fh,05fh,05fh,05fh	; 1017  .._......_____
	defb 05fh,05fh,05fh,05fh,05fh,050h,055h,053h,048h,05fh,042h,055h,054h,054h	; 1025  _____PUSH_BUTT
	defb 04fh,04eh,05fh,05fh,05fh,001h,066h,018h,004h,00eh,05fh,053h,054h,041h	; 1033  ON___.f..._STA
	defb 047h,045h,05dh,035h,05fh,047h,04fh,05ch,05fh,05fh,0abh,0b1h,09dh,0b4h	; 1041  GE]5_GO\__....
	defb 0b9h,0beh,0b0h,0b7h,0b2h,0b9h,09dh,0c5h,0cch,0a5h,0beh,0b8h,0beh,0b1h	; 104f  ..............
	defb 0a5h,0aeh,0b8h,0abh,09dh,0aeh,09dh,05fh,05fh,05fh,05fh,05fh,05fh,05fh	; 105d  ......._______
	defb 05fh,050h,055h,053h,048h,05fh,042h,055h,054h,054h,04fh,04eh,05fh,05fh	; 106b  _PUSH_BUTTON__
	defb 001h,064h,018h,004h,010h,05fh,05fh,053h,054h,041h,047h,045h,05dh,036h	; 1079  .d...__STAGE]6
	defb 05fh,047h,04fh,05ch,05fh,05fh,05fh,0abh,0a0h,0aah,0cdh,0a1h,0aeh,09dh	; 1087  _GO\___.......
	defb 0bdh,0cch,09fh,0b0h,0c0h,0aeh,0aeh,09dh,0a7h,0b1h,09dh,0b8h,08ah,09dh	; 1095  ..............
	defb 0cfh,077h,08ch,09dh,09ch,0b4h,0b8h,05fh,09fh,0a2h,0b3h,0a0h,0aeh,09dh	; 10a3  .w....._......
	defb 0c9h,0a1h,05fh,05fh,05fh,050h,055h,053h,048h,05fh,042h,055h,054h,054h	; 10b1  ..___PUSH_BUTT
	defb 04fh,04eh,05fh,05fh,05fh,001h,063h,018h,005h,012h,05fh,05fh,05fh,05fh	; 10bf  ON___.c...____
	defb 053h,054h,041h,047h,045h,05dh,037h,05fh,047h,04fh,05ch,05fh,05fh,05fh	; 10cd  STAGE]7_GO\___
	defb 07bh,09dh,08fh,05dh,0b8h,0a0h,0bdh,0bdh,0b1h,09dh,0b2h,0a3h,0c6h,0abh	; 10db  {..]..........
	defb 0a5h,09dh,0aeh,0bbh,0c2h,0b7h,05fh,0b2h,09dh,0a8h,0a4h,0b4h,0a0h,0aeh	; 10e9  ......_.......
	defb 0b8h,0abh,09dh,0aeh,09dh,05fh,09bh,05dh,08bh,09eh,0cch,0b0h,0a4h,0a0h	; 10f7  ....._.]......
	defb 0b2h,0a9h,09dh,0a9h,0c8h,0aeh,0b2h,0b9h,09dh,0c5h,0cch,0a9h,0a4h,09dh	; 1105  ..............
	defb 0aah,0aeh,09dh,0ach,05ch,05fh,05fh,05fh,05fh,05fh,05fh,05fh,050h,055h	; 1113  ....\_______PU
	defb 053h,048h,05fh,042h,055h,054h,054h,04fh,04eh,05fh,05fh,05fh,001h,066h	; 1121  SH_BUTTON___.f
	defb 018h,005h,00eh,05fh,053h,054h,041h,047h,045h,05dh,038h,05fh,047h,04fh	; 112f  ..._STAGE]8_GO
	defb 05ch,05fh,05fh,0b0h,0a0h,0b4h,0b3h,0adh,09dh,0b8h,0b2h,0a4h,0c8h,0aeh	; 113d  \__...........
	defb 05fh,05fh,05fh,05fh,08ah,09dh,0cfh,077h,08ch,09dh,09ch,0cch,0aeh,0a3h	; 114b  ____...w......
	defb 0aah,07bh,09dh,08fh,05dh,0cch,05fh,0abh,0a6h,0a2h,05fh,05fh,05fh,05fh	; 1159  .{..]._...____
	defb 05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,050h,055h,053h,048h,05fh,042h	; 1167  ________PUSH_B
	defb 055h,054h,054h,04fh,04eh,05fh,05fh,000h,0e6h,018h,004h,00eh,05fh,053h	; 1175  UTTON__....._S
	defb 054h,041h,047h,045h,05fh,043h,04ch,045h,041h,052h,05fh,05fh,05fh,0a8h	; 1183  TAGE_CLEAR___.
	defb 0b7h,0abh,0a0h,0aah,0cdh,0a1h,0aeh,09dh,0bdh,0a4h,09dh,05fh,05fh,05fh	; 1191  ...........___
	defb 05fh,0b3h,0adh,09dh,0cch,0b2h,0a0h,0b1h,0a6h,0c8h,0c7h,0aeh,09dh,0c9h	; 119f  _.............
	defb 0a1h,05fh,05fh,050h,055h,053h,048h,05fh,042h,055h,054h,054h,04fh,04eh	; 11ad  .__PUSH_BUTTON
	defb 05fh,05fh,002h,0e6h,018h,004h,00eh,05fh,053h,054h,041h,047h,045h,05fh	; 11bb  __....._STAGE_
	defb 043h,04ch,045h,041h,052h,05fh,05fh,0a8h,0b7h,089h,09ch,08eh,05dh,0a4h	; 11c9  CLEAR__.....].
	defb 09dh,0b9h,0beh,0b0h,0b7h,0b2h,0b9h,09dh,0c5h,0cch,0b9h,0c5h,0a6h,0a9h	; 11d7  ..............
	defb 0a0h,0a8h,09dh,0b7h,075h,076h,09dh,0aeh,09dh,05fh,05fh,05fh,05fh,050h	; 11e5  ....uv...____P
	defb 055h,053h,048h,05fh,042h,055h,054h,054h,04fh,04eh,05fh,05fh,001h,066h	; 11f3  USH_BUTTON__.f
	defb 018h,006h,00eh,075h,09dh,089h,09dh,097h,09ch,0b7h,0bch,0cbh,0aeh,0a0h	; 1201  ...u..........
	defb 0b8h,05fh,05fh,05fh,05fh,0a8h,0b7h,0a4h,0a4h,09dh,0beh,0b7h,0bfh,0a8h	; 120f  .____.........
	defb 0a1h,0a4h,09dh,0cah,0b4h,0a0h,0c7h,0b7h,0c9h,0a0h,0a4h,09dh,0b0h,0a6h	; 121d  ..............
	defb 0c6h,0aeh,09dh,0aah,0aeh,05fh,05fh,05fh,05fh,0a0h,0aah,09dh,0a7h,09dh	; 122b  .....____.....
	defb 0cbh,0b4h,0b2h,0b9h,09dh,0a8h,0cbh,0b1h,09dh,07bh,09dh,08fh,05dh,0cch	; 1239  .........{..].
	defb 0abh,0a6h,0a2h,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh	; 1247  ...___________
	defb 05fh,050h,055h,053h,048h,05fh,042h,055h,054h,054h,04fh,04eh,05fh,05fh	; 1255  _PUSH_BUTTON__

; ----------------------------------------------------------------------
; DATOS tabla_enemigos: que grupos hay en cada habitacion: habitacion (el
;   valor de 0xDAF7) y numero de grupo. 186 fichas y una con 0xFF que la
;   cierra. 0x48AE la copia a 0xE062
;   0x1263..0x1494  (561 bytes)
DATA_tabla_enemigos:
	defb 0d4h,09eh,002h	; 1263
	defb 0dah,09eh,000h	; 1266
	defb 0f2h,09eh,004h	; 1269
	defb 000h,0a0h,001h	; 126c
	defb 00ch,0a0h,002h	; 126f
	defb 01eh,0a0h,010h	; 1272
	defb 026h,0a1h,002h	; 1275
	defb 032h,0a1h,001h	; 1278
	defb 038h,0a1h,004h	; 127b
	defb 03eh,0a1h,012h	; 127e
	defb 03eh,0a1h,016h	; 1281
	defb 04ch,0a2h,000h	; 1284
	defb 06ah,0a2h,004h	; 1287
	defb 072h,0a3h,001h	; 128a
	defb 07eh,0a3h,000h	; 128d
	defb 092h,0a4h,010h	; 1290
	defb 0a4h,0a4h,002h	; 1293
	defb 0aah,0a4h,00ch	; 1296
	defb 0b0h,0a4h,002h	; 1299
	defb 0beh,0a5h,004h	; 129c
	defb 0d6h,0a5h,010h	; 129f
	defb 0dch,0a5h,002h	; 12a2
	defb 0deh,0a6h,000h	; 12a5
	defb 0e4h,0a6h,002h	; 12a8
	defb 0eah,0a6h,004h	; 12ab
	defb 0f0h,0a6h,001h	; 12ae
	defb 0f6h,0a6h,00ch	; 12b1
	defb 002h,0a7h,00ah	; 12b4
	defb 002h,0a7h,01fh	; 12b7
	defb 004h,0a8h,004h	; 12ba
	defb 016h,0a8h,00ah	; 12bd
	defb 016h,0a8h,01fh	; 12c0
	defb 022h,0a8h,00dh	; 12c3
	defb 022h,0a8h,00ah	; 12c6
	defb 022h,0a8h,01fh	; 12c9
	defb 028h,0a8h,000h	; 12cc
	defb 02ah,0a9h,002h	; 12cf
	defb 030h,0a9h,00ch	; 12d2
	defb 056h,0aah,001h	; 12d5
	defb 05ch,0aah,00ah	; 12d8
	defb 05ch,0aah,01fh	; 12db
	defb 062h,0aah,010h	; 12de
	defb 068h,0aah,004h	; 12e1
	defb 06eh,0aah,000h	; 12e4
	defb 076h,0abh,00ah	; 12e7
	defb 076h,0abh,01fh	; 12ea
	defb 082h,0abh,010h	; 12ed
	defb 088h,0abh,022h	; 12f0
	defb 088h,0abh,018h	; 12f3
	defb 09ch,0ach,000h	; 12f6
	defb 0b4h,0ach,008h	; 12f9
	defb 0b4h,0ach,020h	; 12fc
	defb 0c2h,0adh,008h	; 12ff
	defb 0c2h,0adh,020h	; 1302
	defb 0c8h,0adh,00dh	; 1305
	defb 0c8h,0adh,00eh	; 1308
	defb 0ceh,0adh,010h	; 130b
	defb 0d4h,0adh,001h	; 130e
	defb 0e0h,0adh,01ah	; 1311
	defb 0e8h,0aeh,002h	; 1314
	defb 0f4h,0aeh,00ah	; 1317
	defb 0f4h,0aeh,01fh	; 131a
	defb 000h,0afh,008h	; 131d
	defb 000h,0afh,020h	; 1320
	defb 006h,0afh,002h	; 1323
	defb 00ch,0afh,010h	; 1326
	defb 00eh,0b0h,000h	; 1329
	defb 014h,0b0h,00eh	; 132c
	defb 02ch,0b0h,00eh	; 132f
	defb 032h,0b0h,001h	; 1332
	defb 03ah,0b1h,008h	; 1335
	defb 03ah,0b1h,020h	; 1338
	defb 040h,0b1h,004h	; 133b
	defb 046h,0b1h,010h	; 133e
	defb 04ch,0b1h,008h	; 1341
	defb 04ch,0b1h,020h	; 1344
	defb 058h,0b1h,00ah	; 1347
	defb 058h,0b1h,01fh	; 134a
	defb 060h,0b2h,00ah	; 134d
	defb 060h,0b2h,01fh	; 1350
	defb 06ch,0b2h,000h	; 1353
	defb 078h,0b2h,004h	; 1356
	defb 078h,0b2h,006h	; 1359
	defb 078h,0b2h,01eh	; 135c
	defb 080h,0b3h,00ah	; 135f
	defb 080h,0b3h,01fh	; 1362
	defb 086h,0b3h,010h	; 1365
	defb 08ch,0b3h,004h	; 1368
	defb 092h,0b3h,00dh	; 136b
	defb 092h,0b3h,00ah	; 136e
	defb 092h,0b3h,01fh	; 1371
	defb 098h,0b3h,008h	; 1374
	defb 098h,0b3h,020h	; 1377
	defb 098h,0b3h,00ch	; 137a
	defb 0ach,0b4h,001h	; 137d
	defb 0b2h,0b4h,008h	; 1380
	defb 0b2h,0b4h,020h	; 1383
	defb 0b2h,0b4h,00ch	; 1386
	defb 0b8h,0b4h,00dh	; 1389
	defb 0b8h,0b4h,00ah	; 138c
	defb 0b8h,0b4h,01fh	; 138f
	defb 0c4h,0b4h,000h	; 1392
	defb 0cah,0b4h,010h	; 1395
	defb 0d2h,0b5h,01ch	; 1398
	defb 0d2h,0b5h,022h	; 139b
	defb 0d8h,0b5h,000h	; 139e
	defb 0deh,0b5h,008h	; 13a1
	defb 0deh,0b5h,020h	; 13a4
	defb 0e4h,0b5h,006h	; 13a7
	defb 0e4h,0b5h,01eh	; 13aa
	defb 0eah,0b5h,002h	; 13ad
	defb 0f8h,0b6h,006h	; 13b0
	defb 0f8h,0b6h,01eh	; 13b3
	defb 0f8h,0b6h,004h	; 13b6
	defb 0feh,0b6h,006h	; 13b9
	defb 0feh,0b6h,004h	; 13bc
	defb 0feh,0b6h,01eh	; 13bf
	defb 00ah,0b7h,001h	; 13c2
	defb 016h,0b7h,00eh	; 13c5
	defb 01eh,0b8h,010h	; 13c8
	defb 024h,0b8h,008h	; 13cb
	defb 024h,0b8h,020h	; 13ce
	defb 02ah,0b8h,008h	; 13d1
	defb 02ah,0b8h,020h	; 13d4
	defb 02ah,0b8h,00dh	; 13d7
	defb 044h,0b9h,00eh	; 13da
	defb 04ah,0b9h,006h	; 13dd
	defb 04ah,0b9h,004h	; 13e0
	defb 04ah,0b9h,01eh	; 13e3
	defb 050h,0b9h,00ah	; 13e6
	defb 050h,0b9h,01fh	; 13e9
	defb 056h,0b9h,004h	; 13ec
	defb 05ch,0b9h,006h	; 13ef
	defb 05ch,0b9h,01eh	; 13f2
	defb 06ah,0bah,00ah	; 13f5
	defb 06ah,0bah,01fh	; 13f8
	defb 070h,0bah,00ch	; 13fb
	defb 076h,0bah,00eh	; 13fe
	defb 07ch,0bah,016h	; 1401
	defb 07ch,0bah,012h	; 1404
	defb 07ch,0bah,00dh	; 1407
	defb 090h,0bbh,006h	; 140a
	defb 090h,0bbh,01eh	; 140d
	defb 09ch,0bbh,01ah	; 1410
	defb 0a2h,0bbh,018h	; 1413
	defb 0a2h,0bbh,022h	; 1416
	defb 0b6h,0bch,008h	; 1419
	defb 0b6h,0bch,020h	; 141c
	defb 0bch,0bch,010h	; 141f
	defb 0c2h,0bch,004h	; 1422
	defb 0c8h,0bch,002h	; 1425
	defb 096h,0a3h,014h	; 1428
	defb 096h,0a3h,021h	; 142b
	defb 0e6h,0adh,014h	; 142e
	defb 0e6h,0adh,021h	; 1431
	defb 0d4h,0bch,014h	; 1434
	defb 0d4h,0bch,021h	; 1437
	defb 03ch,0b8h,024h	; 143a
	defb 03ch,0b8h,022h	; 143d
	defb 07ah,0aah,014h	; 1440
	defb 07ah,0aah,021h	; 1443
	defb 07ah,0aah,00ah	; 1446
	defb 07ah,0aah,01fh	; 1449
	defb 0bch,0a4h,024h	; 144c
	defb 0bch,0a4h,022h	; 144f
	defb 0b0h,0bch,014h	; 1452
	defb 0b0h,0bch,021h	; 1455
	defb 0b0h,0bch,00ah	; 1458
	defb 0b0h,0bch,01fh	; 145b
	defb 0f2h,0b6h,024h	; 145e
	defb 0f2h,0b6h,022h	; 1461
	defb 084h,0b2h,014h	; 1464
	defb 084h,0b2h,021h	; 1467
	defb 084h,0b2h,008h	; 146a
	defb 084h,0b2h,020h	; 146d
	defb 0a0h,0abh,025h	; 1470
	defb 0a0h,0abh,022h	; 1473
	defb 0dah,0bch,014h	; 1476
	defb 0dah,0bch,021h	; 1479
	defb 0dah,0bch,008h	; 147c
	defb 0dah,0bch,020h	; 147f
	defb 0aah,0b3h,025h	; 1482
	defb 0aah,0b3h,022h	; 1485
	defb 0a8h,0bbh,01ch	; 1488
	defb 0a8h,0bbh,022h	; 148b
	defb 082h,0bah,023h	; 148e
	defb 000h,000h,0ffh	; 1491

; ----------------------------------------------------------------------
; DATOS tabla_premios: lo que aparece al cumplir algo: habitacion, suceso,
;   objeto y donde. Suceso par = numero del grupo acabado (0 tambien para los
;   puntos secretos). La lee 0x526C
;   0x1494..0x173a  (678 bytes)
DATA_tabla_premios:
	defb 0d4h,09eh,002h,004h,0ceh,001h	; 1494
	defb 0dah,09eh,000h,004h,06ah,005h	; 149a
	defb 0f2h,09eh,004h,02ch,06ah,005h	; 14a0
	defb 000h,0a0h,001h,004h,06ah,005h	; 14a6
	defb 00ch,0a0h,002h,004h,0d0h,004h	; 14ac
	defb 01eh,0a0h,010h,010h,05eh,005h	; 14b2
	defb 026h,0a1h,002h,03ch,040h,004h	; 14b8
	defb 032h,0a1h,001h,004h,09ch,003h	; 14be
	defb 038h,0a1h,004h,004h,06ah,005h	; 14c4
	defb 03eh,0a1h,016h,034h,02ch,007h	; 14ca
	defb 04ch,0a2h,000h,004h,09ch,003h	; 14d0
	defb 06ah,0a2h,004h,014h,0ceh,001h	; 14d6
	defb 072h,0a3h,001h,004h,0dah,001h	; 14dc
	defb 07eh,0a3h,000h,004h,032h,004h	; 14e2
	defb 092h,0a4h,010h,00ch,05eh,005h	; 14e8
	defb 0a4h,0a4h,002h,004h,060h,005h	; 14ee
	defb 0aah,0a4h,00ch,010h,06ah,005h	; 14f4
	defb 0b0h,0a4h,002h,030h,0a4h,000h	; 14fa
	defb 0beh,0a5h,004h,034h,02ch,007h	; 1500
	defb 0d6h,0a5h,010h,00ch,002h,003h	; 1506
	defb 0dch,0a5h,002h,004h,06ah,005h	; 150c
	defb 0deh,0a6h,000h,004h,06ah,005h	; 1512
	defb 0e4h,0a6h,002h,00ch,06ah,005h	; 1518
	defb 0eah,0a6h,004h,030h,0a4h,000h	; 151e
	defb 0f0h,0a6h,001h,004h,0ceh,001h	; 1524
	defb 0f6h,0a6h,00ch,014h,05eh,005h	; 152a
	defb 002h,0a7h,000h,008h,068h,002h	; 1530
	defb 004h,0a8h,004h,00ch,0a0h,003h	; 1536
	defb 016h,0a8h,00ah,004h,0ceh,001h	; 153c
	defb 022h,0a8h,00ah,00ch,06ah,005h	; 1542
	defb 028h,0a8h,000h,004h,09ch,003h	; 1548
	defb 02ah,0a9h,002h,004h,09ch,003h	; 154e
	defb 030h,0a9h,00ch,02ch,036h,004h	; 1554
	defb 056h,0aah,001h,00ch,06ah,005h	; 155a
	defb 05ch,0aah,00ah,034h,02ch,007h	; 1560
	defb 062h,0aah,010h,010h,0ceh,001h	; 1566
	defb 068h,0aah,004h,02ch,0ceh,001h	; 156c
	defb 06eh,0aah,000h,004h,06ah,005h	; 1572
	defb 076h,0abh,00ah,028h,068h,002h	; 1578
	defb 082h,0abh,010h,000h,064h,005h	; 157e
	defb 088h,0abh,018h,03ch,040h,004h	; 1584
	defb 09ch,0ach,000h,004h,0ceh,001h	; 158a
	defb 0b4h,0ach,008h,034h,02ch,007h	; 1590
	defb 0c2h,0adh,008h,00ch,068h,002h	; 1596
	defb 0c8h,0adh,00eh,004h,0ceh,001h	; 159c
	defb 0ceh,0adh,010h,00ch,09ch,003h	; 15a2
	defb 0d4h,0adh,001h,004h,0ceh,001h	; 15a8
	defb 0e0h,0adh,01ah,030h,0a4h,000h	; 15ae
	defb 0e8h,0aeh,002h,004h,006h,003h	; 15b4
	defb 0f4h,0aeh,00ah,038h,02ah,004h	; 15ba
	defb 000h,0afh,008h,024h,0ceh,001h	; 15c0
	defb 006h,0afh,002h,004h,068h,002h	; 15c6
	defb 00ch,0afh,010h,00ch,06ch,002h	; 15cc
	defb 00eh,0b0h,000h,004h,068h,002h	; 15d2
	defb 014h,0b0h,00eh,00ch,06ah,005h	; 15d8
	defb 02ch,0b0h,000h,008h,068h,002h	; 15de
	defb 032h,0b0h,001h,00ch,064h,005h	; 15e4
	defb 03ah,0b1h,008h,020h,068h,002h	; 15ea
	defb 040h,0b1h,004h,00ch,002h,003h	; 15f0
	defb 046h,0b1h,010h,02ch,0d4h,001h	; 15f6
	defb 04ch,0b1h,008h,00ch,068h,002h	; 15fc
	defb 058h,0b1h,00ah,004h,072h,002h	; 1602
	defb 060h,0b2h,000h,008h,096h,003h	; 1608
	defb 06ch,0b2h,000h,004h,06ah,005h	; 160e
	defb 078h,0b2h,004h,004h,060h,005h	; 1614
	defb 078h,0b2h,006h,00ch,068h,002h	; 161a
	defb 080h,0b3h,00ah,014h,0dah,001h	; 1620
	defb 086h,0b3h,000h,008h,002h,003h	; 1626
	defb 08ch,0b3h,004h,00ch,06ah,005h	; 162c
	defb 092h,0b3h,00ah,00ch,0dah,001h	; 1632
	defb 098h,0b3h,008h,004h,0ceh,001h	; 1638
	defb 098h,0b3h,000h,008h,05eh,005h	; 163e
	defb 0ach,0b4h,001h,004h,0ceh,001h	; 1644
	defb 0b2h,0b4h,008h,00ch,004h,006h	; 164a
	defb 0b2h,0b4h,00ch,01ch,0dch,001h	; 1650
	defb 0b8h,0b4h,00ah,00ch,068h,002h	; 1656
	defb 0c4h,0b4h,000h,004h,06ah,005h	; 165c
	defb 0cah,0b4h,000h,008h,064h,005h	; 1662
	defb 0d2h,0b5h,01ch,038h,02ah,004h	; 1668
	defb 0d8h,0b5h,000h,004h,068h,002h	; 166e
	defb 0deh,0b5h,008h,00ch,002h,003h	; 1674
	defb 0e4h,0b5h,006h,004h,06ah,005h	; 167a
	defb 0eah,0b5h,002h,004h,068h,002h	; 1680
	defb 0f8h,0b6h,006h,00ch,034h,004h	; 1686
	defb 0f8h,0b6h,004h,004h,002h,003h	; 168c
	defb 0feh,0b6h,006h,030h,0a4h,000h	; 1692
	defb 0feh,0b6h,004h,00ch,0dah,001h	; 1698
	defb 00ah,0b7h,001h,004h,068h,002h	; 169e
	defb 016h,0b7h,00eh,018h,0dah,001h	; 16a4
	defb 01eh,0b8h,010h,004h,09ch,003h	; 16aa
	defb 024h,0b8h,008h,004h,068h,002h	; 16b0
	defb 02ah,0b8h,008h,00ch,068h,002h	; 16b6
	defb 044h,0b9h,00eh,02ch,098h,003h	; 16bc
	defb 04ah,0b9h,004h,004h,060h,005h	; 16c2
	defb 04ah,0b9h,006h,00ch,0dah,001h	; 16c8
	defb 050h,0b9h,00ah,038h,02ah,004h	; 16ce
	defb 056h,0b9h,004h,004h,0dah,001h	; 16d4
	defb 05ch,0b9h,006h,00ch,068h,005h	; 16da
	defb 0c8h,0bch,002h,038h,02ah,004h	; 16e0
	defb 0c2h,0bch,004h,038h,02ah,004h	; 16e6
	defb 0bch,0bch,010h,038h,02ah,004h	; 16ec
	defb 0b6h,0bch,008h,030h,0a4h,000h	; 16f2
	defb 090h,0bbh,006h,030h,0a4h,000h	; 16f8
	defb 06ah,0bah,00ah,03ch,040h,004h	; 16fe
	defb 070h,0bah,000h,008h,002h,003h	; 1704
	defb 076h,0bah,00eh,03ch,040h,004h	; 170a
	defb 07ch,0bah,016h,034h,02ch,007h	; 1710
	defb 0a2h,0bbh,018h,038h,02ah,004h	; 1716
	defb 09ch,0bbh,01ah,038h,02ah,004h	; 171c
	defb 0a8h,0bbh,01ch,030h,0a4h,000h	; 1722
	defb 046h,0a2h,000h,008h,06ah,005h	; 1728
	defb 06ch,0a3h,000h,008h,0ceh,001h	; 172e
	defb 020h,0b0h,000h,008h,0dah,001h	; 1734

; ----------------------------------------------------------------------
; DATOS fin_premios: la ficha a cero que la cierra
;   0x173a..0x173f  (5 bytes)
DATA_fin_premios:
	defb 000h,000h,0ffh,000h,000h	; 173a

; ----------------------------------------------------------------------
; DATOS tabla_objetos: los objetos puestos desde el principio: habitacion +
;   0x12C, objeto y donde. 0x4899 la copia a 0xDBE4 y ahi se borran los
;   cogidos
;   0x173f..0x17ee  (175 bytes)
DATA_tabla_objetos:
	defb 02ch,0a1h,02ch,0dah,001h	; 173f
	defb 0cah,0a5h,02ch,06ah,005h	; 1744
	defb 012h,0a0h,004h,0ceh,001h	; 1749
	defb 012h,0a0h,00ch,0dah,001h	; 174e
	defb 012h,0a0h,010h,09ch,003h	; 1753
	defb 018h,0a0h,004h,066h,002h	; 1758
	defb 018h,0a0h,004h,0d2h,004h	; 175d
	defb 018h,0a0h,00ch,064h,005h	; 1762
	defb 0f6h,0a6h,004h,066h,002h	; 1767
	defb 0f6h,0a6h,004h,064h,005h	; 176c
	defb 0f6h,0a6h,00ch,0dah,001h	; 1771
	defb 0f6h,0a6h,00ch,06ch,005h	; 1776
	defb 0f6h,0a6h,00ch,05eh,005h	; 177b
	defb 0fch,0a6h,00ch,066h,002h	; 1780
	defb 0fch,0a6h,00ch,064h,005h	; 1785
	defb 0fch,0a6h,00ch,0dah,001h	; 178a
	defb 0fch,0a6h,00ch,06ch,005h	; 178f
	defb 0fch,0a6h,00ch,05eh,005h	; 1794
	defb 068h,0aah,00ch,0ceh,001h	; 1799
	defb 0dah,0adh,00ch,0ceh,001h	; 179e
	defb 046h,0b1h,00ch,036h,001h	; 17a3
	defb 052h,0b1h,00ch,038h,001h	; 17a8
	defb 0bch,0a4h,00ch,06ah,005h	; 17ad
	defb 0bch,0a4h,018h,00ah,003h	; 17b2
	defb 0d0h,0b4h,00ch,09ch,003h	; 17b7
	defb 0aah,0b3h,014h,09ch,003h	; 17bc
	defb 0aah,0b3h,018h,0ceh,001h	; 17c1
	defb 060h,0b2h,00ch,09ch,003h	; 17c6
	defb 060h,0b2h,00ch,06ah,005h	; 17cb
	defb 058h,0a2h,000h,064h,005h	; 17d0
	defb 090h,0a3h,000h,06ah,005h	; 17d5
	defb 0b6h,0a4h,000h,06ah,005h	; 17da
	defb 0bah,0ach,000h,064h,005h	; 17df
	defb 0e6h,0adh,000h,064h,005h	; 17e4
	defb 0f8h,0b6h,000h,064h,005h	; 17e9

; ----------------------------------------------------------------------
; DATOS letras_objetos: las cuatro letras con que se pinta cada objeto, dos
;   por fila; 0 = no se toca
;   0x17ee..0x1842  (84 bytes)
DATA_letras_objetos:
	defb 000h,000h,0ceh,0cfh	; 17ee
	defb 000h,0d0h,000h,0d1h	; 17f2
	defb 000h,0d2h,000h,0d3h	; 17f6
	defb 000h,0d4h,000h,0d5h	; 17fa
	defb 000h,000h,0d6h,0d7h	; 17fe
	defb 000h,0d8h,000h,0d9h	; 1802
	defb 000h,0dah,000h,0dbh	; 1806
	defb 000h,000h,0dch,0ddh	; 180a
	defb 000h,000h,0deh,0dfh	; 180e
	defb 000h,000h,0e0h,0e1h	; 1812
	defb 000h,000h,0e2h,0e3h	; 1816
	defb 000h,000h,0e4h,0e5h	; 181a
	defb 000h,000h,0ech,000h	; 181e
	defb 0edh,000h,000h,000h	; 1822
	defb 000h,000h,000h,0eeh	; 1826
	defb 000h,000h,0efh,000h	; 182a
	defb 000h,000h,0e8h,000h	; 182e
	defb 0e9h,000h,000h,000h	; 1832
	defb 000h,000h,000h,0eah	; 1836
	defb 000h,000h,0ebh,000h	; 183a
	defb 000h,000h,000h,000h	; 183e

; ----------------------------------------------------------------------
; DATOS relleno_1: 0xC9 hasta la voz
;   0x1842..0x1ed0  (1678 bytes)
DATA_relleno_1:
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1842  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1852  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1862  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1872  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1882  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1892  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 18a2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 18b2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 18c2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 18d2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 18e2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 18f2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1902  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1912  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1922  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1932  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1942  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1952  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1962  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1972  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1982  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1992  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 19a2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 19b2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 19c2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 19d2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 19e2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 19f2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1a02  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1a12  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1a22  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1a32  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1a42  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1a52  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1a62  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1a72  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1a82  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1a92  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1aa2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1ab2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1ac2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1ad2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1ae2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1af2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1b02  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1b12  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1b22  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1b32  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1b42  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1b52  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1b62  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1b72  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1b82  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1b92  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1ba2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1bb2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1bc2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1bd2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1be2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1bf2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1c02  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1c12  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1c22  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1c32  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1c42  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1c52  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1c62  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1c72  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1c82  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1c92  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1ca2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1cb2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1cc2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1cd2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1ce2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1cf2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1d02  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1d12  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1d22  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1d32  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1d42  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1d52  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1d62  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1d72  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1d82  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1d92  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1da2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1db2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1dc2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1dd2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1de2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1df2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1e02  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1e12  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1e22  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1e32  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1e42  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1e52  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1e62  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1e72  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1e82  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1e92  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1ea2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1eb2  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 1ec2  ..............

; ----------------------------------------------------------------------
; DATOS voz: el grito al recibir un golpe: un bit por muestra, por el altavoz
;   del teclado (0x8268)
;   0x1ed0..0x2000  (304 bytes)
DATA_voz:
	defb 000h,0c0h,000h,000h,038h,000h,000h,00eh,003h,081h,0e1h,0c0h,070h,070h,0e0h,038h	; 1ed0  ....8.......pp.8
	defb 038h,070h,01ch,038h,070h,01ch,038h,070h,01ch,038h,070h,018h,030h,0e0h,03fh,0e1h	; 1ee0  8p.8p.8p.8p.0.?.
	defb 0c0h,07fh,0c3h,080h,0ffh,00eh,003h,0feh,038h,00fh,0f0h,0e0h,03fh,0c3h,000h,0ffh	; 1ef0  ........8...?...
	defb 01ch,007h,0f8h,060h,03fh,0c3h,000h,0feh,01ch,007h,0f0h,0e0h,07fh,086h,003h,0cch	; 1f00  ...`?...........
	defb 070h,01ch,047h,001h,0e4h,030h,01eh,043h,001h,0e4h,038h,01eh,043h,081h,0e0h,030h	; 1f10  p.G..0.C..8.C..0
	defb 01eh,003h,001h,0e0h,070h,01eh,007h,003h,0c0h,070h,07ch,00eh,007h,080h,0c0h,0f0h	; 1f20  ....p....p|.....
	defb 018h,01eh,007h,007h,0c0h,0e0h,0f8h,038h,03eh,007h,007h,081h,0c0h,0f0h,038h,03ch	; 1f30  .......8>.....8<
	defb 00eh,00fh,003h,083h,0c0h,0e0h,0f8h,038h,03ch,00eh,00fh,003h,003h,0c1h,0c1h,0f0h	; 1f40  .......8<.......
	defb 070h,07ch,01ch,01eh,00eh,00fh,083h,083h,0c1h,0c1h,0f0h,070h,078h,038h,03eh,00ch	; 1f50  p|.........px8>.
	defb 00fh,007h,007h,0c3h,083h,0e0h,0e0h,0f8h,070h,07ch,01ch,01fh,00eh,00fh,083h,083h	; 1f60  ........p|......
	defb 0e0h,0c1h,0f8h,070h,07ch,01ch,03fh,006h,00fh,0c3h,083h,0e0h,0e1h,0f8h,070h,07eh	; 1f70  ...p|.?.......p~
	defb 01ch,01fh,087h,007h,0e1h,0c1h,0f8h,070h,07eh,01ch,01fh,083h,007h,0f0h,0e1h,0fch	; 1f80  .......p~.......
	defb 038h,07fh,087h,00fh,0f1h,0c3h,0fch,030h,07fh,08eh,01fh,0e1h,0c3h,0fch,038h,07fh	; 1f90  8......0......8.
	defb 087h,00fh,0f0h,0e1h,0ffh,01ch,03fh,0e1h,0c3h,0feh,038h,03fh,0c3h,081h,0fch,038h	; 1fa0  ......?...8?...8
	defb 01fh,0c3h,0c0h,0feh,01ch,00fh,0e1h,0e0h,07fh,00eh,001h,0f0h,070h,00fh,083h,080h	; 1fb0  ............p...
	defb 07ch,01ch,003h,0e0h,0e0h,01fh,007h,080h,0fch,03ch,003h,0c0h,0f0h,01fh,087h,080h	; 1fc0  |........<......
	defb 0fch,01eh,003h,0f0h,0f8h,00fh,083h,0e0h,03eh,00fh,001h,0f8h,03ch,007h,0e0h,0f0h	; 1fd0  ........>...<...
	defb 01fh,083h,0c0h,07eh,007h,080h,0fch,01fh,083h,0f0h,03eh,007h,0e0h,07ch,00fh,080h	; 1fe0  ...~......>..|..
	defb 0f8h,01fh,001h,0f8h,01fh,001h,0f0h,03eh,001h,0f0h,03eh,000h,0f0h,03eh,000h,0f0h	; 1ff0  .......>..>..>..

; ----------------------------------------------------------------------
; DATOS musicas: las seis melodias (tabla en 0x5393), dos voces cada una
;   0x2000..0x2560  (1376 bytes)
DATA_musicas:
	defb 08ah,001h,06ah,08bh,000h,082h,008h,028h,028h,028h,028h,028h,028h,02ah,02ah,02ah	; 2000  ..j....((((((***
	defb 02ah,02ah,02ah,02bh,02bh,02bh,02bh,02bh,02bh,02fh,02fh,02fh,02fh,02fh,02fh,030h	; 2010  ***++++++//////0
	defb 030h,030h,030h,030h,030h,02ah,02ah,02ah,02ah,02ah,02ah,02bh,02bh,02bh,02bh,02bh	; 2020  00000******+++++
	defb 02bh,02bh,02bh,02bh,02bh,02bh,02bh,028h,028h,028h,028h,028h,028h,02ah,02ah,02ah	; 2030  +++++++((((((***
	defb 02ah,02ah,02ah,02bh,02bh,02bh,02bh,02bh,02bh,02fh,02fh,02fh,02fh,02fh,02fh,030h	; 2040  ***++++++//////0
	defb 030h,030h,030h,030h,030h,02ah,02ah,02ah,02ah,02ah,02ah,02bh,02bh,02bh,02bh,02bh	; 2050  00000******+++++
	defb 02bh,02bh,02bh,02bh,02bh,02bh,02bh,030h,030h,02fh,02fh,02dh,02dh,030h,030h,02fh	; 2060  +++++++00//--00/
	defb 02fh,02dh,02dh,030h,030h,02fh,02fh,02dh,02dh,033h,033h,033h,033h,033h,033h,08ch	; 2070  /--00//--333333.
	defb 08fh,08ah,001h,06ah,08bh,000h,082h,008h,010h,080h,01ch,080h,01ch,080h,010h,080h	; 2080  ...j............
	defb 01ch,080h,01ch,080h,010h,080h,01ch,080h,01ch,080h,010h,080h,01ch,080h,01ch,080h	; 2090  ................
	defb 010h,080h,01ch,080h,01ch,080h,010h,080h,01ch,080h,01ch,080h,010h,080h,01ch,080h	; 20a0  ................
	defb 01ch,080h,013h,080h,012h,080h,011h,080h,010h,080h,01ch,080h,01ch,080h,010h,080h	; 20b0  ................
	defb 01ch,080h,01ch,080h,010h,080h,01ch,080h,01ch,080h,010h,080h,01ch,080h,01ch,080h	; 20c0  ................
	defb 010h,080h,01ch,080h,01ch,080h,010h,080h,01ch,080h,01ch,080h,010h,080h,01ch,080h	; 20d0  ................
	defb 01ch,080h,01fh,080h,01eh,080h,01dh,080h,080h,080h,080h,080h,080h,080h,034h,034h	; 20e0  ..............44
	defb 032h,032h,030h,030h,037h,037h,036h,036h,034h,034h,080h,080h,080h,080h,080h,080h	; 20f0  2200776644......
	defb 08ch,08fh,08ah,001h,06ah,08bh,000h,082h,010h,024h,024h,030h,030h,02ah,02ah,02ah	; 2100  ....j....$$00***
	defb 02ah,02bh,02bh,02bh,02bh,02ch,02ch,02ch,02ch,024h,024h,030h,030h,02ah,02ah,02ah	; 2110  *++++,,,,$$00***
	defb 02ah,029h,029h,029h,029h,028h,028h,028h,028h,08ch,08fh,08ah,001h,06ah,08bh,000h	; 2120  *))))((((....j..
	defb 082h,010h,05ch,05bh,05ah,05ch,05bh,05ah,05ch,05bh,05ah,05ch,05bh,05ah,05ch,05bh	; 2130  ..\[Z\[Z\[Z\[Z\[
	defb 05ah,05ch,00ch,080h,018h,018h,018h,018h,01ch,01eh,00ch,00ch,00ch,00ch,00ch,00ch	; 2140  Z\..............
	defb 00ch,00ch,08ch,08fh,08ah,001h,06ah,08bh,000h,082h,006h,028h,028h,028h,028h,028h	; 2150  ......j....(((((
	defb 028h,028h,028h,028h,028h,026h,027h,028h,080h,026h,027h,028h,080h,080h,080h,02fh	; 2160  (((((&'(.&'(.../
	defb 02fh,02fh,02fh,02eh,02eh,02eh,02eh,02bh,02bh,02bh,02bh,026h,026h,026h,026h,026h	; 2170  ///....++++&&&&&
	defb 026h,026h,026h,026h,026h,024h,025h,026h,080h,024h,025h,026h,080h,080h,080h,02bh	; 2180  &&&&&$%&.$%&...+
	defb 02bh,02bh,02bh,02ah,02ah,02ah,02ah,026h,026h,026h,026h,028h,028h,028h,028h,028h	; 2190  +++****&&&&(((((
	defb 028h,028h,028h,028h,028h,026h,027h,028h,080h,026h,027h,028h,080h,080h,080h,02fh	; 21a0  (((((&'(.&'(.../
	defb 02fh,02fh,02fh,02eh,02eh,02eh,02eh,02bh,02bh,02bh,02bh,026h,026h,026h,026h,026h	; 21b0  ///....++++&&&&&
	defb 026h,026h,026h,026h,026h,024h,025h,026h,080h,024h,025h,026h,080h,080h,080h,02bh	; 21c0  &&&&&$%&.$%&...+
	defb 02bh,02bh,02bh,02ah,02ah,02ah,02ah,026h,026h,026h,026h,08ch,08fh,08ah,001h,06ah	; 21d0  +++****&&&&....j
	defb 08bh,000h,082h,006h,010h,080h,010h,080h,013h,080h,013h,080h,012h,080h,012h,080h	; 21e0  ................
	defb 00eh,080h,00eh,080h,010h,080h,010h,080h,013h,080h,013h,080h,012h,080h,015h,080h	; 21f0  ................
	defb 015h,080h,015h,080h,010h,080h,010h,080h,013h,080h,013h,080h,012h,080h,012h,080h	; 2200  ................
	defb 00eh,080h,00eh,080h,010h,080h,010h,080h,013h,080h,013h,080h,012h,080h,015h,080h	; 2210  ................
	defb 015h,080h,015h,080h,010h,080h,010h,080h,013h,080h,013h,080h,012h,080h,012h,080h	; 2220  ................
	defb 00eh,080h,00eh,080h,010h,080h,010h,080h,013h,080h,013h,080h,012h,080h,015h,080h	; 2230  ................
	defb 015h,080h,015h,080h,017h,080h,017h,080h,015h,080h,015h,080h,013h,080h,013h,080h	; 2240  ................
	defb 012h,080h,012h,080h,010h,080h,010h,080h,013h,080h,013h,080h,012h,080h,012h,080h	; 2250  ................
	defb 00eh,080h,00eh,080h,08ch,08fh,08ah,001h,06ah,08bh,008h,082h,004h,02dh,02dh,02dh	; 2260  ........j....---
	defb 02dh,032h,032h,032h,032h,080h,080h,080h,080h,032h,032h,032h,032h,031h,031h,031h	; 2270  -2222....2222111
	defb 031h,080h,080h,080h,080h,032h,032h,032h,032h,032h,032h,031h,031h,02fh,02fh,02fh	; 2280  1....22222211///
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 2290  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 22a0  ////////////////
	defb 02fh,034h,034h,034h,034h,034h,034h,034h,034h,036h,036h,036h,036h,037h,037h,037h	; 22b0  /444444446666777
	defb 037h,036h,036h,036h,036h,034h,034h,034h,034h,032h,032h,032h,032h,032h,032h,032h	; 22c0  7666644442222222
	defb 032h,032h,032h,032h,032h,032h,032h,032h,032h,032h,032h,032h,032h,031h,031h,031h	; 22d0  2222222222222111
	defb 031h,080h,080h,080h,080h,036h,036h,036h,036h,036h,036h,037h,037h,039h,039h,039h	; 22e0  1....66666677999
	defb 039h,032h,032h,032h,032h,032h,032h,032h,032h,031h,031h,031h,031h,032h,032h,032h	; 22f0  9222222221111222
	defb 032h,032h,032h,032h,032h,039h,039h,039h,039h,039h,039h,039h,039h,039h,039h,039h	; 2300  2222299999999999
	defb 039h,037h,037h,037h,037h,037h,037h,037h,037h,036h,036h,036h,036h,037h,037h,037h	; 2310  9777777776666777
	defb 037h,037h,037h,037h,037h,037h,037h,037h,037h,080h,080h,080h,080h,037h,037h,037h	; 2320  777777777....777
	defb 037h,036h,036h,036h,036h,034h,034h,034h,034h,032h,032h,032h,032h,031h,031h,031h	; 2330  7666644442222111
	defb 031h,031h,031h,031h,031h,036h,036h,036h,036h,036h,036h,036h,036h,032h,032h,032h	; 2340  1111166666666222
	defb 032h,032h,032h,032h,032h,032h,032h,032h,032h,032h,032h,032h,032h,032h,032h,032h	; 2350  2222222222222222
	defb 032h,032h,032h,032h,032h,032h,032h,032h,032h,080h,080h,080h,080h,08ch,08fh,08ah	; 2360  222222222.......
	defb 001h,06ah,08bh,008h,082h,004h,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,026h,026h	; 2370  .j............&&
	defb 026h,026h,026h,026h,026h,026h,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,026h,026h	; 2380  &&&&&&........&&
	defb 026h,026h,026h,026h,026h,026h,023h,023h,023h,023h,023h,023h,023h,023h,017h,017h	; 2390  &&&&&&########..
	defb 017h,017h,017h,017h,017h,017h,023h,023h,023h,023h,017h,017h,017h,017h,019h,019h	; 23a0  ......####......
	defb 019h,019h,01ah,01ah,01ah,01ah,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,023h,023h	; 23b0  ..............##
	defb 023h,023h,023h,023h,023h,023h,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,023h,023h	; 23c0  ######........##
	defb 023h,023h,023h,023h,023h,023h,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,021h,021h	; 23d0  ######........!!
	defb 021h,021h,021h,021h,021h,021h,023h,023h,023h,023h,023h,023h,023h,023h,025h,025h	; 23e0  !!!!!!########%%
	defb 025h,025h,025h,025h,025h,025h,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,026h,026h	; 23f0  %%%%%%........&&
	defb 026h,026h,026h,026h,026h,026h,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,026h,026h	; 2400  &&&&&&........&&
	defb 026h,026h,026h,026h,026h,026h,023h,023h,023h,023h,023h,023h,023h,023h,01ch,01ch	; 2410  &&&&&&########..
	defb 01ch,01ch,01ch,01ch,01ch,01ch,023h,023h,023h,023h,023h,023h,023h,023h,01ch,01ch	; 2420  ......########..
	defb 01ch,01ch,01ch,01ch,01ch,01ch,01fh,01fh,01fh,01fh,01eh,01eh,01eh,01eh,01ch,01ch	; 2430  ................
	defb 01ch,01ch,01ah,01ah,01ah,01ah,019h,019h,019h,019h,019h,019h,019h,019h,080h,080h	; 2440  ................
	defb 080h,080h,080h,080h,080h,080h,01ah,01ah,080h,080h,017h,017h,019h,019h,01ah,01ah	; 2450  ................
	defb 080h,080h,017h,017h,019h,019h,01ah,01ah,080h,080h,01ah,080h,01ah,080h,01ah,01ah	; 2460  ................
	defb 01ah,01ah,01ah,01ah,01ah,01ah,08ch,08fh,08ah,001h,06ah,08bh,000h,082h,010h,025h	; 2470  ..........j....%
	defb 025h,025h,028h,028h,028h,02dh,02ch,02ah,02ch,02ah,028h,024h,024h,024h,027h,027h	; 2480  %%(((-,*,*($$$''
	defb 027h,02dh,02ch,02ah,02ch,02ah,028h,025h,025h,025h,028h,028h,028h,02dh,02ch,02ah	; 2490  '-,*,*(%%%(((-,*
	defb 02ch,02ah,028h,024h,024h,024h,027h,027h,027h,02dh,02ch,02ah,02ch,02ah,028h,025h	; 24a0  ,*($$$'''-,*,*(%
	defb 025h,028h,027h,027h,02ah,028h,028h,02ch,02ah,02ah,02dh,02ch,02ch,031h,030h,031h	; 24b0  %(''*((,**-,,101
	defb 033h,08ch,08fh,08ah,001h,06ah,08bh,000h,082h,010h,019h,019h,019h,010h,010h,010h	; 24c0  3....j..........
	defb 010h,012h,014h,015h,018h,019h,018h,018h,018h,00fh,00fh,00fh,00fh,010h,012h,014h	; 24d0  ................
	defb 015h,018h,019h,019h,019h,010h,010h,010h,010h,012h,014h,015h,018h,019h,018h,018h	; 24e0  ................
	defb 018h,00fh,00fh,00fh,00fh,010h,012h,014h,015h,018h,00dh,00dh,00dh,00fh,00fh,00fh	; 24f0  ................
	defb 010h,010h,010h,012h,012h,012h,014h,014h,014h,00dh,014h,010h,08ch,08fh,08ah,001h	; 2500  ................
	defb 06ah,082h,006h,05ch,05bh,05ah,059h,058h,057h,056h,055h,054h,053h,052h,051h,050h	; 2510  j..\[ZYXWVUTSRQP
	defb 04fh,04eh,04dh,04ch,04bh,04ah,049h,048h,047h,046h,045h,044h,043h,042h,041h,040h	; 2520  ONMLKJIHGFEDCBA@
	defb 03fh,03eh,03dh,03ch,03bh,03ah,08fh,08ah,001h,06ah,082h,006h,035h,034h,033h,032h	; 2530  ?>=<;:...j..5432
	defb 031h,030h,02fh,02eh,02dh,02ch,02bh,02ah,029h,028h,027h,026h,025h,024h,023h,022h	; 2540  10/.-,+*)('&%$#"
	defb 021h,020h,01fh,01eh,01dh,01ch,01bh,01ah,019h,018h,017h,016h,015h,014h,013h,08fh	; 2550  ! ..............

; ----------------------------------------------------------------------
; DATOS relleno_2: 0xC9 hasta los restos
;   0x2560..0x27c1  (609 bytes)
DATA_relleno_2:
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 2560  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 2570  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 2580  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 2590  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 25a0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 25b0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 25c0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 25d0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 25e0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 25f0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 2600  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 2610  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 2620  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 2630  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 2640  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 2650  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 2660  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 2670  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 2680  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 2690  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 26a0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 26b0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 26c0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 26d0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 26e0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 26f0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 2700  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 2710  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 2720  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 2730  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 2740  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 2750  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 2760  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 2770  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 2780  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 2790  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 27a0  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; 27b0  ................
	defb 0c9h	; 27c0

; ----------------------------------------------------------------------
; DATOS restos_rotulos: restos: el principio de los rotulos del final,
;   repetido y cortado en "SKEL" por los de verdad. No los lee nada en las
;   partidas medidas
;   0x27c1..0x2895  (212 bytes)
DATA_restos_rotulos:
	defb 010h,012h,0c3h,0cfh,0ceh,0c7h,0d2h,0c1h,0d4h,0d5h,0d2h,0c1h,0d4h,0c9h,0cfh,0ceh	; 27c1  ................
	defb 0d3h,000h,0dch,000h,0feh,000h,010h,005h,0c3h,0c1h,0d3h,0d4h,000h,0feh,000h,00fh	; 27d1  ................
	defb 007h,0c1h,000h,0c8h,0c5h,0d2h,0cfh,000h,011h,00bh,0d2h,0cfh,0c7h,0c5h,0d2h,000h	; 27e1  ................
	defb 0c3h,0cfh,0c2h,0c2h,000h,0feh,000h,00fh,00fh,0c1h,000h,0c3h,0c1h,0d0h,0d4h,0d5h	; 27f1  ................
	defb 0d2h,0c5h,0c4h,000h,0d3h,0cfh,0ceh,000h,011h,00bh,0cah,0c9h,0cdh,0cdh,0d9h,000h	; 2801  ................
	defb 0c3h,0cfh,0c2h,0c2h,000h,0feh,000h,00fh,009h,0c1h,0ceh,0c9h,0cdh,0c1h,0cch,000h	; 2811  ................
	defb 0eah,000h,011h,00dh,0c3h,0c8h,0d5h,0c3h,0c8h,0d5h,000h,0cdh,0cfh,0d5h,0d3h,0c5h	; 2821  ................
	defb 000h,0feh,000h,00fh,009h,0c1h,0ceh,0c9h,0cdh,0c1h,0cch,000h,0ebh,000h,011h,00ch	; 2831  ................
	defb 0c6h,0cch,0d9h,0c9h,0ceh,0c7h,000h,0c2h,0c1h,0d4h,0d4h,000h,0feh,000h,00fh,009h	; 2841  ................
	defb 0c1h,0ceh,0c9h,0cdh,0c1h,0cch,000h,0ech,000h,011h,00dh,0d2h,0c5h,0c4h,000h,0d3h	; 2851  ................
	defb 0c3h,0cfh,0d2h,0d0h,0c9h,0cfh,0ceh,000h,0feh,000h,00fh,009h,0c1h,0ceh,0c9h,0cdh	; 2861  ................
	defb 0c1h,0cch,000h,0edh,000h,011h,00bh,0c2h,0c9h,0c7h,000h,0d3h,0d0h,0c9h,0c4h,0c5h	; 2871  ................
	defb 0d2h,000h,0feh,000h,00fh,008h,0c7h,0c8h,0cfh,0d3h,0d4h,000h,0eah,000h,011h,00eh	; 2881  ................
	defb 0d3h,0cbh,0c5h,0cch	; 2891

; ----------------------------------------------------------------------
; DATOS rotulos_final: los rotulos del final: linea, numero de letras y las
;   letras (ASCII + 0x80); 0xFE = pausa; 0xFF = se acabo
;   0x2895..0x2c9f  (1034 bytes)
DATA_rotulos_final:
	defb 010h,012h,0c3h,0cfh,0ceh,0c7h,0d2h,0c1h,0d4h,0d5h,0d2h,0c1h,0d4h,0c9h,0cfh,0ceh	; 2895  ................
	defb 0d3h,000h,0dch,000h,0feh,000h,010h,005h,0c3h,0c1h,0d3h,0d4h,000h,0feh,000h,00fh	; 28a5  ................
	defb 007h,0c1h,000h,0c8h,0c5h,0d2h,0cfh,000h,011h,00bh,0d2h,0cfh,0c7h,0c5h,0d2h,000h	; 28b5  ................
	defb 0c3h,0cfh,0c2h,0c2h,000h,0feh,000h,00fh,00fh,0c1h,000h,0c3h,0c1h,0d0h,0d4h,0d5h	; 28c5  ................
	defb 0d2h,0c5h,0c4h,000h,0d3h,0cfh,0ceh,000h,011h,00bh,0cah,0c9h,0cdh,0cdh,0d9h,000h	; 28d5  ................
	defb 0c3h,0cfh,0c2h,0c2h,000h,0feh,000h,00fh,009h,0c1h,0ceh,0c9h,0cdh,0c1h,0cch,000h	; 28e5  ................
	defb 0eah,000h,011h,00dh,0c3h,0c8h,0d5h,0c3h,0c8h,0d5h,000h,0cdh,0cfh,0d5h,0d3h,0c5h	; 28f5  ................
	defb 000h,0feh,000h,00fh,009h,0c1h,0ceh,0c9h,0cdh,0c1h,0cch,000h,0ebh,000h,011h,00ch	; 2905  ................
	defb 0c6h,0cch,0d9h,0c9h,0ceh,0c7h,000h,0c2h,0c1h,0d4h,0d4h,000h,0feh,000h,00fh,009h	; 2915  ................
	defb 0c1h,0ceh,0c9h,0cdh,0c1h,0cch,000h,0ech,000h,011h,00dh,0d2h,0c5h,0c4h,000h,0d3h	; 2925  ................
	defb 0c3h,0cfh,0d2h,0d0h,0c9h,0cfh,0ceh,000h,0feh,000h,00fh,009h,0c1h,0ceh,0c9h,0cdh	; 2935  ................
	defb 0c1h,0cch,000h,0edh,000h,011h,00bh,0c2h,0c9h,0c7h,000h,0d3h,0d0h,0c9h,0c4h,0c5h	; 2945  ................
	defb 0d2h,000h,0feh,000h,00fh,008h,0c7h,0c8h,0cfh,0d3h,0d4h,000h,0eah,000h,011h,00eh	; 2955  ................
	defb 0d3h,0cbh,0c5h,0cch,0c5h,0d4h,0cfh,0ceh,000h,0c8h,0c5h,0c1h,0c4h,000h,0feh,000h	; 2965  ................
	defb 00fh,008h,0c7h,0c8h,0cfh,0d3h,0d4h,000h,0ebh,000h,011h,00ch,0c1h,0d8h,0c5h,000h	; 2975  ................
	defb 0c2h,0d2h,0cfh,0d7h,0ceh,0c9h,0c5h,000h,0feh,000h,00fh,008h,0c7h,0c8h,0cfh,0d3h	; 2985  ................
	defb 0d4h,000h,0ech,000h,011h,011h,0d3h,0c9h,0d3h,0d3h,0cfh,0d2h,0d3h,000h,0c4h,0c5h	; 2995  ................
	defb 0d4h,0c8h,0cdh,0c1h,0d4h,0c5h,000h,0feh,000h,00fh,00dh,0c1h,000h,0d0h,0c1h,0d3h	; 29a5  ................
	defb 0d4h,000h,0c7h,0c8h,0cfh,0d3h,0d4h,000h,011h,00fh,0c7h,0c8h,0cfh,0d3h,0d4h,000h	; 29b5  ................
	defb 0d6h,0c9h,0c5h,0d4h,0c3h,0cfh,0ceh,0c7h,000h,0feh,000h,00fh,009h,0c7h,0cfh,0c2h	; 29c5  ................
	defb 0cch,0c9h,0ceh,000h,0eah,000h,011h,00ch,0d7h,0c1h,0cch,0cch,000h,0cdh,0c1h,0d2h	; 29d5  ................
	defb 0cch,0c9h,0ceh,000h,0feh,000h,00fh,009h,0c7h,0cfh,0c2h,0cch,0c9h,0ceh,000h,0ebh	; 29e5  ................
	defb 000h,011h,013h,0d3h,0cbh,0c5h,0cch,0c5h,0d4h,0cfh,0ceh,000h,0c2h,0c1h,0d4h,0d4h	; 29f5  ................
	defb 000h,0c8h,0c5h,0cch,0cch,000h,0feh,000h,00fh,009h,0c7h,0cfh,0c2h,0cch,0c9h,0ceh	; 2a05  ................
	defb 000h,0ech,000h,011h,00ch,0c4h,0c9h,0c5h,0d4h,000h,0c4h,0c5h,0c2h,0cch,0c9h,0ceh	; 2a15  ................
	defb 000h,0feh,000h,00fh,009h,0c7h,0cfh,0c2h,0cch,0c9h,0ceh,000h,0edh,000h,011h,00bh	; 2a25  ................
	defb 0c3h,0c1h,0d2h,0d2h,0d9h,000h,0cbh,0c9h,0c4h,0d3h,000h,0feh,000h,00fh,009h,0c7h	; 2a35  ................
	defb 0cfh,0c2h,0cch,0c9h,0ceh,000h,0eeh,000h,011h,015h,0c8h,0d5h,0ceh,0c4h,0d2h,0c5h	; 2a45  ................
	defb 0c4h,000h,0c6h,0c1h,0c3h,0c5h,0d3h,000h,0c1h,0c9h,0d4h,0cch,0d5h,0cdh,000h,0feh	; 2a55  ................
	defb 000h,00fh,00fh,0c1h,0ceh,000h,0c5h,0d6h,0c9h,0cch,000h,0d3h,0d0h,0c9h,0d2h,0c9h	; 2a65  ................
	defb 0d4h,000h,011h,008h,0c2h,0c9h,0c7h,000h,0c2h,0c5h,0ceh,000h,0feh,000h,010h,006h	; 2a75  ................
	defb 0d3h,0d4h,0c1h,0c6h,0c6h,000h,0feh,000h,00fh,009h,0d0h,0d2h,0cfh,0c4h,0d5h,0c3h	; 2a85  ................
	defb 0c5h,0d2h,000h,011h,010h,0cbh,0d5h,0ceh,0c9h,0c8h,0c9h,0cbh,0cfh,000h,0cbh,0c1h	; 2a95  ................
	defb 0c7h,0c1h,0d7h,0c1h,000h,0feh,000h,00eh,00ch,0c7h,0c1h,0cdh,0c5h,000h,0c4h,0c5h	; 2aa5  ................
	defb 0d3h,0c9h,0c7h,0ceh,000h,010h,011h,0d4h,0c1h,0cbh,0c1h,0d9h,0d5h,0cbh,0c9h,000h	; 2ab5  ................
	defb 0cfh,0ceh,0cfh,0c4h,0c5h,0d2h,0c1h,000h,012h,011h,0c8h,0c9h,0cbh,0cfh,0ceh,0cfh	; 2ac5  ................
	defb 0d2h,0c9h,000h,0d3h,0d5h,0dah,0d5h,0cbh,0c9h,000h,000h,0feh,000h,00fh,00dh,0c4h	; 2ad5  ................
	defb 0c5h,0d3h,0c9h,0c7h,0ceh,000h,0d3h,0d4h,0c1h,0c6h,0c6h,000h,011h,00bh,0d4h,0c1h	; 2ae5  ................
	defb 0cbh,0d5h,000h,0d3h,0c1h,0d4h,0cfh,0c8h,000h,0feh,000h,00fh,00fh,0d3h,0cfh,0d5h	; 2af5  ................
	defb 0ceh,0c4h,000h,0c5h,0ceh,0c7h,0c9h,0ceh,0c5h,0c5h,0d2h,000h,011h,00fh,0cdh,0c1h	; 2b05  ................
	defb 0d3h,0c1h,0d4h,0c1h,0cbh,0c1h,000h,0cfh,0dah,0c1h,0cbh,0c9h,000h,0feh,000h,00fh	; 2b15  ................
	defb 011h,0c3h,0c8h,0c9h,0c6h,0c6h,000h,0d0h,0d2h,0cfh,0c7h,0d2h,0c1h,0cdh,0cdh,0c5h	; 2b25  ................
	defb 0d2h,000h,011h,010h,0c8h,0c9h,0cbh,0cfh,0ceh,0cfh,0d2h,0c9h,000h,0d3h,0d5h,0dah	; 2b35  ................
	defb 0d5h,0cbh,0c9h,000h,0feh,000h,00eh,00bh,0d0h,0d2h,0cfh,0c7h,0d2h,0c1h,0cdh,0cdh	; 2b45  ................
	defb 0c5h,0d2h,000h,010h,013h,0d9h,0cfh,0d3h,0c8h,0c9h,0c1h,0cbh,0c9h,000h,0d3h,0c1h	; 2b55  ................
	defb 0cbh,0c1h,0c7h,0d5h,0c3h,0c8h,0c9h,000h,012h,00fh,0cdh,0c1h,0d3h,0c1h,0d4h,0c1h	; 2b65  ................
	defb 0cbh,0c1h,000h,0cfh,0dah,0c1h,0cbh,0c9h,000h,0feh,000h,00fh,00ah,0c1h,0ceh,0ceh	; 2b75  ................
	defb 0cfh,0d5h,0ceh,0c3h,0c5h,0d2h,000h,011h,00fh,0ceh,0cfh,0d2h,0c9h,0cbh,0cfh,000h	; 2b85  ................
	defb 0cfh,0cbh,0d5h,0cdh,0d5h,0d2h,0c1h,000h,0feh,000h,00fh,010h,0d7h,0cfh,0d2h,0cbh	; 2b95  ................
	defb 0c9h,0ceh,0c7h,000h,0c4h,0c5h,0c2h,0d5h,0c7h,0c5h,0d2h,000h,011h,011h,0d4h,0c1h	; 2ba5  ................
	defb 0c4h,0c1h,0d3h,0c8h,0c9h,000h,0d7h,0c1h,0d4h,0c1h,0ceh,0c1h,0c2h,0c5h,000h,0feh	; 2bb5  ................
	defb 000h,00eh,011h,0d7h,0cfh,0d2h,0cbh,0c9h,0ceh,0c7h,000h,0c4h,0c1h,0d4h,0c1h,000h	; 2bc5  ................
	defb 0cdh,0c1h,0ceh,000h,010h,00dh,0d4h,0c1h,0cbh,0c1h,000h,0c9h,0d7h,0c1h,0cdh,0cfh	; 2bd5  ................
	defb 0d4h,0cfh,000h,012h,010h,0d2h,0d5h,0cdh,0c9h,0cbh,0cfh,000h,0d4h,0c1h,0cbh,0c1h	; 2be5  ................
	defb 0d9h,0c1h,0d3h,0d5h,000h,0feh,000h,00ch,012h,0d3h,0d0h,0c5h,0c3h,0c9h,0c1h,0cch	; 2bf5  ................
	defb 000h,0d4h,0c8h,0c1h,0ceh,0cbh,0d3h,000h,0d4h,0cfh,000h,00eh,011h,0c8h,0c9h,0d2h	; 2c05  ................
	defb 0cfh,0ceh,0cfh,0c2h,0d5h,000h,0d3h,0d5h,0dah,0d5h,0cbh,0c9h,000h,000h,010h,011h	; 2c15  ................
	defb 0d4h,0c1h,0cbh,0c1h,0d3h,0c8h,0c9h,000h,0cdh,0c1h,0d4h,0d3h,0d5h,0d5h,0d2h,0c1h	; 2c25  ................
	defb 000h,012h,012h,0c6h,0cdh,0ddh,0fch,000h,0d0h,0c3h,0ddh,0fdh,0fdh,0e9h,0eah,000h	; 2c35  ................
	defb 0ceh,0c9h,0c3h,0c5h,000h,014h,00dh,0d3h,0d9h,0ceh,0d4h,0c1h,0d8h,000h,0c5h,0d2h	; 2c45  ................
	defb 0d2h,0cfh,0d2h,000h,0feh,000h,00fh,00dh,0d0h,0d2h,0c5h,0d3h,0c5h,0ceh,0d4h,0c5h	; 2c55  ................
	defb 0c4h,000h,0c2h,0d9h,000h,011h,013h,0d0h,0cfh,0ceh,0d9h,000h,0c9h,0ceh,0c3h,0cfh	; 2c65  ................
	defb 0d2h,0d0h,0cfh,0d2h,0c1h,0d4h,0c9h,0cfh,0ceh,000h,0feh,000h,010h,010h,0dfh,0eah	; 2c75  ................
	defb 0feh,0fdh,0fch,000h,0d0h,0cfh,0ceh,0d9h,000h,0c9h,0ceh,0c3h,0deh,000h,0feh,000h	; 2c85  ................
	defb 010h,008h,0d4h,0c8h,0c5h,000h,0c5h,0ceh,0c4h,000h	; 2c95  ..........

; ----------------------------------------------------------------------
; DATOS suelto_1: un byte entre los rotulos y la animacion
;   0x2c9f..0x2ca0  (1 bytes)
DATA_suelto_1:
	defb 0ffh	; 2c9f

; ----------------------------------------------------------------------
; DATOS monstruo_presentacion: los tres pasos del que se lleva al chico en la
;   presentacion (4 filas de 5 letras) y los dos del padre con Jimmy, que
;   saludan en el final (0x2CDC y 0x2CEE, 6 filas de 3)
;   0x2ca0..0x2d00  (96 bytes)
DATA_monstruo_presentacion:
	defb 090h,092h,000h,000h,091h,093h,099h,000h,094h,096h,09ah,001h,095h,097h,09bh,09dh,001h,098h,09ch,09eh	; 2ca0  ....................
	defb 080h,082h,000h,000h,081h,083h,089h,000h,09fh,085h,0a4h,001h,0a0h,0a2h,0a5h,0a7h,0a1h,0a3h,0a6h,0a8h	; 2cb4  ....................
	defb 080h,082h,000h,000h,081h,083h,089h,000h,0beh,085h,08ah,08bh,084h,086h,08ch,08eh,087h,088h,08dh,08fh	; 2cc8  ....................
	defb 001h,0a9h,001h,001h,001h,001h,0aah,0ach,0aeh,0b0h,0b2h,0b4h,0abh,0adh,0afh,0b1h,0b3h,0b5h,0b6h,0a9h	; 2cdc  ....................
	defb 0b8h,001h,001h,001h,0b7h,0ach,0b9h,0bah,0b2h,0bch,0abh,0adh,0afh,0bbh,0b3h,0bdh	; 2cf0  ................

; ----------------------------------------------------------------------
; DATOS nombres_titulo: las 32 x 24 letras de la pantalla del titulo
;   0x2d00..0x3000  (768 bytes)
DATA_nombres_titulo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,008h,00eh,000h,000h,000h,000h,000h,000h,000h,02ch,031h,036h,03bh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2d00  ...................,16;.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,009h,00fh,014h,018h,01ch,020h,000h,000h,028h,02dh,032h,037h,03ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2d20  ............... ..(-27<.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,00ah,010h,015h,019h,01dh,021h,024h,026h,029h,02eh,033h,038h,03dh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2d40  ...............!$&).38=.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,005h,00bh,011h,016h,01ah,01eh,022h,025h,027h,02ah,02fh,034h,039h,03eh,000h,000h,0e6h,000h,000h,000h,000h,000h,000h	; 2d60  ..............."%'*/49>.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,00ch,012h,017h,01bh,01fh,023h,046h,049h,02bh,030h,035h,03ah,03fh,000h,0e0h,0e2h,0e4h,000h,000h,000h,000h,000h	; 2d80  ...............#FI+05:?.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,050h,007h,00dh,013h,000h,040h,042h,044h,047h,04ah,04ch,04eh,07ah,07bh,07ch,000h,0e1h,0e3h,0e5h,0e8h,000h,000h,000h,000h	; 2da0  ........P....@BDGJLNz{|.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,041h,043h,045h,048h,04bh,04dh,04fh,000h,000h,000h,000h,000h,0e7h,0e8h,000h,000h,000h,000h,000h	; 2dc0  .............ACEHKMO............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,052h,053h,054h,055h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2de0  ..............RSTU..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,056h,057h,058h,059h,05ah,05bh,05ch,05dh,05eh,05fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e00  ...........VWXYZ[\]^_...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,078h,060h,061h,062h,063h,064h,065h,066h,067h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e20  ............x`abcdefg...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,068h,069h,06ah,06bh,06ch,06dh,06eh,06fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e40  .............hijklmno...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,079h,075h,000h,076h,070h,071h,072h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e60  ..............yu.vpqr...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,077h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e80  ...................w............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f0h,0f2h,0f4h,0f6h,0f8h,0fah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ea0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f1h,0f3h,0f5h,0f7h,0f9h,0fbh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ec0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ee0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0d0h,0d5h,0d3h,0c8h,000h,0c2h,0d5h,0d4h,0d4h,0cfh,0ceh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2f00  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2f20  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2f40  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2f60  ................................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,0a9h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 2f80  ................................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,0aah,0ach,0aeh,0b0h,0b2h,0b4h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 2fa0  ................................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,0abh,0adh,0afh,0b1h,0b3h,0b5h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 2fc0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2fe0  ................................

; ----------------------------------------------------------------------
; DATOS color_titulo: los colores de las 256 letras del titulo
;   0x3000..0x3800  (2048 bytes)
DATA_color_titulo:
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3000  aaaaaaaa
	defb 0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh	; 3008  ........
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3010  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3018  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3020  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3028  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3030  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3038  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3040  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3048  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3050  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3058  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3060  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3068  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3070  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3078  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3080  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3088  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3090  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3098  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 30a0  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 30a8  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 30b0  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 30b8  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 30c0  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 30c8  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 30d0  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 30d8  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 30e0  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 30e8  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 30f0  aaaaaaaa
	defb 061h,061h,061h,061h,0a1h,0a1h,0a1h,0a1h	; 30f8  aaaa....
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3100  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3108  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3110  aaaaaaaa
	defb 061h,061h,061h,061h,0a1h,0a1h,0a1h,0a1h	; 3118  aaaa....
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3120  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3128  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3130  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3138  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3140  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3148  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3150  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3158  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3160  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3168  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3170  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3178  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3180  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3188  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3190  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3198  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 31a0  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 31a8  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 31b0  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 31b8  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 31c0  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 31c8  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 31d0  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 31d8  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 31e0  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 31e8  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 31f0  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 31f8  aaaaaaaa
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 3200  ........
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 3208  ........
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 3210  ........
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 3218  ........
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 3220  ........
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 3228  ........
	defb 061h,061h,061h,0a1h,0a1h,0a1h,0a1h,0a1h	; 3230  aaa.....
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 3238  ........
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 3240  ........
	defb 061h,061h,061h,0a1h,0a1h,0a1h,0a1h,0a1h	; 3248  aaa.....
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 3250  ........
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 3258  ........
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 3260  ........
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 3268  ........
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 3270  ........
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; 3278  ........
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 3280  aaaaaaaa
	defb 001h,001h,001h,0c1h,001h,001h,001h,001h	; 3288  ........
	defb 071h,071h,071h,071h,071h,071h,071h,071h	; 3290  qqqqqqqq
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; 3298  ........
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; 32a0  ........
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; 32a8  ........
	defb 051h,051h,071h,07eh,051h,051h,051h,051h	; 32b0  QQq~QQQQ
	defb 071h,071h,071h,07eh,04eh,05eh,051h,051h	; 32b8  qqq~N^QQ
	defb 071h,074h,047h,054h,054h,051h,051h,051h	; 32c0  qtGTTQQQ
	defb 074h,074h,054h,054h,054h,054h,051h,051h	; 32c8  ttTTTTQQ
	defb 017h,047h,047h,045h,045h,015h,015h,015h	; 32d0  .GGEE...
	defb 0e1h,0e1h,0e7h,0e7h,075h,075h,075h,075h	; 32d8  ....uuuu
	defb 0e1h,0e1h,0e1h,071h,071h,057h,057h,047h	; 32e0  ...qqWWG
	defb 071h,071h,071h,071h,071h,071h,075h,075h	; 32e8  qqqqqquu
	defb 071h,071h,071h,071h,071h,071h,071h,071h	; 32f0  qqqqqqqq
	defb 071h,071h,071h,071h,071h,071h,071h,071h	; 32f8  qqqqqqqq
	defb 051h,051h,071h,071h,071h,071h,071h,0e1h	; 3300  QQqqqqq.
	defb 015h,015h,015h,017h,017h,017h,017h,017h	; 3308  ........
	defb 015h,045h,075h,075h,015h,015h,015h,041h	; 3310  .Euu...A
	defb 045h,045h,045h,045h,045h,045h,045h,045h	; 3318  EEEEEEEE
	defb 047h,047h,045h,045h,045h,045h,045h,045h	; 3320  GGEEEEEE
	defb 047h,047h,047h,045h,045h,045h,045h,045h	; 3328  GGGEEEEE
	defb 017h,017h,057h,047h,047h,047h,047h,047h	; 3330  ..WGGGGG
	defb 071h,071h,071h,071h,071h,071h,071h,071h	; 3338  qqqqqqqq
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; 3340  ........
	defb 051h,0e1h,0e5h,015h,014h,051h,051h,051h	; 3348  Q....QQQ
	defb 045h,045h,045h,045h,045h,015h,015h,015h	; 3350  EEEEE...
	defb 015h,015h,045h,045h,045h,015h,015h,015h	; 3358  ..EEE...
	defb 015h,015h,045h,045h,045h,015h,015h,015h	; 3360  ..EEE...
	defb 045h,045h,045h,045h,045h,015h,015h,015h	; 3368  EEEEE...
	defb 084h,0e5h,0e5h,0e5h,0e5h,085h,085h,085h	; 3370  ........
	defb 081h,081h,0e1h,0e1h,0e1h,081h,081h,081h	; 3378  ........
	defb 051h,051h,051h,051h,051h,051h,051h,051h	; 3380  QQQQQQQQ
	defb 081h,081h,081h,081h,081h,081h,081h,081h	; 3388  ........
	defb 081h,081h,081h,081h,081h,081h,081h,081h	; 3390  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 3398  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 33a0  ........
	defb 051h,051h,051h,051h,051h,051h,051h,051h	; 33a8  QQQQQQQQ
	defb 051h,051h,051h,051h,051h,051h,051h,051h	; 33b0  QQQQQQQQ
	defb 081h,081h,081h,081h,081h,081h,081h,081h	; 33b8  ........
	defb 051h,051h,051h,051h,051h,051h,051h,051h	; 33c0  QQQQQQQQ
	defb 051h,051h,051h,051h,051h,051h,051h,051h	; 33c8  QQQQQQQQ
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 33d0  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 33d8  aaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; 33e0  aaaaaaaa
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 33e8  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 33f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 33f8  ........
	defb 0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h	; 3400  ........
	defb 01ch,01ch,01bh,01bh,01bh,01bh,01bh,01bh	; 3408  ........
	defb 0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h	; 3410  ........
	defb 0c1h,0c1h,0c1h,0bch,0cbh,0cbh,01bh,0b1h	; 3418  ........
	defb 0dch,0dch,0bch,0bch,0bch,0dbh,0dch,0dch	; 3420  ........
	defb 0b1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 3428  ........
	defb 01fh,01ch,01ch,01ch,01ch,01ch,01ch,01ch	; 3430  ........
	defb 0cdh,0cdh,0cdh,0cdh,0cdh,01dh,01dh,01dh	; 3438  ........
	defb 0cdh,0cdh,0cdh,0cdh,0cdh,0cdh,01dh,01dh	; 3440  ........
	defb 0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h	; 3448  ........
	defb 0cdh,0cdh,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h	; 3450  ........
	defb 0cdh,0cdh,0cdh,0cdh,0cdh,0cdh,0cdh,0cdh	; 3458  ........
	defb 0bch,0bch,0bch,0bch,0bch,0bch,0bch,0bch	; 3460  ........
	defb 0cdh,0cdh,0cdh,0cdh,0cdh,0cdh,0cdh,0cdh	; 3468  ........
	defb 0cdh,0cdh,0cdh,0cdh,0cdh,0cdh,01dh,01dh	; 3470  ........
	defb 01dh,01dh,01dh,01dh,01dh,01dh,01dh,01dh	; 3478  ........
	defb 01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch	; 3480  ........
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; 3488  ........
	defb 0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h	; 3490  ........
	defb 0cbh,0cbh,0cbh,0cbh,01bh,01bh,01bh,01fh	; 3498  ........
	defb 0dch,0dch,0dch,0dch,0dch,0dch,0dch,0dch	; 34a0  ........
	defb 0cdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh	; 34a8  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0c1h	; 34b0  ........
	defb 0c1h,0cbh,0cbh,0cbh,0cbh,0cbh,0cdh,0cdh	; 34b8  ........
	defb 0cdh,0cdh,0cdh,0cdh,0cdh,01dh,01dh,01dh	; 34c0  ........
	defb 01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch	; 34c8  ........
	defb 0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0cdh,0cdh	; 34d0  ........
	defb 0dch,0dch,0dch,0dch,0dch,01ch,01ch,01ch	; 34d8  ........
	defb 0c1h,0c1h,0c1h,0cdh,0cdh,01dh,01dh,01dh	; 34e0  ........
	defb 0d1h,0dbh,0dbh,0dbh,0dbh,0dbh,0d1h,0d1h	; 34e8  ........
	defb 01dh,01dh,01dh,01dh,0cdh,01dh,01dh,01dh	; 34f0  ........
	defb 0bdh,0bdh,0cdh,0cdh,0cdh,0cdh,0cdh,0cdh	; 34f8  ........
	defb 0cdh,0cdh,0cdh,0cdh,0cdh,0cdh,0cdh,0cdh	; 3500  ........
	defb 0dch,0dch,0d1h,011h,0ddh,0ddh,0ddh,0ddh	; 3508  ........
	defb 0cbh,0cbh,0cbh,0cbh,0cbh,0cbh,0cbh,0cbh	; 3510  ........
	defb 0cdh,01dh,01dh,01dh,0cdh,01dh,01dh,01dh	; 3518  ........
	defb 0cdh,0cdh,0c1h,0cdh,0cdh,0cdh,0cdh,0cdh	; 3520  ........
	defb 0cch,0cch,0dch,0cch,0cch,0cch,0cch,0cch	; 3528  ........
	defb 0dch,0dch,0dch,0dch,0dch,0dch,0dch,0dch	; 3530  ........
	defb 0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0cdh,0dch	; 3538  ........
	defb 0cdh,0c1h,0c1h,0c1h,0c1h,0d1h,0d1h,0d1h	; 3540  ........
	defb 01dh,01dh,01dh,01bh,01bh,01bh,0bdh,0bch	; 3548  ........
	defb 0cdh,0cdh,0cdh,0cdh,0cdh,0cdh,0bdh,0bdh	; 3550  ........
	defb 0bdh,00dh,00dh,00dh,00dh,00dh,00dh,01dh	; 3558  ........
	defb 00ch,00ch,00ch,00ch,00ch,00ch,001h,00ch	; 3560  ........
	defb 0dch,0dch,0dch,0dch,0dch,0d1h,0d1h,0d1h	; 3568  ........
	defb 0cdh,0cdh,0cdh,0cdh,0cdh,0cdh,0bdh,0bdh	; 3570  ........
	defb 0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,0bdh,01dh	; 3578  ........
	defb 04dh,04dh,04dh,04dh,04dh,04dh,04dh,04dh	; 3580  MMMMMMMM
	defb 04dh,04dh,0bdh,04dh,04dh,04dh,04dh,01dh	; 3588  MM.MMMM.
	defb 0d1h,0d1h,0b1h,01bh,01bh,0dbh,0b4h,004h	; 3590  ........
	defb 004h,004h,004h,00eh,00eh,0deh,0deh,0d1h	; 3598  ........
	defb 00dh,00dh,00dh,00dh,00dh,00dh,04dh,04dh	; 35a0  ......MM
	defb 04dh,04dh,0bdh,00dh,00dh,00dh,00dh,01dh	; 35a8  MM......
	defb 0cdh,0cdh,0bdh,0bdh,0cdh,0cdh,0cdh,0cdh	; 35b0  ........
	defb 0cdh,0cdh,0cdh,0cdh,0cdh,0cdh,0cdh,0cdh	; 35b8  ........
	defb 0cdh,0cdh,0bdh,0bdh,0cdh,0cdh,0cdh,0cdh	; 35c0  ........
	defb 0cdh,0cdh,0cdh,0cdh,0cdh,0cdh,0cdh,0cdh	; 35c8  ........
	defb 00dh,00dh,00dh,00dh,00dh,0bdh,04dh,04dh	; 35d0  ......MM
	defb 04dh,04dh,04dh,04dh,04dh,04dh,04dh,04dh	; 35d8  MMMMMMMM
	defb 00dh,00dh,00dh,00dh,00dh,0bdh,04dh,04dh	; 35e0  ......MM
	defb 04dh,04dh,04dh,04dh,04dh,04dh,04dh,04dh	; 35e8  MMMMMMMM
	defb 0bdh,0bdh,0cdh,0cdh,0cdh,0cdh,0cdh,0cdh	; 35f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 35f8  ........
	defb 015h,015h,015h,015h,015h,015h,015h,015h	; 3600  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 3608  ........
	defb 0a1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 3610  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 3618  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 3620  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 3628  ........
	defb 0a1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 3630  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 3638  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 3640  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 3648  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 3650  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 3658  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 3660  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 3668  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 3670  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 3678  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 3680  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 3688  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 3690  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 3698  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 36a0  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 36a8  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 36b0  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 36b8  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 36c0  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 36c8  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 36d0  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 36d8  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 36e0  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 36e8  ........
	defb 091h,091h,091h,091h,091h,0a1h,0a1h,091h	; 36f0  ........
	defb 0f1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; 36f8  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 3700  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 3708  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 3710  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 3718  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 3720  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 3728  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 3730  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 3738  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 3740  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 3748  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 3750  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 3758  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 3760  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 3768  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 3770  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 3778  ........
	defb 081h,081h,081h,081h,081h,081h,081h,081h	; 3780  ........
	defb 081h,081h,081h,081h,081h,081h,081h,081h	; 3788  ........
	defb 081h,081h,081h,081h,081h,081h,081h,081h	; 3790  ........
	defb 081h,081h,081h,081h,081h,081h,081h,081h	; 3798  ........
	defb 081h,081h,081h,081h,081h,081h,081h,081h	; 37a0  ........
	defb 081h,081h,081h,081h,081h,081h,081h,081h	; 37a8  ........
	defb 081h,081h,081h,081h,081h,081h,081h,081h	; 37b0  ........
	defb 081h,081h,081h,081h,081h,081h,081h,081h	; 37b8  ........
	defb 081h,081h,081h,081h,081h,081h,081h,081h	; 37c0  ........
	defb 081h,081h,081h,081h,081h,081h,081h,081h	; 37c8  ........
	defb 081h,081h,081h,081h,081h,081h,081h,081h	; 37d0  ........
	defb 081h,081h,081h,081h,081h,081h,081h,081h	; 37d8  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 37e0  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 37e8  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; 37f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 37f8  ........

; ----------------------------------------------------------------------
; DATOS dibujo_titulo: sus dibujos; el ultimo, el 0xFF, lo tapa en parte la
;   firma
;   0x3800..0x3ffa  (2042 bytes)
DATA_dibujo_titulo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 3800  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 3808  ........
	defb 000h,000h,000h,000h,001h,005h,00bh,014h	; 3810  ........
	defb 02ah,015h,02bh,015h,02bh,015h,02bh,015h	; 3818  *.+.+.+.
	defb 02bh,015h,02bh,015h,02bh,015h,02bh,015h	; 3820  +.+.+.+.
	defb 02bh,015h,02bh,015h,02ah,014h,02bh,015h	; 3828  +.+.*.+.
	defb 02bh,015h,02bh,017h,02bh,057h,0a7h,04fh	; 3830  +.+.+W.O
	defb 09fh,03fh,0beh,07ch,0b0h,060h,000h,000h	; 3838  .?.|.`..
	defb 000h,001h,005h,00bh,095h,0e9h,0ffh,00fh	; 3840  ........
	defb 02fh,0e0h,0ffh,0fah,0f5h,0fah,0f3h,0fbh	; 3848  /.......
	defb 0f4h,0f8h,0f7h,0fbh,0f4h,0fah,0f5h,0fbh	; 3850  ........
	defb 0f5h,0fbh,0f5h,0fbh,0f5h,073h,035h,0bah	; 3858  .....s5.
	defb 0f5h,0fah,0f5h,0eah,0e5h,0cah,09fh,0afh	; 3860  ........
	defb 05fh,02fh,05ch,000h,000h,000h,000h,000h	; 3868  _/\.....
	defb 000h,080h,0e0h,0f8h,0f8h,0f8h,0f8h,0fch	; 3870  ........
	defb 0ffh,0ffh,0ffh,07fh,00bh,0e4h,0ebh,0ffh	; 3878  ........
	defb 07fh,0e7h,0f3h,0efh,06fh,01bh,098h,0ffh	; 3880  ....o...
	defb 0cdh,0cch,0ffh,0cch,0cch,0ffh,0ffh,070h	; 3888  .......p
	defb 076h,0feh,076h,0feh,0e6h,0eeh,0d7h,0efh	; 3890  v.v.....
	defb 097h,000h,000h,000h,000h,000h,000h,000h	; 3898  ........
	defb 000h,0f0h,0f1h,0f0h,0f1h,030h,041h,000h	; 38a0  .....0A.
	defb 0c3h,0c5h,00bh,087h,057h,00fh,013h,0cah	; 38a8  ....W...
	defb 0d4h,0c1h,0c0h,0c1h,0c0h,0c1h,0c0h,001h	; 38b0  ........
	defb 0c0h,0d9h,0f8h,0f9h,000h,061h,0e0h,0f0h	; 38b8  .....a..
	defb 000h,000h,058h,09ch,05ch,09ch,04ch,08ch	; 38c0  ..X.\.L.
	defb 0cch,0e5h,0f7h,0b7h,0b5h,075h,034h,074h	; 38c8  .....u4t
	defb 0b4h,07ch,0b4h,07ch,0b4h,07ch,0bch,07ch	; 38d0  .|.|.|.|
	defb 0bch,07ch,0bch,07ch,0bch,07ch,0b0h,000h	; 38d8  .|.|.|..
	defb 000h,000h,000h,01ch,0bdh,05fh,0bdh,05fh	; 38e0  ....._._
	defb 0bfh,05fh,01fh,0b9h,0bbh,095h,08bh,095h	; 38e8  ._......
	defb 05fh,02fh,05fh,00bh,005h,00bh,005h,00bh	; 38f0  _/_.....
	defb 005h,05fh,0bfh,05fh,0cdh,0c7h,0e3h,0e2h	; 38f8  ._._....
	defb 000h,000h,000h,000h,0c0h,0c0h,0c0h,0c0h	; 3900  ........
	defb 0f8h,0f8h,0f8h,0c0h,0c0h,0c0h,0c0h,0c0h	; 3908  ........
	defb 098h,0d8h,0f8h,0c0h,0c0h,0c0h,0c0h,0c0h	; 3910  ........
	defb 0c0h,0f8h,0f8h,0f8h,080h,0c0h,068h,04ch	; 3918  ......hL
	defb 000h,000h,001h,003h,00fh,01fh,03fh,07dh	; 3920  ......?}
	defb 071h,0e9h,0d5h,0ebh,0d7h,0efh,0d6h,07eh	; 3928  q......~
	defb 000h,000h,0e0h,0f8h,0fch,0fdh,0fdh,09dh	; 3930  ........
	defb 0abh,0dfh,0afh,05fh,0afh,02eh,05fh,09eh	; 3938  ..._.._.
	defb 000h,001h,003h,007h,00fh,00eh,01ch,03ch	; 3940  .......<
	defb 07bh,033h,02fh,00eh,00eh,087h,047h,0a6h	; 3948  {3/...G.
	defb 0c7h,0a7h,057h,0a6h,057h,0a6h,047h,0a6h	; 3950  ..W.W.G.
	defb 046h,08bh,00eh,00fh,00fh,00fh,003h,000h	; 3958  F.......
	defb 000h,000h,000h,000h,000h,000h,000h,050h	; 3960  .......P
	defb 0eah,0f5h,0fah,09dh,02eh,0d7h,0efh,0d4h	; 3968  ........
	defb 0fdh,0fch,0ceh,00dh,07eh,0fdh,08eh,00dh	; 3970  ....~...
	defb 0feh,0fdh,05eh,081h,042h,0bdh,05eh,0bdh	; 3978  ..^.B.^.
	defb 07eh,0fdh,0feh,0fdh,0deh,0ddh,0deh,019h	; 3980  ~.......
	defb 000h,000h,000h,000h,003h,00fh,001h,006h	; 3988  ........
	defb 003h,007h,09fh,0ffh,0ffh,0f9h,0ebh,0f7h	; 3990  ........
	defb 0efh,0efh,02fh,00eh,08fh,00eh,08eh,007h	; 3998  ../.....
	defb 083h,00ah,08bh,00bh,08bh,00fh,08fh,00fh	; 39a0  ........
	defb 08eh,00fh,08eh,003h,08ah,00bh,08fh,00fh	; 39a8  ........
	defb 000h,000h,070h,0f8h,0f4h,0c9h,0d7h,0dfh	; 39b0  ..p.....
	defb 0ffh,0ffh,0ffh,0d7h,02fh,057h,0f7h,0f6h	; 39b8  ..../W..
	defb 0dah,095h,01ah,0b5h,07ah,0b5h,07ah,0f5h	; 39c0  ....z.z.
	defb 0fah,0a0h,040h,0e0h,0fdh,0feh,0fdh,0feh	; 39c8  ..@.....
	defb 0bdh,05eh,0bdh,05eh,0bdh,05eh,0fdh,0f6h	; 39d0  .^.^.^..
	defb 000h,000h,000h,000h,000h,040h,0a0h,050h	; 39d8  .....@.P
	defb 0a8h,050h,0a8h,050h,0a8h,050h,0a8h,050h	; 39e0  .P.P.P.P
	defb 0a8h,050h,000h,000h,000h,000h,000h,000h	; 39e8  .P......
	defb 000h,000h,000h,000h,040h,0a0h,040h,0a0h	; 39f0  ....@.@.
	defb 040h,0a0h,040h,0a0h,040h,0a0h,040h,0a0h	; 39f8  @.@.@.@.
	defb 007h,00fh,01fh,001h,003h,003h,007h,007h	; 3a00  ........
	defb 00eh,00ch,018h,030h,030h,060h,0c0h,000h	; 3a08  ...00`..
	defb 0f8h,0ffh,0ffh,0c7h,0c6h,086h,006h,00eh	; 3a10  ........
	defb 00eh,0ceh,07eh,03ch,018h,000h,000h,000h	; 3a18  ..~<....
	defb 00eh,00eh,00eh,00eh,00eh,01ch,038h,030h	; 3a20  ......80
	defb 070h,060h,0c0h,080h,080h,000h,000h,000h	; 3a28  p`......
	defb 07dh,03ah,000h,000h,006h,033h,019h,00ch	; 3a30  }:...3..
	defb 0c8h,0e0h,0e0h,0e0h,0e0h,060h,070h,038h	; 3a38  .....`p8
	defb 018h,00ch,00ch,006h,004h,000h,000h,000h	; 3a40  ........
	defb 03dh,0fah,0fdh,000h,000h,000h,080h,062h	; 3a48  =......b
	defb 063h,063h,0e3h,0e3h,0e3h,063h,063h,047h	; 3a50  cc...ccG
	defb 006h,00eh,01ch,038h,070h,060h,0c0h,080h	; 3a58  ...8p`..
	defb 020h,0b8h,09eh,08fh,087h,082h,080h,000h	; 3a60   .......
	defb 001h,007h,01fh,03eh,018h,000h,000h,000h	; 3a68  ...>....
	defb 004h,004h,00ch,008h,018h,038h,030h,070h	; 3a70  .....80p
	defb 0f0h,0f0h,0e0h,000h,000h,000h,000h,000h	; 3a78  ........
	defb 002h,005h,00ah,005h,00ah,015h,000h,000h	; 3a80  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 3a88  ........
	defb 000h,000h,000h,000h,000h,000h,003h,01fh	; 3a90  ........
	defb 000h,000h,000h,000h,000h,0e0h,0f0h,078h	; 3a98  .......x
	defb 008h,010h,010h,010h,008h,00ch,006h,003h	; 3aa0  ........
	defb 000h,000h,000h,000h,000h,008h,010h,010h	; 3aa8  ........
	defb 000h,000h,00fh,003h,07fh,03fh,01fh,004h	; 3ab0  .....?..
	defb 001h,007h,0bfh,0c0h,0c1h,0e7h,0ceh,086h	; 3ab8  ........
	defb 0ffh,0ddh,06fh,06ah,0fdh,0aeh,02ch,004h	; 3ac0  ..oj..,.
	defb 0fdh,046h,013h,0bdh,06ah,0d7h,07fh,03fh	; 3ac8  .F..j..?
	defb 001h,090h,0e5h,038h,052h,034h,078h,0e0h	; 3ad0  ...8R4x.
	defb 063h,013h,007h,00eh,03bh,00fh,012h,040h	; 3ad8  c...;..@
	defb 010h,020h,060h,0f5h,0ffh,040h,000h,0d2h	; 3ae0  . `..@..
	defb 000h,000h,000h,088h,0f3h,0feh,07fh,0dfh	; 3ae8  ........
	defb 000h,000h,000h,000h,000h,000h,080h,0d0h	; 3af0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 3af8  ........
	defb 004h,004h,001h,001h,003h,007h,00fh,007h	; 3b00  ........
	defb 082h,001h,027h,01ch,030h,044h,048h,083h	; 3b08  ..'.0DH.
	defb 0a2h,001h,0c0h,0e0h,020h,070h,0d8h,078h	; 3b10  .... p.x
	defb 069h,0bdh,05eh,00fh,009h,001h,000h,000h	; 3b18  i.^.....
	defb 0a5h,056h,0ffh,0f7h,09bh,03eh,0adh,048h	; 3b20  .V...>.H
	defb 050h,0b4h,0edh,0ffh,05bh,0d7h,089h,000h	; 3b28  P...[...
	defb 009h,003h,020h,084h,040h,0e9h,0c7h,09eh	; 3b30  .. .@...
	defb 020h,0e0h,0e0h,0c0h,080h,0c0h,020h,000h	; 3b38   ..... .
	defb 00eh,00eh,005h,001h,000h,000h,000h,000h	; 3b40  ........
	defb 0fbh,0f7h,0e4h,021h,042h,07bh,027h,01ch	; 3b48  ...!B{'.
	defb 0ddh,0afh,04fh,08eh,018h,03fh,0cfh,007h	; 3b50  ..O..?..
	defb 0f0h,01dh,0fch,05dh,000h,085h,0fdh,0fdh	; 3b58  ...]....
	defb 003h,0d4h,094h,090h,041h,0d1h,0d3h,0c3h	; 3b60  ....A...
	defb 0fah,0dfh,087h,011h,004h,080h,080h,0c2h	; 3b68  ........
	defb 003h,087h,01bh,03dh,01eh,034h,06ah,057h	; 3b70  ...=.4jW
	defb 088h,070h,080h,0c0h,0e0h,0c0h,070h,008h	; 3b78  .p....p.
	defb 02fh,027h,006h,002h,002h,002h,000h,002h	; 3b80  /'......
	defb 0f6h,0cah,0eah,0aah,0abh,089h,099h,015h	; 3b88  ........
	defb 0a6h,050h,040h,040h,040h,000h,000h,000h	; 3b90  .P@@@...
	defb 0c7h,087h,086h,006h,006h,00eh,07ch,018h	; 3b98  ......|.
	defb 001h,003h,003h,007h,006h,00ch,018h,000h	; 3ba0  ........
	defb 0f0h,0c0h,000h,000h,000h,000h,000h,000h	; 3ba8  ........
	defb 018h,018h,010h,010h,000h,000h,000h,000h	; 3bb0  ........
	defb 014h,012h,01ah,029h,048h,088h,088h,010h	; 3bb8  ...)H...
	defb 086h,002h,002h,002h,000h,002h,000h,000h	; 3bc0  ........
	defb 003h,001h,000h,000h,000h,000h,000h,000h	; 3bc8  ........
	defb 08fh,00fh,007h,001h,000h,000h,000h,000h	; 3bd0  ........
	defb 0d5h,0eeh,0f1h,0feh,07dh,01eh,000h,000h	; 3bd8  ....}...
	defb 040h,0a0h,040h,0a0h,040h,0a0h,000h,000h	; 3be0  @.@.@...
	defb 021h,003h,00fh,03fh,0ffh,078h,000h,000h	; 3be8  !..?.x..
	defb 0c0h,0c0h,080h,080h,000h,000h,000h,000h	; 3bf0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 3bf8  ........
	defb 000h,000h,000h,000h,000h,003h,007h,00fh	; 3c00  ........
	defb 0f0h,0e0h,0f3h,0f7h,0e0h,0e1h,0feh,0fch	; 3c08  ........
	defb 000h,000h,000h,000h,0f0h,0fch,0feh,0feh	; 3c10  ........
	defb 0ffh,0ffh,0ffh,0c0h,00fh,003h,003h,0f8h	; 3c18  ........
	defb 080h,080h,0f0h,0f8h,0f8h,08fh,0feh,0feh	; 3c20  ........
	defb 0c0h,002h,0fch,021h,0feh,020h,071h,08ah	; 3c28  ...!. q.
	defb 073h,0deh,0cch,000h,000h,000h,000h,000h	; 3c30  s.......
	defb 003h,003h,007h,007h,00fh,03fh,01fh,00fh	; 3c38  .....?..
	defb 0ffh,0f9h,0f0h,0e0h,0c0h,0c0h,0c0h,0c0h	; 3c40  ........
	defb 000h,000h,000h,000h,000h,080h,0e0h,078h	; 3c48  .......x
	defb 0fch,0feh,07fh,07fh,03fh,03fh,03fh,07fh	; 3c50  ....???.
	defb 000h,000h,000h,000h,000h,080h,080h,080h	; 3c58  ........
	defb 000h,03ch,01eh,03fh,03fh,01ch,000h,000h	; 3c60  .<.??...
	defb 0ffh,0ffh,07fh,00eh,000h,000h,000h,000h	; 3c68  ........
	defb 080h,080h,000h,000h,000h,000h,0c0h,0e0h	; 3c70  ........
	defb 0e0h,0e0h,0e0h,060h,020h,000h,000h,000h	; 3c78  ...` ...
	defb 0ffh,0ffh,0ffh,0fch,0f8h,0f0h,0f0h,0e0h	; 3c80  ........
	defb 00ch,008h,01fh,01eh,001h,003h,00fh,00fh	; 3c88  ........
	defb 000h,000h,0f0h,0fch,0feh,0feh,0ffh,0ffh	; 3c90  ........
	defb 0ffh,03fh,00fh,003h,003h,007h,03fh,0fdh	; 3c98  .?....?.
	defb 0feh,0fch,0fch,0fch,0fch,0fch,0fch,0fch	; 3ca0  ........
	defb 003h,00fh,00fh,00fh,007h,000h,000h,000h	; 3ca8  ........
	defb 0fch,021h,0feh,020h,071h,08ah,08ch,021h	; 3cb0  .!. q..!
	defb 0b3h,0e1h,0f0h,0e0h,0e0h,0f1h,07fh,03fh	; 3cb8  .......?
	defb 03fh,01fh,01fh,00fh,007h,00fh,01fh,03fh	; 3cc0  ?......?
	defb 0ffh,0ffh,0ffh,07fh,0bfh,00fh,003h,001h	; 3cc8  ........
	defb 07fh,07fh,03fh,03fh,07fh,07fh,0feh,0feh	; 3cd0  ..??....
	defb 003h,003h,003h,003h,003h,003h,003h,003h	; 3cd8  ........
	defb 0fch,0fch,0fch,0e0h,0e0h,0e0h,0e0h,000h	; 3ce0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,07fh	; 3ce8  ........
	defb 080h,080h,080h,080h,000h,000h,000h,000h	; 3cf0  ........
	defb 00fh,00fh,001h,001h,001h,001h,001h,001h	; 3cf8  ........
	defb 001h,001h,001h,003h,00fh,01fh,03fh,03fh	; 3d00  ......??
	defb 0c0h,0c0h,080h,0e0h,0f0h,0f8h,0f8h,0fch	; 3d08  ........
	defb 003h,083h,003h,003h,08fh,0ffh,0ffh,0ffh	; 3d10  ........
	defb 080h,000h,000h,000h,000h,000h,000h,000h	; 3d18  ........
	defb 0fch,0feh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3d20  ........
	defb 000h,000h,001h,000h,00fh,01fh,03fh,03fh	; 3d28  ......??
	defb 080h,0c0h,0e0h,0f0h,0ffh,0ffh,0ffh,0ffh	; 3d30  ........
	defb 003h,083h,003h,003h,08fh,0ffh,080h,03fh	; 3d38  .......?
	defb 0e0h,0f8h,0f8h,0f8h,0f8h,0f1h,0e3h,0c7h	; 3d40  ........
	defb 03ch,07eh,0ffh,0cbh,081h,024h,07eh,03ch	; 3d48  <~...$~<
	defb 003h,003h,007h,007h,007h,007h,006h,006h	; 3d50  ........
	defb 000h,000h,000h,000h,000h,000h,000h,001h	; 3d58  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 3d60  ........
	defb 000h,000h,018h,018h,018h,099h,018h,018h	; 3d68  ........
	defb 0c0h,0c0h,0e0h,0e0h,0e0h,0e0h,060h,060h	; 3d70  ......``
	defb 000h,000h,000h,000h,000h,000h,000h,080h	; 3d78  ........
	defb 000h,000h,000h,000h,000h,000h,001h,003h	; 3d80  ........
	defb 007h,007h,006h,000h,000h,000h,000h,001h	; 3d88  ........
	defb 0c3h,081h,028h,081h,024h,081h,03ch,000h	; 3d90  ..(.$.<.
	defb 000h,000h,000h,000h,000h,018h,018h,018h	; 3d98  ........
	defb 000h,000h,000h,000h,000h,000h,080h,0c0h	; 3da0  ........
	defb 0e0h,0e0h,060h,000h,000h,000h,000h,080h	; 3da8  ..`.....
	defb 000h,000h,00ch,00ch,00ch,00ch,00eh,00fh	; 3db0  ........
	defb 00fh,00fh,007h,007h,003h,003h,001h,000h	; 3db8  ........
	defb 000h,000h,030h,030h,030h,030h,070h,0f0h	; 3dc0  ..0000p.
	defb 0f0h,0f0h,0e0h,0e0h,0c0h,0c0h,080h,000h	; 3dc8  ........
	defb 000h,000h,000h,000h,000h,006h,007h,007h	; 3dd0  ........
	defb 003h,001h,000h,000h,000h,000h,000h,000h	; 3dd8  ........
	defb 000h,000h,000h,000h,000h,060h,0e0h,0e0h	; 3de0  .....`..
	defb 0c0h,080h,000h,000h,000h,000h,000h,000h	; 3de8  ........
	defb 00fh,00fh,001h,003h,007h,00fh,01fh,03fh	; 3df0  .......?
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 3df8  ........
	defb 001h,083h,045h,0abh,055h,0bbh,07dh,0ffh	; 3e00  ..E.U.}.
	defb 000h,03ch,066h,066h,066h,07eh,066h,000h	; 3e08  .<fff~f.
	defb 000h,07ch,066h,07ch,066h,066h,07ch,000h	; 3e10  .|f|ff|.
	defb 000h,03eh,060h,060h,060h,060h,03eh,000h	; 3e18  .>````>.
	defb 000h,078h,06ch,066h,066h,06ch,078h,000h	; 3e20  .xlfflx.
	defb 000h,07eh,060h,07eh,060h,060h,07eh,000h	; 3e28  .~`~``~.
	defb 000h,07eh,060h,060h,07ch,060h,060h,000h	; 3e30  .~``|``.
	defb 000h,03ch,060h,06eh,066h,066h,03eh,000h	; 3e38  .<`nff>.
	defb 000h,066h,066h,07eh,066h,066h,066h,000h	; 3e40  .ff~fff.
	defb 000h,018h,018h,018h,018h,018h,018h,000h	; 3e48  ........
	defb 000h,018h,018h,018h,018h,038h,070h,000h	; 3e50  .....8p.
	defb 000h,066h,066h,07ch,06ch,066h,066h,000h	; 3e58  .ff|lff.
	defb 000h,060h,060h,060h,060h,060h,07eh,000h	; 3e60  .`````~.
	defb 000h,046h,06eh,07eh,056h,046h,046h,000h	; 3e68  .Fn~VFF.
	defb 000h,066h,076h,07eh,06eh,066h,066h,000h	; 3e70  .fv~nff.
	defb 000h,03ch,066h,066h,066h,066h,03ch,000h	; 3e78  .<ffff<.
	defb 000h,07ch,066h,066h,07ch,060h,060h,000h	; 3e80  .|ff|``.
	defb 000h,03ch,066h,066h,07eh,066h,03fh,000h	; 3e88  .<ff~f?.
	defb 000h,07ch,066h,066h,07ch,066h,066h,000h	; 3e90  .|ff|ff.
	defb 000h,03eh,060h,03ch,00eh,00eh,07ch,000h	; 3e98  .>`<..|.
	defb 000h,07eh,018h,018h,018h,018h,018h,000h	; 3ea0  .~......
	defb 000h,066h,066h,066h,066h,066h,03ch,000h	; 3ea8  .fffff<.
	defb 000h,066h,066h,066h,066h,03ch,018h,000h	; 3eb0  .ffff<..
	defb 000h,056h,056h,056h,056h,07eh,02ch,000h	; 3eb8  .VVVV~,.
	defb 000h,0c6h,06ch,038h,038h,06ch,0c6h,000h	; 3ec0  ..l88l..
	defb 000h,066h,066h,03ch,018h,018h,018h,000h	; 3ec8  .ff<....
	defb 000h,07eh,00ch,018h,030h,060h,07eh,000h	; 3ed0  .~..0`~.
	defb 000h,018h,018h,008h,018h,000h,000h,000h	; 3ed8  ........
	defb 000h,018h,018h,018h,018h,000h,018h,000h	; 3ee0  ........
	defb 000h,000h,000h,07eh,000h,000h,000h,000h	; 3ee8  ...~....
	defb 000h,000h,000h,000h,000h,060h,060h,000h	; 3ef0  .....``.
	defb 01ch,022h,05dh,051h,05dh,022h,01ch,000h	; 3ef8  ."]Q]"..
	defb 000h,001h,002h,005h,000h,03eh,009h,049h	; 3f00  .....>.I
	defb 089h,049h,029h,008h,000h,005h,002h,001h	; 3f08  .I).....
	defb 080h,03eh,0c1h,000h,000h,0cah,02ah,02ah	; 3f10  .>....**
	defb 02ah,02fh,025h,0c5h,000h,000h,0c1h,03eh	; 3f18  */%....>
	defb 080h,040h,0a0h,050h,000h,098h,0a4h,0a5h	; 3f20  .@.P....
	defb 0a4h,0bdh,024h,024h,000h,050h,0a0h,040h	; 3f28  ..$$.P.@
	defb 000h,000h,000h,000h,008h,014h,022h,041h	; 3f30  ......"A
	defb 080h,041h,022h,014h,008h,000h,000h,000h	; 3f38  .A".....
	defb 080h,000h,000h,000h,000h,000h,000h,000h	; 3f40  ........
	defb 000h,03ch,066h,066h,066h,066h,03ch,000h	; 3f48  .<ffff<.
	defb 000h,038h,018h,018h,018h,018h,018h,000h	; 3f50  .8......
	defb 000h,07ch,006h,03ch,060h,060h,07eh,000h	; 3f58  .|.<``~.
	defb 000h,07ch,006h,03ch,006h,006h,07ch,000h	; 3f60  .|.<..|.
	defb 000h,006h,066h,066h,07eh,006h,006h,000h	; 3f68  ..ff~...
	defb 000h,07ch,060h,07ch,006h,006h,07ch,000h	; 3f70  .|`|..|.
	defb 000h,03ch,060h,07ch,066h,066h,03ch,000h	; 3f78  .<`|ff<.
	defb 000h,007h,01fh,03fh,03fh,07fh,07fh,07fh	; 3f80  ...??...
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh	; 3f88  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3f90  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3f98  ........
	defb 000h,0e0h,0f8h,0fch,0fch,0feh,0feh,0feh	; 3fa0  ........
	defb 0feh,0feh,0feh,0fch,0fch,0f8h,0e0h,000h	; 3fa8  ........
	defb 000h,007h,01fh,03fh,03fh,07fh,07fh,07fh	; 3fb0  ...??...
	defb 07fh,07fh,07fh,03fh,03fh,01fh,007h,000h	; 3fb8  ...??...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h	; 3fc0  ........
	defb 0f0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3fc8  ........
	defb 000h,0e0h,0f8h,0fch,0feh,0feh,0feh,000h	; 3fd0  ........
	defb 000h,0feh,0feh,0fch,0fch,0f8h,0e0h,000h	; 3fd8  ........
	defb 000h,07eh,006h,00ch,018h,018h,018h,000h	; 3fe0  .~......
	defb 000h,03ch,066h,03ch,066h,066h,03ch,000h	; 3fe8  .<f<ff<.
	defb 000h,03ch,066h,066h,03eh,006h,03ch,000h	; 3ff0  .<ff>.<.
	defb 0aah,036h	; 3ff8

; ----------------------------------------------------------------------
; DATOS firma_1: "GOBLIN", al final de la pagina 0
;   0x3ffa..0x4000  (6 bytes)
DATA_firma_1:
	defb 047h,04fh,042h,04ch,049h,04eh	; 3ffa

; ----------------------------------------------------------------------
; DATOS cabecera: "AB", INIT = 0x4010 y ceros
;   0x4000..0x4010  (16 bytes)
DATA_cabecera:
	defb 041h,042h	; 4000
	defw 04010h	; 4002  -> arranque
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4004  ............

; ======================================================================
; CODIGO 0x4010..0x41a1  (401 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  ARRANQUE  =====
; ----------------------------------------------------------------------
arranque:		; La BIOS salta aqui: busca las ranuras del cartucho y de la RAM y prepara la partida
	di			;4010   ; mientras se toca la memoria, sin interrupciones
	ld sp,0f380h		;4011   ; la pila, debajo de las variables de la BIOS
	xor a			;4014
	ld (0fffeh),a		;4015   ; sin trampa de invulnerable
	ld (0fffdh),a		;4018   ; sin trampa de no morir
	ld (0daf2h),a		;401b   ; el TOP a cero
	ld (0daf3h),a		;401e   ; apunta el TOP, cifras de en medio
	ld (0daf4h),a		;4021   ; apunta el TOP, cifras bajas
	di			;4024
	call 00138h		;4025   ; BIOS RSLREG - Reads the primary slot register | las ranuras de cada pagina
	rrca			;4028   ; la pagina 1 esta en los bits 2 y 3
	rrca			;4029
	and 003h		;402a   ; solo dos bits
	ld c,a			;402c
	ld b,000h		;402d
	ld hl,0fcc1h		;402f   ; la tabla de ranuras ampliadas de la BIOS
	add hl,bc			;4032
	ld c,a			;4033
	ld a,(hl)			;4034
	and 080h		;4035   ; el bit 7 dice si esta ampliada
	or c			;4037
	ld c,a			;4038
	inc hl			;4039
	inc hl			;403a   ; salta las cuatro entradas
	inc hl			;403b
	inc hl			;403c
	ld a,(hl)			;403d
	and 00ch		;403e   ; la subranura de cada pagina
	or c			;4040
	ld (0dae5h),a		;4041   ; los bits de la pagina 1
	ld h,080h		;4044
	call 00024h		;4046   ; BIOS ENASLT - Switches to specified slot and page definitively | pone el cartucho en la pagina 2
	di			;4049
	call 00138h		;404a   ; BIOS RSLREG - Reads the primary slot register | la pagina 2
	rlca			;404d
	rlca			;404e
	and 003h		;404f
	ld c,a			;4051
	ld b,000h		;4052
	ld hl,0fcc1h		;4054   ; (que ranuras estan ampliadas)
	add hl,bc			;4057
	ld c,a			;4058
	ld a,(hl)			;4059
	and 080h		;405a
	or c			;405c
	ld c,a			;405d
	inc hl			;405e
	inc hl			;405f
	inc hl			;4060
	inc hl			;4061
	ld a,(hl)			;4062
	rrca			;4063
	rrca			;4064
	rrca			;4065
	rrca			;4066
	and 00ch		;4067
	or c			;4069
	ld (0dae6h),a		;406a   ; apunta ranura de la RAM
	di			;406d
	ld a,(0dae6h)		;406e   ; ranura de la RAM
	ld e,a			;4071
	exx			;4072
	in a,(0a8h)		;4073   ; que ranura hay en cada pagina
	and 03fh		;4075
	ld b,a			;4077
	ld a,(0dae5h)		;4078   ; ranura del cartucho
	ld c,a			;407b
	and 003h		;407c
	rrca			;407e
	rrca			;407f
	or b			;4080
	out (0a8h),a		;4081   ; cambia de ranura las paginas
	ld h,a			;4083
	ld a,(0ffffh)		;4084   ; registro de subranuras
	cpl			;4087
	and 03fh		;4088
	ld b,a			;408a
	ld a,c			;408b
	and 00ch		;408c
	rrca			;408e
	rrca			;408f
	rrca			;4090
	rrca			;4091
	or b			;4092
	ld (0ffffh),a		;4093   ; apunta registro de subranuras
	ld l,a			;4096
	ld a,(ix+000h)		;4097   ; hace tiempo
	exx			;409a
	in a,(0a8h)		;409b   ; que ranura hay en cada pagina
	and 03fh		;409d
	ld b,a			;409f
	ld a,e			;40a0
	ld c,a			;40a1
	and 003h		;40a2
	rrca			;40a4
	rrca			;40a5
	or b			;40a6
	out (0a8h),a		;40a7   ; cambia de ranura las paginas
	ld h,a			;40a9
	ld a,(0ffffh)		;40aa   ; registro de subranuras
	cpl			;40ad
	and 03fh		;40ae
	ld b,a			;40b0
	ld a,c			;40b1
	and 00ch		;40b2
	rrca			;40b4
	rrca			;40b5
	rrca			;40b6
	rrca			;40b7
	or b			;40b8
	ld (0ffffh),a		;40b9   ; apunta registro de subranuras
	ld l,a			;40bc
	ld a,(ix+000h)		;40bd   ; hace tiempo
	ld a,h			;40c0
	ld (0dae7h),a		;40c1   ; apunta ranuras con el cartucho entero, puerto
	ld a,l			;40c4
	ld (0dae8h),a		;40c5   ; apunta ranuras con el cartucho, subranura
	exx			;40c8
	ld a,h			;40c9
	ld (0dae9h),a		;40ca   ; apunta ranuras del juego, puerto
	ld a,l			;40cd
	ld (0daeah),a		;40ce   ; apunta ranuras del juego, subranura

; ----------------------------------------------------------------------
; =====  LA PARTIDA, DE PRINCIPIO A FIN  =====
; ----------------------------------------------------------------------
nueva_partida:		; Pantalla, valores, presentacion y primera habitacion
	call quita_gancho		;40d1   ; quita la interrupcion del juego
	call prepara_pantalla		;40d4   ; SCREEN 2, sprites de 16 x 16, borde negro y sin teclas de funcion
	call valores_de_partida		;40d7   ; variables a cero
	call pinta_marcador		;40da   ; escribe la columna de la derecha en la copia de la pantalla
	ld hl,00000h		;40dd   ; 0 puntos
	call suma_puntos		;40e0   ; suma HL puntos
	ld a,0ffh		;40e3   ; prepara el motor
	call musica		;40e5   ; pide una melodia
	call quita_enemigos		;40e8   ; vacia la lista de sprites y las banderas de los grupos
	call presentacion		;40eb   ; el titulo y el que se lleva a Jimmy
	call 00041h		;40ee   ; BIOS DISSCR - Inhibits the screen display | apaga la pantalla
	call cae_agujero		;40f1   ; el chico gira y cae

; ----------------------------------------------------------------------
; =====  EL BUCLE PRINCIPAL  =====
; ----------------------------------------------------------------------
bucle:		; Una vuelta: mover al chico, lo que pisa, el arma, los enemigos, los golpes, los secretos y el reloj
	call mueve_chico		;40f4   ; lee el mando
	call mira_suelo		;40f7   ; las cuatro esquinas sobre un agujero
	call mueve_arma		;40fa   ; el arma en el aire
	call pone_enemigos		;40fd   ; saca de la tabla los grupos de esta habitacion y deja sus sprites y sus dibujos
	call mueve_enemigos		;4100   ; cada grupo que este en la habitacion se mueve con su rutina
	call golpes		;4103   ; parpadeo del chico y los golpes de cada grupo
	call mira_secretos		;4106   ; si algo toca el punto escondido de la habitacion
	call anochece		;4109   ; A las 22 h
	call amanece		;410c   ; A las 4, o con la lampara
	ld a,(0fffdh)		;410f   ; si no es 0, no se muere: solo lo pone a 0 el arranque
	or a			;4112
	jr nz,L_411F		;4113   ; si no es 0
	call sin_fuerza		;4115   ; sin fuerza
	ld a,(0c032h)		;4118   ; se ha quedado sin fuerza
	or a			;411b
	jp nz,a_game_over		;411c   ; si no es 0
L_411F:
	ld a,(0c033h)		;411f   ; fin de la escena, o ha tocado a Jimmy
	or a			;4122
	jp nz,a_final		;4123   ; si no es 0
	ld hl,0c005h		;4126   ; (contador de vueltas)
	inc (hl)			;4129
	jp bucle		;412a   ; una vuelta
a_game_over:		; Sin fuerza y sin continuar: GAME OVER, y vuelta a empezar
	call game_over		;412d   ; GAME OVER
	jp nueva_partida		;4130   ; pantalla
a_final:		; Ha tocado a Jimmy: el final, y vuelta a empezar
	call final		;4133   ; los rotulos del final sobre el titulo
	jp nueva_partida		;4136   ; pantalla
prepara_pantalla:		; SCREEN 2, sprites de 16 x 16, borde negro y sin teclas de funcion
	call quita_gancho		;4139   ; quita la interrupcion del juego
	ld hl,01800h		;413c
	ld (0f3c7h),hl		;413f   ; apunta tabla de nombres de SCREEN 2
	ld hl,02000h		;4142
	ld (0f3c9h),hl		;4145   ; apunta tabla de colores
	ld hl,00000h		;4148
	ld (0f3cbh),hl		;414b   ; apunta tabla de dibujos
	ld hl,01b00h		;414e
	ld (0f3cdh),hl		;4151   ; apunta tabla de sprites
	ld hl,03800h		;4154
	ld (0f3cfh),hl		;4157   ; apunta dibujos de los sprites
	call 00072h		;415a   ; BIOS INIGRP - Switches to SCREEN 2 (high resolution screen with 256*192 pixels) | SCREEN 2
	xor a			;415d
	ld (0f3e9h),a		;415e   ; apunta color de la tinta
	ld (0f3eah),a		;4161   ; apunta color del fondo
	ld (0f3ebh),a		;4164   ; apunta color del borde
	ld (0f3dbh),a		;4167   ; apunta sin clic en las teclas
	ld a,002h		;416a
	call 00062h		;416c   ; BIOS CHGCLR - Changes the screen colors | color del borde
	call 000c3h		;416f   ; BIOS CLS - Clears the screen | borra la pantalla
	ld c,001h		;4172
	ld b,0e2h		;4174
	call 00047h		;4176   ; BIOS WRTVDP - Writes data in the VDP-register | registro del VDP
	call esconde_enemigos		;4179   ; corta la lista de sprites
	call pon_gancho		;417c   ; engancha la interrupcion del juego
	ret			;417f
pinta_marcador:		; Escribe la columna de la derecha en la copia de la pantalla
	di			;4180
	ld de,0d7deh		;4181   ; (la columna del marcador)
	ld hl,041a1h		;4184
	ld b,018h		;4187
L_4189:
	push bc			;4189
	ld bc,00007h		;418a   ; 7 bytes
	push hl			;418d
	push de			;418e
	ldir		;418f
	pop hl			;4191
	ld de,00020h		;4192
	add hl,de			;4195
	ex de,hl			;4196
	pop hl			;4197
	ld bc,00007h		;4198   ; (puerto de la VRAM segun la BIOS)
	add hl,bc			;419b
	pop bc			;419c
	djnz L_4189		;419d   ; 24 veces
	ei			;419f
	ret			;41a0

; ----------------------------------------------------------------------
; DATOS marcador: las letras de la columna de la derecha: 24 filas de 7 (TOP,
;   SCORE, STAGE, POWER, ITEM, TIME)
;   0x41a1..0x4249  (168 bytes)
DATA_marcador:
	defb 040h,040h,040h,040h,040h,040h,040h	; 41a1
	defb 040h,040h,054h,04fh,050h,040h,040h	; 41a8
	defb 040h,030h,030h,030h,030h,030h,040h	; 41af
	defb 040h,053h,043h,04fh,052h,045h,040h	; 41b6
	defb 040h,030h,030h,030h,030h,030h,040h	; 41bd
	defb 040h,040h,040h,040h,040h,040h,040h	; 41c4
	defb 03bh,053h,054h,041h,047h,045h,03bh	; 41cb
	defb 03bh,05dh,05dh,05dh,05dh,03bh,03bh	; 41d2
	defb 03bh,05dh,05dh,05dh,05dh,03bh,03bh	; 41d9
	defb 040h,040h,040h,040h,040h,040h,040h	; 41e0
	defb 040h,050h,04fh,057h,045h,052h,040h	; 41e7
	defb 040h,040h,030h,035h,030h,040h,040h	; 41ee
	defb 040h,040h,040h,040h,040h,040h,040h	; 41f5
	defb 040h,040h,040h,040h,040h,040h,040h	; 41fc
	defb 040h,049h,054h,045h,04dh,040h,040h	; 4203
	defb 040h,03fh,03fh,03fh,03fh,03fh,040h	; 420a
	defb 040h,03fh,03fh,03fh,03fh,03fh,040h	; 4211
	defb 040h,03fh,03fh,03fh,03fh,03fh,040h	; 4218
	defb 040h,03fh,03fh,03fh,03fh,03fh,040h	; 421f
	defb 040h,03fh,03fh,03fh,03fh,03fh,040h	; 4226
	defb 040h,040h,040h,040h,040h,040h,040h	; 422d
	defb 040h,054h,049h,04dh,045h,040h,040h	; 4234
	defb 040h,030h,030h,05eh,030h,030h,040h	; 423b
	defb 040h,040h,040h,040h,040h,040h,040h	; 4242

; ======================================================================
; CODIGO 0x4249..0x447d  (564 bytes)
; ======================================================================


rehace_habitacion:		; Monta la habitacion de nuevo y la ensena
	call monta_rejilla		;4249   ; la habitacion y sus vecinas
	call ensena_ventana		;424c   ; la ventana de 24 x 24
	ret			;424f
ensena_ventana:		; Copia 24 x 24 letras de la rejilla a la copia de la pantalla y la sube
	ld b,018h		;4250   ; 24 filas
	ld hl,(0daf5h)		;4252   ; donde empieza la ventana en la rejilla
	ld de,0d7c6h		;4255   ; a partir de la segunda columna de la pantalla
L_4258:
	push bc			;4258
	ld bc,00018h		;4259   ; 24 letras
	push hl			;425c
	push de			;425d
	ldir		;425e   ; una fila
	pop hl			;4260
	ld bc,00020h		;4261   ; la fila siguiente de la pantalla
	add hl,bc			;4264
	ex de,hl			;4265
	pop hl			;4266
	ld bc,0004ch		;4267   ; 76 letras por fila de la rejilla
	add hl,bc			;426a
	pop bc			;426b
	djnz L_4258		;426c   ; 24 veces
	call sube_pantalla		;426e   ; a la VRAM
	ret			;4271
monta_rejilla:		; Monta en la RAM la habitacion y las cuatro de al lado
	ld de,00006h		;4272
	ld bc,00018h		;4275
	call monta_habitacion		;4278   ; una habitacion
	ld de,00126h		;427b   ; la de arriba
	ld bc,00720h		;427e
	call monta_habitacion		;4281   ; una habitacion
	ld de,00132h		;4284   ; la de la izquierda
	ld bc,00750h		;4287
	call monta_habitacion		;428a   ; una habitacion
	ld de,00252h		;428d   ; la de la derecha
	ld bc,00e58h		;4290
	call monta_habitacion		;4293   ; una habitacion
	ld de,0012ch		;4296
	ld bc,00738h		;4299
	call monta_habitacion		;429c   ; una habitacion
	xor a			;429f
	ld (0c001h),a		;42a0   ; apunta filas corridas del jardin
	ret			;42a3
monta_habitacion:		; Una habitacion: 7 x 7 bloques de 4 x 4 letras y encima los objetos que no se han cogido
	ld hl,(0daf7h)		;42a4   ; la habitacion
	add hl,de			;42a7
	ld (0c0d3h),hl		;42a8   ; desde donde se lee
	ld (0c0d7h),hl		;42ab   ; y donde empezo
	ld hl,0c0e9h		;42ae   ; (la rejilla de 76 x 76 letras)
	add hl,bc			;42b1
	ld (0c0d5h),hl		;42b2   ; donde se pinta
	ld (0c0d9h),hl		;42b5   ; y donde empezo
	ld b,007h		;42b8   ; siete filas de bloques
L_42BA:
	push bc			;42ba
	ld b,007h		;42bb   ; siete bloques por fila
L_42BD:
	push bc			;42bd
	ld hl,(0c0d3h)		;42be   ; el bloque siguiente del mapa
	ld a,(hl)			;42c1
	ld hl,09000h		;42c2
	ld d,000h		;42c5
	ld e,a			;42c7
	sla e		;42c8   ; por 16: cada bloque son 16 letras
	rl d		;42ca
	sla e		;42cc
	rl d		;42ce
	sla e		;42d0
	rl d		;42d2
	sla e		;42d4
	rl d		;42d6
	add hl,de			;42d8
	ld de,(0c0d5h)		;42d9   ; casilla de trabajo
	ld b,004h		;42dd
L_42DF:
	push bc			;42df   ; cuatro filas
	push hl			;42e0
	push de			;42e1
	ld bc,00004h		;42e2   ; cuatro letras
	ldir		;42e5
	pop hl			;42e7
	ld bc,0004ch		;42e8   ; 76 menos las cuatro: la fila de abajo
	add hl,bc			;42eb
	ex de,hl			;42ec
	pop hl			;42ed
	ld bc,00004h		;42ee
	add hl,bc			;42f1
	pop bc			;42f2
	djnz L_42DF		;42f3   ; 4 veces
	ld hl,(0c0d5h)		;42f5   ; casilla de trabajo
	ld bc,00004h		;42f8   ; cuatro columnas a la derecha
	add hl,bc			;42fb
	ld (0c0d5h),hl		;42fc   ; apunta casilla de trabajo
	ld hl,(0c0d3h)		;42ff   ; casilla de trabajo
	inc hl			;4302
	ld (0c0d3h),hl		;4303   ; apunta casilla de trabajo
	pop bc			;4306
	djnz L_42BD		;4307   ; 7 veces
	ld hl,(0c0d5h)		;4309   ; casilla de trabajo
	ld de,00114h		;430c   ; tres filas de letras mas abajo: cuatro bloques
	add hl,de			;430f
	ld (0c0d5h),hl		;4310   ; apunta casilla de trabajo
	ld hl,(0c0d3h)		;4313   ; casilla de trabajo
	ld bc,0002ah		;4316   ; 49 bloques por fila, menos siete
	add hl,bc			;4319
	ld (0c0d3h),hl		;431a   ; apunta casilla de trabajo
	pop bc			;431d
	djnz L_42BA		;431e   ; 7 veces
	push ix		;4320
	ld ix,0dbdfh		;4322   ; (la tabla de objetos, menos una ficha)
L_4326:
	ld bc,00005h		;4326   ; ficha siguiente
	add ix,bc		;4329
	ld a,(ix+002h)		;432b   ; que objeto
	cp 0ffh		;432e   ; 0xFF cierra la tabla
	jp z,L_437A		;4330
	ld a,(0c0d7h)		;4333   ; casilla de trabajo
	cp (ix+000h)		;4336   ; es de esta habitacion? (byte bajo)
	jp nz,L_4326		;4339
	ld a,(0c0d8h)		;433c   ; casilla de trabajo
	cp (ix+001h)		;433f   ; byte alto
	jp nz,L_4326		;4342
	ld iy,017eeh		;4345   ; las letras de los objetos
	ld d,000h		;4349
	ld e,(ix+002h)		;434b   ; el objeto
	add iy,de		;434e
	ld hl,(0c0d9h)		;4350   ; el principio de esta habitacion en la rejilla
	ld d,(ix+004h)		;4353   ; donde, en la rejilla
	ld e,(ix+003h)		;4356   ; donde, en la rejilla
	add hl,de			;4359
	ld de,0004ah		;435a
	ld b,002h		;435d
L_435F:
	push bc			;435f
	ld b,002h		;4360   ; dos letras
L_4362:
	push hl			;4362
	push iy		;4363
	pop hl			;4365
	call lee_pagina_0		;4366   ; el byte de
	pop hl			;4369
	or a			;436a
	jr z,L_436E		;436b   ; 0: no se toca
	ld (hl),a			;436d
L_436E:
	inc hl			;436e
	inc iy		;436f
	djnz L_4362		;4371   ; 2 veces
	add hl,de			;4373
	pop bc			;4374
	djnz L_435F		;4375   ; 2 veces
	jp L_4326		;4377   ; otra vuelta
L_437A:
	pop ix		;437a
	ret			;437c
pinta_bloque:		; Pinta el bloque A en HL de la rejilla: abre un paso al cambiar de habitacion
	push hl			;437d
	ld h,000h		;437e
	ld l,a			;4380
	ld de,09000h		;4381   ; las letras de los bloques
	sla l		;4384
	rl h		;4386
	sla l		;4388
	rl h		;438a
	sla l		;438c   ; por 16
	rl h		;438e
	sla l		;4390
	rl h		;4392
	add hl,de			;4394
	pop de			;4395
	ld b,004h		;4396
L_4398:
	push bc			;4398
	ld bc,00004h		;4399   ; cuatro filas
	push bc			;439c
	push hl			;439d
	push de			;439e
	ldir		;439f
	pop hl			;43a1
	ld de,0004ch		;43a2
	add hl,de			;43a5
	ex de,hl			;43a6
	pop hl			;43a7
	pop bc			;43a8
	add hl,bc			;43a9
	pop bc			;43aa
	djnz L_4398		;43ab   ; 4 veces
	ret			;43ad
pone_enemigos:		; Saca de la tabla los grupos de esta habitacion y deja sus sprites y sus dibujos
	ld a,(0c0b4h)		;43ae   ; ya estan puestos
	or a			;43b1
	ret nz			;43b2   ; si no es 0
	cpl			;43b3   ; los da por puestos
	ld (0c0b4h),a		;43b4   ; apunta los enemigos de la habitacion ya estan puestos
	ld hl,0db53h		;43b7   ; los 28 sprites de enemigos
	ld de,00005h		;43ba
	ld b,01ch		;43bd
	ld a,003h		;43bf
L_43C1:
	ld (hl),a			;43c1   ; a cada uno su plano
	inc a			;43c2
	add hl,de			;43c3
	djnz L_43C1		;43c4   ; 28 veces
	ld hl,(0daf7h)		;43c6   ; la habitacion
	ld ix,0e062h		;43c9   ; (la tabla de enemigos)
	ld de,00003h		;43cd
L_43D0:
	ld a,(ix+002h)		;43d0   ; que grupo
	cp 0ffh		;43d3
	jp z,L_444D		;43d5   ; se acabo la tabla
	add ix,de		;43d8
	ld a,l			;43da
	cp (ix-003h)		;43db   ; es de esta habitacion? (byte bajo)
	jp nz,L_43D0		;43de
	ld a,h			;43e1
	cp (ix-002h)		;43e2   ; byte alto
	jp nz,L_43D0		;43e5
	push hl			;43e8
	push de			;43e9
	ld e,(ix-001h)		;43ea   ; el numero de grupo
	ld d,000h		;43ed
	ld hl,0c034h		;43ef   ; (banderas de los grupos)
	add hl,de			;43f2
	ld a,001h		;43f3
	ld (hl),a			;43f5   ; su bandera, encendida
	ld de,0c063h		;43f6   ; (sprites de los murcielagos)
	ld a,(ix-001h)		;43f9
	ld l,a			;43fc
	ld h,000h		;43fd
	add hl,hl			;43ff   ; cuatro bytes de puntero por grupo
	push hl			;4400
	add hl,de			;4401
	push hl			;4402
	pop iy		;4403
	pop hl			;4405
	ld de,0447dh		;4406
	add hl,de			;4409
	ld e,(hl)			;440a
	inc hl			;440b
	ld d,(hl)			;440c
	ex de,hl			;440d
	ld de,(0db51h)		;440e   ; final de la lista de sprites
	ld (iy+001h),d		;4412   ; el grupo se acuerda de donde estan los suyos
	ld (iy+000h),e		;4415   ; origen
	ld b,(hl)			;4418   ; cuantos sprites
	inc hl			;4419
L_441A:
	push bc			;441a
	inc de			;441b   ; detras del plano
	ld b,004h		;441c
L_441E:
	ld a,(hl)			;441e
	ld (de),a			;441f
	inc hl			;4420
	inc de			;4421
	djnz L_441E		;4422   ; 4 veces
	pop bc			;4424
	djnz L_441A		;4425
	inc de			;4427
	ld a,(hl)			;4428   ; el 0xD0 que cierra
	ld (de),a			;4429
	dec de			;442a
	ld (0db51h),de		;442b   ; ahora la lista acaba ahi
	inc hl			;442f
	push hl			;4430
	pop iy		;4431
	ld h,(iy+001h)		;4433   ; el origen de los dibujos
	ld l,(iy+000h)		;4436   ; origen
	ld d,(iy+003h)		;4439   ; su sitio en la VRAM
	ld e,(iy+002h)		;443c   ; destino
	ld b,(iy+005h)		;443f   ; cuantos bytes
	ld c,(iy+004h)		;4442   ; bytes
	call sube_del_cartucho		;4445   ; a la VRAM
	pop de			;4448
	pop hl			;4449
	jp L_43D0		;444a   ; otra vuelta
L_444D:
	ld ix,0c034h		;444d   ; las banderas, por parejas
	ld iy,0c063h		;4451   ; (sprites de los murcielagos)
	ld b,00fh		;4455   ; quince parejas
L_4457:
	ld a,(ix+001h)		;4457   ; hay un grupo impar?
	or a			;445a
	jp z,L_446E		;445b
	ld (ix+000h),001h		;445e   ; mueve el par de su clase
	ld a,(iy+002h)		;4462   ; y con los sprites del impar
	ld (iy+000h),a		;4465
	ld a,(iy+003h)		;4468
	ld (iy+001h),a		;446b
L_446E:
	inc ix		;446e
	inc ix		;4470
	inc iy		;4472
	inc iy		;4474
	inc iy		;4476
	inc iy		;4478
	djnz L_4457		;447a   ; 15 veces
	ret			;447c

; ----------------------------------------------------------------------
; DATOS tabla_grupos: donde estan los sprites de cada uno de los 38 grupos
;   0x447d..0x44c9  (76 bytes)
DATA_tabla_grupos:
	defw 0451fh,0454fh	; 447d  -> DATA_sprites_grupos 0x454f
	defw 0457fh,04597h	; 4481
	defw 045afh,045afh	; 4485
	defw 045bfh,045bfh	; 4489
	defw 045cfh,045dfh	; 448d
	defw 045efh,045ffh	; 4491
	defw 0460fh,04627h	; 4495
	defw 0463fh,04667h	; 4499
	defw 0468fh,0468fh	; 449d
	defw 0469fh,0469fh	; 44a1
	defw 046abh,046abh	; 44a5
	defw 046e3h,046e3h	; 44a9
	defw 046f7h,046f7h	; 44ad
	defw 0472fh,0472fh	; 44b1
	defw 04777h,04777h	; 44b5
	defw 0479fh,047b7h	; 44b9
	defw 047c3h,047d7h	; 44bd
	defw 047efh,04807h	; 44c1
	defw 0481bh,0483bh	; 44c5

; ======================================================================
; CODIGO 0x44c9..0x451f  (86 bytes)
; ======================================================================


quita_enemigos:		; Vacia la lista de sprites y las banderas de los grupos
	call quita_gancho		;44c9   ; quita la interrupcion del juego
	xor a			;44cc
	ld (0c0b4h),a		;44cd   ; apunta los enemigos de la habitacion ya estan puestos
	ld hl,0db58h		;44d0   ; la lista de sprites, en blanco
	ld (0db51h),hl		;44d3   ; apunta final de la lista de sprites
	ld de,00004h		;44d6
	ld c,004h		;44d9
	ld a,0d0h		;44db   ; 0xD0: no se pinta nada detras
	ld b,01ch		;44dd
L_44DF:
	ld (hl),c			;44df
	inc c			;44e0
	inc hl			;44e1
	ld (hl),a			;44e2
	add hl,de			;44e3
	djnz L_44DF		;44e4   ; 28 veces
	ld hl,0db53h		;44e6   ; (lista de sprites de los enemigos)
	ld a,003h		;44e9
	ld (hl),a			;44eb
	ld a,0d1h		;44ec   ; Y = 0xD1: fuera de la pantalla
	inc hl			;44ee
	ld (hl),a			;44ef
	ld hl,0c034h		;44f0   ; (banderas de los grupos)
	ld de,0c035h		;44f3   ; (banderas de los grupos impares)
	ld bc,00030h		;44f6   ; 48 bytes
	xor a			;44f9
	ld (hl),a			;44fa
	ldir		;44fb
	ld hl,01b00h		;44fd   ; VRAM: el sprite 0
	ld bc,00080h		;4500   ; 128 bytes
	ld a,0d0h		;4503
	call 00056h		;4505   ; BIOS FILVRM - Fills VRAM with value | rellena la VRAM
	call 0013eh		;4508   ; BIOS RDVDP - Reads VDP status register | el estado del VDP
	xor a			;450b
	ld hl,00000h		;450c
	ld (0c0bah),hl		;450f   ; apunta vueltas que les quedan a los enemigos parados
	ld (0c030h),hl		;4512   ; apunta el boton sigue apretado
	ld (0c02bh),a		;4515   ; apunta hay un arma en el aire
	ld (0c025h),a		;4518   ; apunta como va el arma: 0 vuela, 1 choca, 5 ha dado
	call pon_gancho		;451b   ; engancha la interrupcion del juego
	ret			;451e

; ----------------------------------------------------------------------
; DATOS sprites_grupos: cada grupo: cuantos sprites; Y, X, dibujo y color de
;   cada uno; 0xD0; y de donde, a que VRAM y cuantos bytes de dibujos se suben
;   0x451f..0x485b  (828 bytes)
DATA_sprites_grupos:
	defb 00ah,010h,018h,030h,004h,020h,0a9h,034h,004h,030h,03ah,030h,004h,040h,08bh,034h	; 451f  ...0. .4.0:0.@.4
	defb 004h,050h,05ch,030h,004h,060h,06dh,034h,004h,070h,03eh,030h,004h,080h,08fh,034h	; 452f  .P\0.`m4.p>0...4
	defb 004h,090h,020h,030h,004h,0a0h,0adh,034h,004h,0d0h,040h,0e9h,080h,039h,040h,000h	; 453f  .. 0...4..@..9@.
	defb 00ah,010h,018h,030h,004h,020h,09bh,034h,004h,030h,039h,030h,004h,040h,079h,034h	; 454f  ...0. .4.090.@y4
	defb 004h,050h,05ah,030h,004h,060h,059h,034h,004h,070h,07bh,030h,004h,080h,037h,034h	; 455f  .PZ0.`Y4.p{0..74
	defb 004h,090h,09ch,030h,004h,0a0h,016h,034h,004h,0d0h,040h,0e9h,080h,039h,040h,000h	; 456f  ...0...4..@..9@.
	defb 004h,030h,038h,018h,001h,030h,088h,020h,001h,080h,088h,028h,001h,080h,038h,010h	; 457f  .08..0. ...(..8.
	defb 001h,0d0h,040h,0e8h,080h,038h,000h,001h,004h,028h,028h,018h,001h,028h,098h,020h	; 458f  ..@..8...((..(. 
	defb 001h,090h,098h,028h,001h,090h,028h,010h,001h,0d0h,040h,0e8h,080h,038h,000h,001h	; 459f  ...(..(...@..8..
	defb 002h,058h,060h,068h,000h,058h,060h,06ch,000h,0d0h,000h,0edh,040h,03bh,080h,000h	; 45af  .X`h.X`l....@;..
	defb 002h,0d1h,060h,038h,001h,0d1h,060h,03ch,008h,0d0h,080h,0ebh,0c0h,039h,080h,000h	; 45bf  ..`8..`<.....9..
	defb 002h,020h,010h,068h,00dh,020h,010h,06ch,001h,0d0h,080h,0ech,040h,03bh,080h,000h	; 45cf  . .h. .l....@;..
	defb 002h,090h,0b0h,068h,00dh,090h,0b0h,06ch,001h,0d0h,080h,0ech,040h,03bh,080h,000h	; 45df  ...h...l....@;..
	defb 002h,008h,020h,068h,003h,008h,020h,06ch,001h,0d0h,000h,0ech,040h,03bh,080h,000h	; 45ef  .. h.. l....@;..
	defb 002h,0a0h,098h,068h,003h,0a0h,098h,06ch,001h,0d0h,000h,0ech,040h,03bh,080h,000h	; 45ff  ...h...l....@;..
	defb 004h,000h,058h,038h,004h,000h,068h,03ch,004h,000h,058h,040h,00fh,000h,068h,044h	; 460f  ..X8..h<..X@..hD
	defb 00fh,0d0h,080h,0e9h,0c0h,039h,000h,001h,004h,000h,088h,038h,008h,000h,098h,03ch	; 461f  .....9.....8...<
	defb 008h,000h,088h,040h,00fh,000h,098h,044h,00fh,0d0h,080h,0e9h,0c0h,039h,000h,001h	; 462f  ...@...D.....9..
	defb 008h,020h,098h,010h,006h,020h,098h,014h,00fh,030h,038h,010h,006h,030h,038h,014h	; 463f  . ... ...08..08.
	defb 00fh,050h,038h,010h,006h,050h,038h,014h,00fh,090h,098h,010h,006h,090h,098h,014h	; 464f  .P8..P8.........
	defb 00fh,0d0h,040h,0eeh,080h,038h,000h,001h,008h,030h,078h,010h,006h,030h,078h,014h	; 465f  ..@..8...0x..0x.
	defb 00fh,060h,098h,010h,006h,060h,098h,014h,00fh,080h,098h,010h,006h,080h,098h,014h	; 466f  .`...`..........
	defb 00fh,090h,028h,010h,006h,090h,028h,014h,00fh,0d0h,040h,0eeh,080h,038h,000h,001h	; 467f  ..(...(...@..8..
	defb 002h,068h,070h,010h,001h,068h,070h,014h,00ah,0d0h,040h,0efh,080h,038h,080h,000h	; 468f  .hp..hp...@..8..
	defb 001h,0d1h,060h,058h,000h,0d0h,0c0h,0efh,0c0h,03ah,080h,000h,00ch,0d1h,000h,088h	; 469f  ..`X.....:......
	defb 001h,0d1h,000h,08ch,00bh,0d1h,000h,090h,002h,0d1h,000h,088h,001h,0d1h,000h,08ch	; 46af  ................
	defb 00bh,0d1h,000h,090h,002h,0d1h,000h,088h,001h,0d1h,000h,08ch,00bh,0d1h,000h,090h	; 46bf  ................
	defb 002h,0d1h,000h,088h,001h,0d1h,000h,08ch,00bh,0d1h,000h,090h,002h,0d0h,080h,0edh	; 46cf  ................
	defb 040h,03ch,0c0h,000h,003h,058h,060h,0b4h,000h,058h,060h,0b8h,000h,058h,060h,0bch	; 46df  @<...X`..X`..X`.
	defb 000h,0d0h,040h,0f0h,000h,03dh,040h,001h,00ch,008h,010h,0a0h,00bh,016h,010h,0a4h	; 46ef  ..@..=@.........
	defb 00ch,010h,010h,0a8h,001h,020h,0a8h,0a0h,00bh,02eh,0a8h,0a4h,00ch,028h,0a8h,0a8h	; 46ff  ..... .......(..
	defb 001h,094h,0a8h,0a0h,00bh,0a2h,0a8h,0a4h,00ch,09ch,0a8h,0a8h,001h,078h,010h,0a0h	; 470f  .............x..
	defb 00bh,086h,010h,0a4h,00ch,080h,010h,0a8h,001h,0d0h,080h,0f1h,000h,03dh,0a0h,000h	; 471f  .............=..
	defb 010h,008h,010h,0a0h,006h,00dh,010h,0a4h,001h,018h,008h,0a8h,006h,018h,018h,0ach	; 472f  ................
	defb 006h,008h,0b0h,0a0h,006h,00dh,0b0h,0a4h,001h,018h,0a8h,0a8h,006h,018h,0b8h,0ach	; 473f  ................
	defb 006h,098h,0b0h,0b8h,006h,09dh,0b0h,0bch,001h,0a8h,0a8h,0c0h,006h,0a8h,0b8h,0c4h	; 474f  ................
	defb 006h,098h,010h,0b8h,006h,09dh,010h,0bch,001h,0a8h,008h,0c0h,006h,0a8h,018h,0c4h	; 475f  ................
	defb 006h,0d0h,0c0h,0f3h,000h,03dh,080h,001h,008h,008h,058h,0a0h,00ch,008h,068h,0a4h	; 476f  .....=....X...h.
	defb 00ch,018h,058h,0a8h,00ch,018h,068h,0ach,00ch,010h,060h,0b0h,00eh,010h,060h,0b4h	; 477f  ..X...h...`...`.
	defb 001h,020h,058h,0b8h,001h,020h,068h,0bch,001h,0d0h,080h,0f5h,000h,03dh,000h,002h	; 478f  . X.. h......=..
	defb 004h,0d1h,000h,030h,004h,0d1h,000h,030h,004h,0d1h,000h,030h,004h,0d1h,000h,030h	; 479f  ...0...0...0...0
	defb 004h,0d0h,040h,0e9h,080h,039h,040h,000h,001h,0d1h,000h,058h,001h,0d0h,080h,0eah	; 47af  ..@..9@....X....
	defb 0c0h,03ah,080h,000h,003h,0d1h,000h,058h,001h,0d1h,000h,058h,001h,0d1h,000h,058h	; 47bf  .:.....X...X...X
	defb 001h,0d0h,000h,0ebh,0c0h,03ah,080h,000h,004h,0d1h,000h,030h,001h,0d1h,000h,030h	; 47cf  .....:.....0...0
	defb 001h,0d1h,000h,030h,001h,0d1h,000h,030h,001h,0d0h,000h,0e8h,080h,039h,020h,000h	; 47df  ...0...0.....9 .
	defb 004h,0d1h,000h,058h,009h,0d1h,000h,058h,009h,0d1h,000h,058h,009h,0d1h,000h,058h	; 47ef  ...X...X...X...X
	defb 009h,0d0h,0e0h,0f9h,0c0h,03ah,020h,000h,003h,058h,060h,0a0h,001h,058h,060h,0a4h	; 47ff  .....: ..X`..X`.
	defb 00bh,058h,060h,0a8h,005h,0d0h,000h,0f8h,000h,03dh,0c0h,000h,006h,028h,058h,0a0h	; 480f  .X`......=...(X.
	defb 003h,028h,060h,0a4h,001h,028h,068h,0a8h,003h,038h,058h,0ach,003h,038h,060h,0b0h	; 481f  .(`..(h..8X..8`.
	defb 001h,038h,068h,0b4h,003h,0d0h,020h,0f9h,000h,03dh,0c0h,000h,006h,028h,058h,0a0h	; 482f  .8h... ..=...(X.
	defb 00eh,028h,068h,0a4h,00eh,038h,058h,0a8h,00eh,038h,068h,0ach,00eh,028h,060h,0b0h	; 483f  .(h..8X..8h..(`.
	defb 001h,038h,060h,0b4h,001h,0d0h,0a0h,0fdh,000h,03dh,0c0h,000h	; 484f  .8`......=..

; ======================================================================
; CODIGO 0x485b..0x48dc  (129 bytes)
; ======================================================================


valores_de_partida:		; Variables a cero, valores iniciales y las tablas que se gastan, a la RAM
	call quita_gancho		;485b   ; quita la interrupcion del juego
	ld hl,0c000h		;485e   ; todas las variables
	ld de,0c001h		;4861   ; (filas corridas del jardin)
	ld bc,000d3h		;4864   ; 211 bytes
	xor a			;4867
	ld (hl),a			;4868
	ldir		;4869
	ld hl,0d7c5h		;486b   ; la copia de la pantalla, en blanco
	ld de,0d7c6h		;486e   ; (la copia de la pantalla, desde la segunda columna)
	ld bc,002ffh		;4871   ; 767 bytes
	ld (hl),040h		;4874   ; 0x40, la letra vacia
	ldir		;4876
	ld hl,048dch		;4878
	ld de,0daf5h		;487b   ; los valores de fabrica
	ld bc,00063h		;487e   ; 99 bytes
	ldir		;4881
	ld hl,0dbe4h		;4883   ; (la tabla de objetos)
	ld de,0dbe5h		;4886   ; la tabla de objetos
	ld bc,00479h		;4889   ; 1145 bytes
	xor a			;488c
	ld (hl),a			;488d
	ldir		;488e
	ld hl,0173fh		;4890   ; de la pagina 0
	ld de,0dbe4h		;4893   ; (la tabla de objetos)
	ld bc,000afh		;4896   ; 175 bytes
L_4899:
	call lee_pagina_0		;4899   ; el byte de
	ld (de),a			;489c
	inc hl			;489d
	inc de			;489e
	dec bc			;489f
	ld a,b			;48a0
	or c			;48a1
	jp nz,L_4899		;48a2
	ld hl,01263h		;48a5
	ld de,0e062h		;48a8   ; (la tabla de enemigos)
	ld bc,002b2h		;48ab
L_48AE:
	call lee_pagina_0		;48ae   ; el byte de
	ld (de),a			;48b1
	inc hl			;48b2
	inc de			;48b3
	dec bc			;48b4
	ld a,b			;48b5
	or c			;48b6
	jp nz,L_48AE		;48b7
	ld ix,0e05dh		;48ba   ; (final de la tabla de objetos)
	ld (ix+000h),000h		;48be
	ld (ix+001h),000h		;48c2
	ld (ix+002h),0ffh		;48c6
	ld (ix+003h),000h		;48ca
	ld (ix+004h),000h		;48ce
	ld hl,05000h		;48d2   ; la fuerza de salida
	ld (0db07h),hl		;48d5   ; apunta la fuerza, centenas
	call pon_gancho		;48d8   ; engancha la interrupcion del juego
	ret			;48db

; ----------------------------------------------------------------------
; DATOS valores_iniciales: lo que se copia a 0xDAF5: ventana, habitacion de
;   salida, los tres sprites del chico, fuerza 050, reloj 08:00, direccion y
;   la tabla de las ocho direcciones
;   0x48dc..0x493f  (99 bytes)
DATA_valores_iniciales:
	defw 0c8bbh,0c27ah	; 48dc
	defb 035h,085h,050h,05ch	; 48e0
	defb 000h,00bh,050h,05ch	; 48e4
	defb 004h,001h,050h,05ch	; 48e8
	defb 008h	; 48ec
	defb 002h,000h	; 48ed
	defb 000h,008h	; 48ef
	defb 000h	; 48f1
	defw 00e01h	; 48f2
	defb 0dbh,000h,004h,008h,00ch,010h,0ffh,000h	; 48f4  ........
	defb 000h,014h,018h,01ch,020h,024h,0ffh,001h	; 48fc  .... $..
	defb 000h,028h,02ch,030h,034h,038h,000h,001h	; 4904  .(,048..
	defb 000h,03ch,040h,044h,048h,04ch,001h,001h	; 490c  .<@DHL..
	defb 000h,050h,054h,058h,05ch,060h,001h,000h	; 4914  .PTX\`..
	defb 000h,064h,068h,06ch,070h,074h,001h,0ffh	; 491c  .dhlpt..
	defb 000h,078h,07ch,080h,084h,088h,000h,0ffh	; 4924  .x|.....
	defb 000h,08ch,090h,094h,098h,09ch,0ffh,0ffh	; 492c  ........
	defb 000h,002h,053h,0dbh,058h,0dbh,003h,0d1h	; 4934  ..S.X...
	defb 000h,00ch,001h	; 493c

; ----------------------------------------------------------------------
; DATOS ret_suelto_1: un `ret` al que no llega nada
;   0x493f..0x4940  (1 bytes)
DATA_ret_suelto_1:
	defb 000h	; 493f

; ======================================================================
; CODIGO 0x4940..0x5094  (1876 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  CAMBIAR DE HABITACION  =====
; ----------------------------------------------------------------------
cambia_habitacion:		; Pasa a la de al lado (A = direccion del mando): corre la ventana 24 letras
	cp 001h		;4940   ; cada direccion con su paso
	jr z,cambia_arriba		;4942
	cp 003h		;4944
	jr z,cambia_derecha		;4946
	cp 005h		;4948
	jr z,cambia_abajo		;494a
	cp 007h		;494c
	jr z,cambia_izquierda		;494e
	ret			;4950
cambia_arriba:		; Se va por arriba
	ld hl,0c82dh		;4951   ; el paso de arriba
	ld a,016h		;4954
	call pinta_bloque		;4956   ; pinta el bloque A en HL de la rejilla
	ld hl,0ffb4h		;4959   ; una fila de letras arriba
	ld de,0fedah		;495c   ; una fila de habitaciones arriba
	jr L_498F		;495f
cambia_abajo:		; Se va por abajo
	ld hl,0cf4dh		;4961   ; el de abajo
	ld a,016h		;4964
	call pinta_bloque		;4966   ; pinta el bloque A en HL de la rejilla
	ld hl,0004ch		;4969   ; una fila abajo
	ld de,00126h		;496c
	jr L_498F		;496f
cambia_izquierda:		; Se va por la izquierda
	ld hl,0cbb1h		;4971   ; el de la izquierda
	ld a,017h		;4974
	call pinta_bloque		;4976   ; pinta el bloque A en HL de la rejilla
	ld hl,0ffffh		;4979   ; una letra a la izquierda
	ld de,0fffah		;497c
	jr L_498F		;497f
cambia_derecha:		; Se va por la derecha
	ld hl,0cbc9h		;4981   ; el de la derecha
	ld a,017h		;4984
	call pinta_bloque		;4986   ; pinta el bloque A en HL de la rejilla
	ld hl,00001h		;4989   ; una letra a la derecha
	ld de,00006h		;498c
L_498F:
	xor a			;498f
	ld (0c001h),a		;4990   ; apunta filas corridas del jardin
	ld (0c0d7h),hl		;4993   ; apunta casilla de trabajo
	ld (0c0d9h),de		;4996   ; apunta casilla de trabajo
	ld hl,0c8bbh		;499a
	ld (0daf5h),hl		;499d   ; apunta donde empieza la ventana en la rejilla
	call ensena_ventana		;49a0   ; copia 24 x 24 letras de la rejilla a la copia de la pantalla y la sube
	ld hl,07530h		;49a3   ; 251.4 ms
	call pausa		;49a6   ; cuenta HL hacia atras
	call esconde_enemigos		;49a9   ; corta la lista de sprites
L_49AC:
	ld hl,(0daf5h)		;49ac   ; corre la ventana una letra
	ld de,(0c0d7h)		;49af   ; casilla de trabajo
	add hl,de			;49b3
	ld (0daf5h),hl		;49b4   ; apunta donde empieza la ventana en la rejilla
	call ensena_ventana		;49b7   ; copia 24 x 24 letras de la rejilla a la copia de la pantalla y la sube
	ld a,(0c001h)		;49ba   ; filas corridas del jardin
	inc a			;49bd
	ld (0c001h),a		;49be   ; apunta filas corridas del jardin
	cp 018h		;49c1
	jr z,L_49CD		;49c3   ; 24 letras: ya es la otra habitacion
	ld hl,004e2h		;49c5   ; 10.5 ms
	call pausa		;49c8   ; cuenta HL hacia atras
	jr L_49AC		;49cb   ; otra vuelta
L_49CD:
	call quita_enemigos		;49cd   ; fuera los enemigos de antes
	xor a			;49d0
	ld (0c001h),a		;49d1   ; apunta filas corridas del jardin
	ld hl,0c8bbh		;49d4
	ld (0daf5h),hl		;49d7   ; la ventana, otra vez en su sitio
	ld hl,(0daf7h)		;49da   ; la habitacion
	ld de,(0c0d9h)		;49dd   ; casilla de trabajo
	add hl,de			;49e1
	ld (0daf7h),hl		;49e2   ; apunta la habitacion
	call rehace_habitacion		;49e5   ; monta la habitacion de nuevo y la ensena
	ld hl,(0daf7h)		;49e8   ; la habitacion
	ld de,0bba8h		;49eb
	ld a,h			;49ee
	cp d			;49ef   ; la habitacion de Big Ben tiene su musica
	jp nz,L_4A01		;49f0
	ld a,l			;49f3
	cp e			;49f4
	jp nz,L_4A01		;49f5
	push ix		;49f8
	ld a,002h		;49fa   ; melodia 2: la habitacion de Big Ben
	call musica		;49fc   ; pide una melodia
	pop ix		;49ff
L_4A01:
	ret			;4a01
sube_jardin:		; En el jardin no se mueve el chico: baja el jardin una fila de letras
	ld hl,0ffb4h		;4a02   ; una fila arriba
	ld de,0fedah		;4a05   ; una habitacion arriba
	ld a,(0c001h)		;4a08   ; filas corridas del jardin
	inc a			;4a0b
	ld (0c001h),a		;4a0c   ; apunta filas corridas del jardin
	ld (0c0d7h),hl		;4a0f   ; apunta casilla de trabajo
	ld (0c0d9h),de		;4a12   ; apunta casilla de trabajo
	ld hl,(0daf5h)		;4a16   ; donde empieza la ventana en la rejilla
	ld de,(0c0d7h)		;4a19   ; casilla de trabajo
	add hl,de			;4a1d
	ld (0daf5h),hl		;4a1e   ; apunta donde empieza la ventana en la rejilla
	call ensena_ventana		;4a21   ; copia 24 x 24 letras de la rejilla a la copia de la pantalla y la sube
	ld a,(0c001h)		;4a24   ; filas corridas del jardin
	cp 018h		;4a27   ; una habitacion entera?
	jr z,L_4A52		;4a29   ; filas corridas del jardin = 24
	ld a,(0c048h)		;4a2b   ; los disparos y los soldados bajan con el suelo
	or a			;4a2e
	jr z,L_4A4A		;4a2f   ; si es 0
	ld hl,(0c08bh)		;4a31   ; sprites de los soldados
	inc hl			;4a34
	ld b,010h		;4a35
	ld de,00005h		;4a37
	di			;4a3a
L_4A3B:
	ld a,(hl)			;4a3b
	cp 0b8h		;4a3c   ; cerca del borde de abajo
	jr c,L_4A44		;4a3e
	ld (hl),0d1h		;4a40   ; fuera de la pantalla
	jr L_4A47		;4a42
L_4A44:
	add a,008h		;4a44   ; ocho puntos mas abajo
	ld (hl),a			;4a46
L_4A47:
	add hl,de			;4a47
	djnz L_4A3B		;4a48   ; 16 veces
L_4A4A:
	ei			;4a4a
	ld hl,01d4ch		;4a4b   ; 62.9 ms
	call pausa		;4a4e   ; cuenta HL hacia atras
	ret			;4a51
L_4A52:
	xor a			;4a52
	ld (0c001h),a		;4a53   ; apunta filas corridas del jardin
	ld hl,(0daf5h)		;4a56   ; donde empieza la ventana en la rejilla
	ld de,00720h		;4a59   ; la ventana vuelve 24 filas abajo
	add hl,de			;4a5c
	ld (0daf5h),hl		;4a5d   ; apunta donde empieza la ventana en la rejilla
	ld hl,(0daf7h)		;4a60   ; la habitacion
	ld de,(0c0d9h)		;4a63   ; casilla de trabajo
	add hl,de			;4a67
	ld (0daf7h),hl		;4a68   ; apunta la habitacion
	call monta_rejilla		;4a6b   ; monta la siguiente, sin parar
	ret			;4a6e
sube_letras:		; Sube los juegos de letras a los tres tercios de la pantalla y les pone el color de la fase
	call 00041h		;4a6f   ; BIOS DISSCR - Inhibits the screen display | apaga la pantalla
	ld hl,(0c007h)		;4a72   ; juego de letras: 0xC000 casa, 0xD000 jardin
	ld de,00800h		;4a75   ; VRAM: el dibujo de la letra 0x00, tercio 2
	add hl,de			;4a78
	ld (0c0d7h),hl		;4a79   ; apunta casilla de trabajo
	ld hl,(0c007h)		;4a7c   ; juego de letras: 0xC000 casa, 0xD000 jardin
	ld de,02000h		;4a7f   ; VRAM: el color de la letra 0x00, tercio 1
	ld bc,00800h		;4a82   ; 2048 bytes
	call sube_del_cartucho		;4a85   ; BC bytes de HL
	ld hl,(0c007h)		;4a88   ; juego de letras: 0xC000 casa, 0xD000 jardin
	ld de,02800h		;4a8b   ; VRAM: el color de la letra 0x00, tercio 2
	ld bc,00800h		;4a8e   ; 2048 bytes
	call sube_del_cartucho		;4a91   ; BC bytes de HL
	ld hl,(0c007h)		;4a94   ; juego de letras: 0xC000 casa, 0xD000 jardin
	ld de,03000h		;4a97   ; VRAM: el color de la letra 0x00, tercio 3
	ld bc,00800h		;4a9a   ; 2048 bytes
	call sube_del_cartucho		;4a9d   ; BC bytes de HL
	ld hl,(0c0d7h)		;4aa0   ; casilla de trabajo
	ld de,00000h		;4aa3   ; VRAM: el dibujo de la letra 0x00, tercio 1
	ld bc,00800h		;4aa6   ; 2048 bytes
	call sube_del_cartucho		;4aa9   ; BC bytes de HL
	ld hl,(0c0d7h)		;4aac   ; casilla de trabajo
	ld de,00800h		;4aaf   ; VRAM: el dibujo de la letra 0x00, tercio 2
	ld bc,00800h		;4ab2   ; 2048 bytes
	call sube_del_cartucho		;4ab5   ; BC bytes de HL
	ld hl,(0c0d7h)		;4ab8   ; casilla de trabajo
	ld de,01000h		;4abb   ; VRAM: el dibujo de la letra 0x00, tercio 3
	ld bc,00800h		;4abe   ; 2048 bytes
	call sube_del_cartucho		;4ac1   ; BC bytes de HL
	ld hl,02000h		;4ac4
	ld bc,01800h		;4ac7
	call quita_gancho		;4aca   ; quita la interrupcion del juego
L_4ACD:
	call 0004ah		;4acd   ; BIOS RDVRM - Reads the content of VRAM | lee la VRAM
	push af			;4ad0
	and 00fh		;4ad1   ; el papel
	pop de			;4ad3
	or a			;4ad4
	jr nz,L_4ADC		;4ad5
	ld a,(0c006h)		;4ad7   ; si es 0, el color de la fase
	or d			;4ada
	ld d,a			;4adb
L_4ADC:
	ld a,d			;4adc
	call 0004dh		;4add   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	inc hl			;4ae0
	dec bc			;4ae1
	ld a,b			;4ae2
	or c			;4ae3
	jr nz,L_4ACD		;4ae4
	ld a,(0c0b1h)		;4ae6   ; 1 de noche, 3 acaba de encender la lampara
	cp 001h		;4ae9
	call z,a_oscuras		;4aeb   ; 1 de noche, 3 acaba de encender la lampara = 1
	ld hl,01265h		;4aee
	ld de,0e064h		;4af1
	ld b,0e6h		;4af4
	call pon_gancho		;4af6   ; engancha la interrupcion del juego
	call 00044h		;4af9   ; BIOS ENASCR - Displays the screen | enciende la pantalla
	ret			;4afc
sube_pantalla:		; La copia de la pantalla, a la VRAM
	call quita_gancho		;4afd   ; quita la interrupcion del juego
	ld hl,0d7c5h		;4b00   ; (la copia de la pantalla)
	ld de,01800h		;4b03   ; VRAM: fila 0, columna 0
	ld bc,00300h		;4b06   ; 768 bytes
	call 0005ch		;4b09   ; BIOS LDIRVM - Block transfers to VRAM from memory | copia a la VRAM
	call pon_gancho		;4b0c   ; engancha la interrupcion del juego
	ret			;4b0f
pausa:		; Cuenta HL hacia atras: es lo que marca el ritmo del juego
	push af			;4b10
L_4B11:
	dec hl			;4b11
	ld a,h			;4b12
	or l			;4b13
	jr nz,L_4B11		;4b14
	pop af			;4b16
	ret			;4b17
a_letras:		; HL en puntos -> en letras (los divide entre ocho)
	srl h		;4b18
	srl h		;4b1a
	srl h		;4b1c
	srl l		;4b1e
	srl l		;4b20
	srl l		;4b22
	ret			;4b24
letra_en:		; La letra de la copia de la pantalla en la fila L y la columna H
	xor a			;4b25
	ld e,l			;4b26
	ld d,a			;4b27
	ld l,h			;4b28
	ld h,a			;4b29
	sla e		;4b2a   ; por 32 letras cada fila
	rl h		;4b2c
	sla e		;4b2e
	rl h		;4b30
	sla e		;4b32
	rl h		;4b34
	sla e		;4b36
	rl h		;4b38
	sla e		;4b3a
	rl h		;4b3c
	add hl,de			;4b3e   ; mas la columna
	ld de,0d7c5h		;4b3f   ; (la copia de la pantalla)
	add hl,de			;4b42
	ld a,(hl)			;4b43
	ret			;4b44
azar:		; Numero al azar en HL, con el registro R
	ld hl,(0c0dbh)		;4b45   ; semilla del azar
	ld a,r		;4b48
	add a,l			;4b4a
	add a,h			;4b4b
	ld l,h			;4b4c
	ld h,a			;4b4d   ; se mezcla con lo anterior
	ld (0c0dbh),hl		;4b4e   ; apunta semilla del azar
	ret			;4b51
pinta_chico:		; Los tres sprites del chico y sus dibujos
	call quita_gancho		;4b52   ; quita la interrupcion del juego
	ld a,(00007h)		;4b55   ; puerto de la VRAM segun la BIOS
	ld c,a			;4b58
	ld hl,01b00h		;4b59   ; plano 0
	call 00053h		;4b5c   ; BIOS SETWRT - Enables VDP to write | prepara la VRAM para escribir
	ld hl,0daffh		;4b5f   ; (segundo sprite del chico)
	ld b,000h		;4b62   ; el dibujo 0
	call un_sprite		;4b64   ; manda a la VRAM los cuatro bytes de un sprite
	ld hl,01b04h		;4b67   ; plano 1
	call 00053h		;4b6a   ; BIOS SETWRT - Enables VDP to write | prepara la VRAM para escribir
	ld hl,0dafbh		;4b6d   ; (Y del chico)
	ld b,004h		;4b70
	call un_sprite		;4b72   ; manda a la VRAM los cuatro bytes de un sprite
	ld hl,01b08h		;4b75   ; plano 2
	call 00053h		;4b78   ; BIOS SETWRT - Enables VDP to write | prepara la VRAM para escribir
	ld hl,0db03h		;4b7b   ; (tercer sprite del chico)
	ld b,008h		;4b7e
	call un_sprite		;4b80   ; manda a la VRAM los cuatro bytes de un sprite
	call pon_gancho		;4b83   ; engancha la interrupcion del juego
	ld de,03800h		;4b86
	ld a,(0db01h)		;4b89   ; el pelo y los pies
	call dibujo_con_arma		;4b8c   ; el dibujo del chico con el brazo del arma superpuesto
	ld de,03820h		;4b8f   ; la piel
	ld a,(0dafdh)		;4b92   ; la piel del chico
	call sube_dibujo_chico		;4b95   ; 32 bytes del dibujo A del chico a la VRAM
	ld de,03840h		;4b98   ; la ropa
	ld a,(0db05h)		;4b9b   ; la ropa del chico
	call sube_dibujo_chico		;4b9e   ; 32 bytes del dibujo A del chico a la VRAM
	ret			;4ba1
un_sprite:		; Manda a la VRAM los cuatro bytes de un sprite
	ld a,(hl)			;4ba2   ; Y
	out (c),a		;4ba3   ; a la VRAM
	ld a,(ix+000h)		;4ba5   ; hace tiempo
	inc hl			;4ba8
	ld a,(hl)			;4ba9   ; X
	out (c),a		;4baa   ; a la VRAM
	ld a,(ix+000h)		;4bac   ; hace tiempo
	inc hl			;4baf
	ld a,b			;4bb0   ; el numero de dibujo
	out (c),a		;4bb1   ; a la VRAM
	ld a,(ix+000h)		;4bb3   ; hace tiempo
	inc hl			;4bb6
	ld a,(hl)			;4bb7   ; el color
	out (c),a		;4bb8   ; a la VRAM
	ld a,(ix+000h)		;4bba   ; hace tiempo
	ret			;4bbd
dibujo_sin_arma:		; Con las manos vacias o con la bomba: el dibujo tal cual, y una pausa que iguala el tiempo
	ld hl,00300h		;4bbe   ; 6.4 ms
	call pausa		;4bc1   ; cuenta HL hacia atras
sube_dibujo_chico:		; 32 bytes del dibujo A del chico a la VRAM
	ld bc,0e000h		;4bc4   ; los dibujos del chico
	ld h,000h		;4bc7
	ld l,a			;4bc9
	add hl,hl			;4bca   ; por ocho
	add hl,hl			;4bcb
	add hl,hl			;4bcc
	add hl,bc			;4bcd
	ld bc,00020h		;4bce   ; un sprite de 16 x 16
	call sube_del_cartucho		;4bd1   ; BC bytes de HL
	ret			;4bd4
dibujo_con_arma:		; El dibujo del chico con el brazo del arma superpuesto
	ld b,a			;4bd5
	ld a,(0c01eh)		;4bd6   ; arma elegida (0 = ninguna)
	or a			;4bd9
	ld a,b			;4bda   ; sin arma: tal cual
	jp z,dibujo_sin_arma		;4bdb   ; con las manos vacias o con la bomba
	ld b,a			;4bde
	ld a,(0c01eh)		;4bdf   ; arma elegida (0 = ninguna)
	cp 005h		;4be2   ; con la bomba tambien
	ld a,b			;4be4
	jp z,dibujo_sin_arma		;4be5   ; con las manos vacias o con la bomba
	ld b,a			;4be8
	ld a,(0c01eh)		;4be9   ; y con la lampara
	cp 008h		;4bec
	ld a,b			;4bee
	jp z,sube_dibujo_chico		;4bef   ; 32 bytes del dibujo A del chico a la VRAM
	ld bc,0e000h		;4bf2
	ld l,a			;4bf5
	ld h,000h		;4bf6
	add hl,hl			;4bf8
	add hl,hl			;4bf9
	add hl,hl			;4bfa
	add hl,bc			;4bfb
	ld b,020h		;4bfc
	ld de,0dac5h		;4bfe   ; (un dibujo de sprite a medio montar)
L_4C01:
	call lee_pagina_3		;4c01   ; el pelo y los pies, a la RAM
	ld (de),a			;4c04
	inc hl			;4c05
	inc de			;4c06
	djnz L_4C01		;4c07   ; 32 veces
	ld a,(0c01eh)		;4c09   ; arma elegida (0 = ninguna)
	ld hl,0e600h		;4c0c   ; que brazo le toca
	cp 001h		;4c0f
	jr z,L_4C2C		;4c11
	cp 003h		;4c13
	jr z,L_4C2C		;4c15
	cp 007h		;4c17
	jr z,L_4C2C		;4c19
	ld hl,0e500h		;4c1b   ; el revolver
	cp 002h		;4c1e
	jr z,L_4C2C		;4c20
	ld hl,0e700h		;4c22   ; el arma 4
	cp 004h		;4c25
	jr z,L_4C2C		;4c27
	ld hl,0fa00h		;4c29   ; las bengalas
L_4C2C:
	ld a,(0db0bh)		;4c2c   ; uno por direccion
	dec a			;4c2f
	sla a		;4c30
	sla a		;4c32
	sla a		;4c34
	sla a		;4c36
	sla a		;4c38   ; 32 bytes cada uno
	ld c,a			;4c3a
	ld b,000h		;4c3b
	add hl,bc			;4c3d
	ld b,020h		;4c3e
	ld de,0dac5h		;4c40   ; (un dibujo de sprite a medio montar)
	ex de,hl			;4c43
L_4C44:
	ex de,hl			;4c44
	call lee_pagina_3		;4c45   ; el byte de
	ex de,hl			;4c48
	or (hl)			;4c49   ; mezcla los dos dibujos
	ld (hl),a			;4c4a
	inc hl			;4c4b
	inc de			;4c4c
	djnz L_4C44		;4c4d   ; 32 veces
	ld de,03800h		;4c4f
	ld hl,0dac5h		;4c52   ; a la VRAM
	ld bc,00020h		;4c55
	call quita_gancho		;4c58   ; quita la interrupcion del juego
	call 0005ch		;4c5b   ; BIOS LDIRVM - Block transfers to VRAM from memory | copia a la VRAM
	call pon_gancho		;4c5e   ; engancha la interrupcion del juego
	ret			;4c61

; ----------------------------------------------------------------------
; =====  LA INTERRUPCION DE LA PARTIDA  =====
; ----------------------------------------------------------------------
interrupcion:		; Gancho H.KEYI: reparte los sprites, cuenta el tiempo y toca la musica
	call 0013eh		;4c62   ; BIOS RDVDP - Reads VDP status register | estado del VDP
	bit 6,a		;4c65   ; hay un quinto sprite en alguna linea?
	jp z,int_sube_sprites		;4c67   ; los sprites de los enemigos
	ex af,af'			;4c6a
	ld a,(0c0b4h)		;4c6b   ; los enemigos de la habitacion ya estan puestos
	or a			;4c6e
	jp z,int_sube_sprites		;4c6f   ; si es 0
	ex af,af'			;4c72
	and 01fh		;4c73   ; cual
	ld (0daebh),a		;4c75   ; apunta el quinto sprite de la linea
	cp 003h		;4c78   ; el chico y el arma no se tocan
	jp c,int_sube_sprites		;4c7a   ; los sprites de los enemigos
	ld hl,0c003h		;4c7d   ; (contador del reparto de sprites)
	inc (hl)			;4c80   ; cada cuatro cuadros empieza el turno
	ld a,004h		;4c81
	cp (hl)			;4c83
	jp nz,L_4C91		;4c84
	ld (hl),000h		;4c87
	ld a,(0db53h)		;4c89   ; lista de sprites de los enemigos
	cp 003h		;4c8c   ; el plano 3 esta dado?
	jp z,int_sube_sprites		;4c8e   ; lista de sprites de los enemigos = 3
L_4C91:
	ld hl,0db53h		;4c91   ; (lista de sprites de los enemigos)
	ld de,00005h		;4c94
	ld bc,(0db51h)		;4c97   ; final de la lista de sprites
L_4C9B:
	ld a,(0daebh)		;4c9b   ; el que se queda sin pintar
	cp (hl)			;4c9e
	jp z,L_4D25		;4c9f
	jp c,L_4D2B		;4ca2
	ld a,003h		;4ca5
	cp (hl)			;4ca7
	jp z,L_4D2F		;4ca8
L_4CAB:
	add hl,de			;4cab
	ld a,c			;4cac
	cp l			;4cad
	jp nz,L_4C9B		;4cae
	ld a,b			;4cb1
	cp h			;4cb2
	jp nz,L_4C9B		;4cb3
	ld hl,(0daf0h)		;4cb6   ; quien se queda sin pintar
	ld de,(0daeeh)		;4cb9   ; quien tiene el plano 3
	ld a,003h		;4cbd
	ld (hl),a			;4cbf   ; le da el plano 3
	ld hl,(0db51h)		;4cc0   ; final de la lista de sprites
	ld a,(hl)			;4cc3
	dec a			;4cc4
	ld (de),a			;4cc5
int_sube_sprites:		; Los sprites de los enemigos, cada uno en su plano
	ld hl,00005h		;4cc6
	ld de,(0db51h)		;4cc9   ; final de la lista de sprites
	add hl,de			;4ccd
	ex de,hl			;4cce
	ld hl,0db53h		;4ccf   ; (lista de sprites de los enemigos)
L_4CD2:
	ld bc,01b00h		;4cd2   ; la tabla de sprites
	push hl			;4cd5
	ld l,(hl)			;4cd6
	ld h,000h		;4cd7
	add hl,hl			;4cd9
	add hl,hl			;4cda   ; cuatro bytes por plano
	add hl,bc			;4cdb
	call 00053h		;4cdc   ; BIOS SETWRT - Enables VDP to write | prepara la VRAM para escribir
	pop hl			;4cdf
	ld a,(00007h)		;4ce0   ; puerto de la VRAM segun la BIOS
	ld c,a			;4ce3
	ld b,004h		;4ce4
	inc hl			;4ce6
L_4CE7:
	ld a,(hl)			;4ce7
	out (c),a		;4ce8   ; a la VRAM
	inc hl			;4cea
	djnz L_4CE7		;4ceb   ; 4 veces
	ld a,e			;4ced
	cp l			;4cee
	jp nz,L_4CD2		;4cef
	ld a,d			;4cf2
	cp h			;4cf3
	jp nz,L_4CD2		;4cf4
	ld hl,(0c0bah)		;4cf7   ; vueltas que les quedan a los enemigos parados
	ld a,h			;4cfa   ; si los enemigos estan parados, el reloj tambien
	or l			;4cfb
	jp nz,int_musica		;4cfc   ; gancho H
	ld hl,0c004h		;4cff   ; (interrupciones, hasta 60: un minuto de la casa)
	inc (hl)			;4d02
	ld a,03ch		;4d03   ; 60 interrupciones: un minuto
	cp (hl)			;4d05
	jp nz,int_musica		;4d06   ; gancho H
	xor a			;4d09
	ld (hl),a			;4d0a
	call un_minuto		;4d0b   ; pasa un minuto en el reloj de la casa
int_musica:		; Gancho H.TIMI: la musica, y vuelve sin pasar por el resto de la BIOS
	ld hl,0c0d2h		;4d0e   ; (contador de cuadros)
	inc (hl)			;4d11
	call toca		;4d12   ; la musica
	pop af			;4d15   ; tira la vuelta de la BIOS y recupera los registros
	pop ix		;4d16
	pop iy		;4d18
	pop af			;4d1a
	pop bc			;4d1b
	pop de			;4d1c
	pop hl			;4d1d
	ex af,af'			;4d1e
	exx			;4d1f
	pop af			;4d20
	pop bc			;4d21
	pop de			;4d22
	pop hl			;4d23
	ret			;4d24
L_4D25:
	ld (0daf0h),hl		;4d25   ; apunta quien se queda sin pintar
	jp L_4CAB		;4d28   ; otra vuelta
L_4D2B:
	dec (hl)			;4d2b
	jp L_4CAB		;4d2c   ; otra vuelta
L_4D2F:
	ld (0daeeh),hl		;4d2f   ; apunta quien tiene el plano 3
	jp L_4CAB		;4d32   ; otra vuelta
sube_del_cartucho:		; BC bytes de HL (cartucho, incluida la pagina 3) a la VRAM DE
	call quita_gancho		;4d35   ; quita la interrupcion del juego
	ex de,hl			;4d38
	call 00053h		;4d39   ; BIOS SETWRT - Enables VDP to write | la direccion de la VRAM
	di			;4d3c
	ex de,hl			;4d3d
	push bc			;4d3e
	pop de			;4d3f
	ld a,(00007h)		;4d40   ; puerto de la VRAM segun la BIOS
	ld c,a			;4d43
	exx			;4d44   ; los registros no caben: usa los otros
	ld a,(0dae7h)		;4d45   ; ranuras con el cartucho entero, puerto
	ld b,a			;4d48
	ld a,(0dae8h)		;4d49   ; ranuras con el cartucho, subranura
	ld c,a			;4d4c
	ld a,(0daeah)		;4d4d   ; ranuras del juego, subranura
	ld d,a			;4d50
	exx			;4d51
	ld a,(0dae9h)		;4d52   ; ranuras del juego, puerto
	out (0a8h),a		;4d55   ; ahora el cartucho ocupa las cuatro paginas
	ld a,(ix+000h)		;4d57   ; hace tiempo
	exx			;4d5a
	ld a,d			;4d5b
	ld (0ffffh),a		;4d5c   ; apunta registro de subranuras
	ld a,(ix+000h)		;4d5f   ; hace tiempo
	exx			;4d62
L_4D63:
	ld a,(hl)			;4d63
	out (c),a		;4d64   ; a la VRAM
	inc hl			;4d66
	dec de			;4d67
	ld a,d			;4d68
	or e			;4d69
	jp nz,L_4D63		;4d6a
	exx			;4d6d
	ld a,b			;4d6e
	out (0a8h),a		;4d6f   ; y ahora todo como estaba
	ld a,(ix+000h)		;4d71   ; hace tiempo
	ld a,c			;4d74
	ld (0ffffh),a		;4d75   ; apunta registro de subranuras
	ld a,(ix+000h)		;4d78   ; hace tiempo
	exx			;4d7b
	call pon_gancho		;4d7c   ; engancha la interrupcion del juego
	ret			;4d7f
esconde_enemigos:		; Corta la lista de sprites: 0xD0 en el primero
	call quita_gancho		;4d80   ; quita la interrupcion del juego
	ld hl,01b00h		;4d83   ; VRAM: el sprite 0
	call 00053h		;4d86   ; BIOS SETWRT - Enables VDP to write | prepara la VRAM para escribir
	di			;4d89
	ld a,(00007h)		;4d8a   ; puerto de la VRAM segun la BIOS
	ld c,a			;4d8d
	ld a,0d0h		;4d8e   ; 0xD0: ni un sprite mas
	out (c),a		;4d90   ; a la VRAM
	ld a,(ix+000h)		;4d92   ; hace tiempo
	call pon_gancho		;4d95   ; engancha la interrupcion del juego
	ret			;4d98

; ----------------------------------------------------------------------
; =====  EL MOTOR DE MUSICA  =====
; ----------------------------------------------------------------------
empieza_musica:		; Pone la melodia A (1 a 6)
	push hl			;4d99
	push de			;4d9a
	push bc			;4d9b
	ld hl,05393h		;4d9c   ; la tabla, desde la melodia 1
	ld bc,00008h		;4d9f
	or a			;4da2
	sbc hl,bc		;4da3
L_4DA5:
	add hl,bc			;4da5   ; ocho bytes cada una
	dec a			;4da6
	jr nz,L_4DA5		;4da7
	ld a,(hl)			;4da9   ; que voces
	push af			;4daa
	inc hl			;4dab
	inc hl			;4dac
	ld de,0e43ah		;4dad   ; (datos de la primera voz)
	call copia_puntero		;4db0   ; un puntero de la cabecera
	ld de,0e45ah		;4db3   ; (datos de la segunda voz)
	call copia_puntero		;4db6   ; un puntero de la cabecera
	ld de,0e47ah		;4db9   ; (datos de la tercera voz)
	call copia_puntero		;4dbc   ; un puntero de la cabecera
	pop af			;4dbf
	ld hl,0e43ah		;4dc0   ; (datos de la primera voz)
	ld de,0e45ah		;4dc3   ; (datos de la segunda voz)
	ld bc,0e47ah		;4dc6   ; (datos de la tercera voz)
	call arranca_voces		;4dc9   ; enciende
	pop bc			;4dcc
	pop de			;4dcd
	pop hl			;4dce
	ret			;4dcf
calla_musica:		; Para las tres voces
	push hl			;4dd0
	push de			;4dd1
	push bc			;4dd2
	push ix		;4dd3
	push iy		;4dd5
	ld a,007h		;4dd7
	call para_voces		;4dd9   ; apaga las voces de A y calla sus canales
	pop iy		;4ddc
	pop ix		;4dde
	pop bc			;4de0
	pop de			;4de1
	pop hl			;4de2
	ret			;4de3
copia_puntero:		; Un puntero de la cabecera, si esa voz suena
	rra			;4de4
	push af			;4de5
	jr nc,L_4DF1		;4de6
	ld a,(hl)			;4de8
	ld (de),a			;4de9
	inc hl			;4dea
	inc de			;4deb
	ld a,(hl)			;4dec
	ld (de),a			;4ded
	inc hl			;4dee
	pop af			;4def
	ret			;4df0
L_4DF1:
	inc hl			;4df1
	inc hl			;4df2
	pop af			;4df3
	ret			;4df4
prepara_musica:		; Pone a cero el motor, el PSG en silencio y el gancho
	di			;4df5
	call 00090h		;4df6   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | prepara el PSG
	di			;4df9
	xor a			;4dfa   ; todas las variables a cero
	ld hl,0e3eah		;4dfb   ; (la primera voz)
	ld de,0e3ebh		;4dfe   ; (variables de la musica)
	ld bc,00100h		;4e01   ; 256 bytes
	ld (hl),a			;4e04
	ldir		;4e05
	ld a,007h		;4e07   ; mezclador
	call 00096h		;4e09   ; BIOS RDPSG - Reads value from PSG-register | lee el PSG
	and 0c0h		;4e0c
	or 03fh		;4e0e   ; los tres canales apagados
	ld e,a			;4e10
	ld a,007h		;4e11
	call pon_psg		;4e13   ; escribe E en el registro A del PSG y guarda copia
	ld e,000h		;4e16
	ld a,008h		;4e18   ; volumen A
	call pon_psg		;4e1a   ; escribe E en el registro A del PSG y guarda copia
	inc a			;4e1d   ; B
	call pon_psg		;4e1e   ; escribe E en el registro A del PSG y guarda copia
	inc a			;4e21   ; C
	call pon_psg		;4e22   ; escribe E en el registro A del PSG y guarda copia
	ld ix,0fd9fh		;4e25   ; el gancho del reloj
	ld de,int_musica		;4e29
	ld (ix+000h),0c3h		;4e2c   ; un `jp`
	ld (ix+001h),e		;4e30
	ld (ix+002h),d		;4e33
	ei			;4e36
	ret			;4e37
arranca_voces:		; Enciende las voces que pide la melodia
	di			;4e38
	push ix		;4e39
	push bc			;4e3b
	push de			;4e3c
	push hl			;4e3d
	ld c,a			;4e3e
	ld a,(0e3f2h)		;4e3f   ; voces que ya sonaban
	or c			;4e42
	and 00fh		;4e43
	ex af,af'			;4e45
	xor a			;4e46
	ld (0e3f2h),a		;4e47   ; apunta voces que suenan
	ld a,c			;4e4a
	and 007h		;4e4b
	rla			;4e4d
	rla			;4e4e
	rla			;4e4f
	ld e,a			;4e50
	ld a,007h		;4e51   ; el mezclador
	call 00096h		;4e53   ; BIOS RDPSG - Reads value from PSG-register | lee el PSG
	or e			;4e56
	ld e,098h		;4e57
	ld a,007h		;4e59
	call 00093h		;4e5b   ; BIOS WRTPSG - Writes data to PSG-register | lo escribe en el PSG
	ld b,004h		;4e5e
	ld iy,0e3eah		;4e60   ; (la primera voz)
L_4E64:
	pop hl			;4e64
	rr c		;4e65   ; si su bit esta puesto
	call c,arranca_voz		;4e67   ; una voz
	inc iy		;4e6a
	inc iy		;4e6c
	djnz L_4E64		;4e6e   ; 4 veces
	ex af,af'			;4e70
	ld (0e3f2h),a		;4e71   ; apunta voces que suenan
	ei			;4e74
	ret			;4e75
arranca_voz:		; Una voz: puntero, pila de repeticiones y valores de fabrica
	ld (iy+000h),l		;4e76
	ld (iy+001h),h		;4e79
	ld a,004h		;4e7c
	sub b			;4e7e
	ld d,a			;4e7f
	sla a		;4e80
	ld e,000h		;4e82   ; el periodo, a cero
	call 00093h		;4e84   ; BIOS WRTPSG - Writes data to PSG-register | lo escribe en el PSG
	inc a			;4e87
	call 00093h		;4e88   ; BIOS WRTPSG - Writes data to PSG-register | lo escribe en el PSG
	ld a,d			;4e8b
	add a,008h		;4e8c
	ld e,008h		;4e8e   ; con envolvente
	call 00093h		;4e90   ; BIOS WRTPSG - Writes data to PSG-register | lo escribe en el PSG
	push hl			;4e93
	pop ix		;4e94
	ld de,00008h		;4e96
	add hl,de			;4e99
	ld (ix+002h),l		;4e9a   ; la pila de repeticiones, ocho bytes detras
	ld (ix+003h),h		;4e9d   ; pila de repeticiones
	ld (ix+004h),001h		;4ea0   ; empieza ya
	ld (ix+007h),000h		;4ea4   ; sin transporte
	ld (ix+005h),03ch		;4ea8   ; 60 cuadros la nota
	ld (ix+006h),000h		;4eac   ; forma de la envolvente
	ld a,c			;4eb0
	bit 3,a		;4eb1
	ret nz			;4eb3
	ld (ix+008h),001h		;4eb4   ; veces que se parte la duracion
	ret			;4eb8
para_voces:		; Apaga las voces de A y calla sus canales
	di			;4eb9
	and 00fh		;4eba
	ld d,a			;4ebc
	cpl			;4ebd
	ld hl,0e3f2h		;4ebe   ; quita sus bits
	and (hl)			;4ec1
	ld (hl),a			;4ec2
	ld a,d			;4ec3
	ld a,008h		;4ec4   ; volumen A
	ld e,000h		;4ec6
	rr d		;4ec8
	call c,pon_psg		;4eca   ; escribe E en el registro A del PSG y guarda copia
	inc a			;4ecd   ; B
	rr d		;4ece
	call c,pon_psg		;4ed0   ; escribe E en el registro A del PSG y guarda copia
	inc a			;4ed3   ; C
	rr d		;4ed4
	call c,pon_psg		;4ed6   ; escribe E en el registro A del PSG y guarda copia
	ei			;4ed9
	ret			;4eda
que_voces:		; Devuelve las voces que suenan. No la llama nada
	ld a,(0e3f2h)		;4edb   ; voces que suenan
	ret			;4ede
toca:		; Una vez por cuadro: las dos voces de la musica
	di			;4edf
	push af			;4ee0
	ld bc,00008h		;4ee1   ; registros de la voz A
	ld d,001h		;4ee4
	ld ix,(0e3eah)		;4ee6   ; la primera voz
	call toca_voz		;4eea   ; una voz
	ld bc,00209h		;4eed   ; registros de la voz B
	ld d,002h		;4ef0
	ld ix,(0e3ech)		;4ef2   ; la segunda voz
	call toca_voz		;4ef6   ; una voz
	pop af			;4ef9
	ei			;4efa
	ret			;4efb
toca_voz:		; Una voz: cuando se acaba la nota, lee la siguiente orden
	ld a,(0e3f2h)		;4efc   ; suena?
	and d			;4eff
	ret z			;4f00
	dec (ix+004h)		;4f01   ; todavia dura la nota
	ret nz			;4f04
	inc (ix+004h)		;4f05   ; cuadros que faltan
L_4F08:
	ld l,(ix+000h)		;4f08   ; por donde va la voz
	ld h,(ix+001h)		;4f0b   ; por donde va la voz
	push hl			;4f0e
	pop iy		;4f0f
	call lee_musica		;4f11   ; la orden siguiente
	cp 060h		;4f14   ; menos de 0x60: una nota
	jp c,ord_nota		;4f16   ; 0x00-0x5F
	cp 070h		;4f19   ; menos de 0x70: el volumen
	jp c,ord_volumen		;4f1b   ; 0x60-0x6F
	cp 080h		;4f1e   ; menos de 0x80: la forma
	jp c,ord_forma		;4f20   ; 0x70-0x7F
	jp z,ord_silencio		;4f23   ; 0x80: silencio
	cp 082h		;4f26
	jp z,ord_duracion		;4f28   ; 0x82 n
	cp 084h		;4f2b
	jp c,ord_transporte		;4f2d   ; 0x81 y 0x83
	jp z,ord_envolvente		;4f30   ; 0x84
	cp 08ah		;4f33
	jp z,ord_divide		;4f35   ; 0x8A n
	cp 08ch		;4f38
	jp c,ord_repite		;4f3a   ; 0x8B
	jp z,ord_vuelve		;4f3d   ; 0x8C
	jp ord_fin		;4f40   ; lo demas: el final
ord_siguiente:		; Pasa a la orden siguiente
	inc iy		;4f43
L_4F45:
	push iy		;4f45
	pop hl			;4f47
	ld (ix+000h),l		;4f48   ; por donde va la voz
	ld (ix+001h),h		;4f4b   ; por donde va la voz
	jp L_4F08		;4f4e   ; otra vuelta
ord_fin:		; 0x85-0x89 y desde 0x8D: la voz se acaba
	ld a,c			;4f51   ; volumen a cero
	ld e,000h		;4f52
	call pon_psg		;4f54   ; escribe E en el registro A del PSG y guarda copia
	ld a,d			;4f57
	bit 3,a		;4f58
	jr nz,L_4F63		;4f5a
L_4F5C:
	cpl			;4f5c
	ld hl,0e3f2h		;4f5d   ; apaga su bit
	and (hl)			;4f60
	ld (hl),a			;4f61
	ret			;4f62
L_4F63:
	ld a,007h		;4f63
	ld e,098h		;4f65
	call pon_psg		;4f67   ; escribe E en el registro A del PSG y guarda copia
	ld a,d			;4f6a
	jr L_4F5C		;4f6b   ; otra vuelta
ord_nota:		; 0x00-0x5F: una nota
	add a,(ix+007h)		;4f6d   ; mas el transporte
	call nota_a_periodo		;4f70   ; a periodo
	ld e,l			;4f73
	ld a,b			;4f74
	call pon_psg		;4f75   ; escribe E en el registro A del PSG y guarda copia
	ld e,h			;4f78
	inc a			;4f79
	call pon_psg		;4f7a   ; escribe E en el registro A del PSG y guarda copia
L_4F7D:
	ld a,(ix+005h)		;4f7d   ; duracion
	ld e,(ix+008h)		;4f80   ; veces que se parte la duracion
L_4F83:
	dec e			;4f83
	jr z,L_4F8A		;4f84
	srl a		;4f86   ; la duracion, entre dos por cada vez
	jr L_4F83		;4f88   ; otra vuelta
L_4F8A:
	ld (ix+004h),a		;4f8a   ; cuadros que faltan
	inc iy		;4f8d
	push iy		;4f8f
	pop hl			;4f91
	ld (ix+000h),l		;4f92   ; por donde va la voz
	ld (ix+001h),h		;4f95   ; por donde va la voz
	ret			;4f98
ord_silencio:		; 0x80: un silencio
	ld a,d			;4f99
	bit 3,a		;4f9a
	jp nz,L_4F7D		;4f9c
	ld e,000h		;4f9f
	ld a,b			;4fa1
	call pon_psg		;4fa2   ; escribe E en el registro A del PSG y guarda copia
	inc a			;4fa5
	call pon_psg		;4fa6   ; escribe E en el registro A del PSG y guarda copia
	jp L_4F7D		;4fa9   ; otra vuelta
ord_volumen:		; 0x60-0x6F: el volumen
	sub 0c0h		;4fac   ; 0x60 a 0x6F -> 0x00 a 0x0F, en el volumen
	ld e,a			;4fae
	ld a,c			;4faf
	call pon_psg		;4fb0   ; escribe E en el registro A del PSG y guarda copia
	jp ord_siguiente		;4fb3   ; pasa a la orden siguiente
ord_duracion:		; 0x82 n: lo que duran las notas
	inc iy		;4fb6
	call lee_musica		;4fb8   ; el byte de
	ld (ix+005h),a		;4fbb   ; duracion
	jp ord_siguiente		;4fbe   ; pasa a la orden siguiente
ord_transporte:		; 0x81 y 0x83 n: semitonos que se suman
	inc iy		;4fc1
	call lee_musica		;4fc3   ; el byte de
	ld (ix+007h),a		;4fc6   ; transporte
	jp ord_siguiente		;4fc9   ; pasa a la orden siguiente
ord_envolvente:		; 0x84 n n: el periodo de la envolvente
	inc iy		;4fcc
	ld e,(iy+000h)		;4fce
	ld a,00bh		;4fd1
	call pon_psg		;4fd3   ; escribe E en el registro A del PSG y guarda copia
	inc iy		;4fd6
	ld e,(iy+000h)		;4fd8
	inc a			;4fdb
	call pon_psg		;4fdc   ; escribe E en el registro A del PSG y guarda copia
	jp ord_siguiente		;4fdf   ; pasa a la orden siguiente
ord_forma:		; 0x70-0x7F: la forma de la envolvente
	sub 0d0h		;4fe2   ; 0x70 a 0x7F -> registro 13
	ld (ix+006h),a		;4fe4   ; forma de la envolvente
	ld e,a			;4fe7
	ld a,00dh		;4fe8
	call pon_psg		;4fea   ; escribe E en el registro A del PSG y guarda copia
	ld e,010h		;4fed   ; volumen por envolvente
	ld a,c			;4fef
	call pon_psg		;4ff0   ; escribe E en el registro A del PSG y guarda copia
	jp ord_siguiente		;4ff3   ; pasa a la orden siguiente
ord_divide:		; 0x8A n: veces que se parte la duracion, mas una
	inc iy		;4ff6
	call lee_musica		;4ff8   ; el byte de
	ld (ix+008h),a		;4ffb   ; veces que se parte la duracion
	jp ord_siguiente		;4ffe   ; pasa a la orden siguiente
ord_repite:		; 0x8B n: principio de lo que se repite n veces (0 = siempre)
	push de			;5001
	inc iy		;5002
	call lee_musica		;5004   ; el byte de
	or a			;5007   ; 0 = para siempre
	jp nz,L_500C		;5008
	dec a			;500b
L_500C:
	ld l,(ix+002h)		;500c   ; apila donde empieza y cuantas veces
	ld h,(ix+003h)		;500f   ; pila de repeticiones
	inc iy		;5012
	push iy		;5014
	pop de			;5016
	inc hl			;5017
	ld (hl),e			;5018
	inc hl			;5019
	ld (hl),d			;501a
	inc hl			;501b
	ld (hl),a			;501c
	ld (ix+002h),l		;501d   ; pila de repeticiones
	ld (ix+003h),h		;5020   ; pila de repeticiones
	pop de			;5023
	jp L_4F45		;5024
ord_vuelve:		; 0x8C: final de lo que se repite
	ld l,(ix+002h)		;5027   ; pila de repeticiones
	ld h,(ix+003h)		;502a   ; pila de repeticiones
	ld a,(hl)			;502d   ; cuantas faltan
	or a			;502e
	jp z,L_5044		;502f   ; acabadas: a otra cosa
	cp 0ffh		;5032
	jp z,L_5038		;5034   ; 0xFF: para siempre
	dec a			;5037
L_5038:
	ld (hl),a			;5038   ; vuelve al principio
	dec hl			;5039
	ld a,(hl)			;503a
	dec hl			;503b
	ld l,(hl)			;503c
	ld h,a			;503d
	push hl			;503e
	pop iy		;503f
	jp L_4F45		;5041
L_5044:
	dec hl			;5044
	dec hl			;5045
	dec hl			;5046
	ld (ix+002h),l		;5047   ; pila de repeticiones
	ld (ix+003h),h		;504a   ; pila de repeticiones
	jp ord_siguiente		;504d   ; pasa a la orden siguiente
nota_a_periodo:		; La nota A -> periodo del PSG
	push bc			;5050
	ld bc,0000ch		;5051   ; doce notas por octava
L_5054:
	cp c			;5054   ; resta octavas
	jp c,L_505C		;5055
	sub c			;5058
	inc b			;5059
	jr L_5054		;505a   ; otra vuelta
L_505C:
	ld hl,05094h		;505c   ; la nota dentro de la octava
	sla a		;505f
	add a,l			;5061
	ld l,a			;5062
	ld a,000h		;5063
	adc a,h			;5065
	ld h,a			;5066
	ld a,(hl)			;5067
	inc hl			;5068
	ld h,(hl)			;5069
	ld l,a			;506a
	ld a,b			;506b
	ld c,000h		;506c
L_506E:
	or a			;506e   ; un periodo mitad por octava
	jr z,L_507A		;506f
	rr h		;5071
	rr l		;5073
	rr c		;5075
	dec a			;5077
	jr L_506E		;5078   ; otra vuelta
L_507A:
	bit 7,c		;507a   ; redondea
	jr z,L_507F		;507c
	inc hl			;507e
L_507F:
	pop bc			;507f
	ret			;5080
calla_canal_c:		; Restos: dos trozos que callan el canal C sin tocar los demas registros. No los llama nada
	ex af,af'			;5081
	ld e,098h		;5082
	ld a,007h		;5084
	call pon_psg		;5086   ; escribe E en el registro A del PSG y guarda copia
	ex af,af'			;5089
	ex af,af'			;508a
	ld a,007h		;508b
	ld e,098h		;508d
	call pon_psg		;508f   ; escribe E en el registro A del PSG y guarda copia
	ex af,af'			;5092
	ret			;5093

; ----------------------------------------------------------------------
; DATOS tonos: los periodos de las doce notas de la octava mas baja; las
;   demas, dividiendo entre dos
;   0x5094..0x50ac  (24 bytes)
DATA_tonos:
	defw 00d5dh,00c9ch,00be7h,00b3ch,00a9bh,00a02h,00973h,008ebh,0086bh,007f2h,00780h,00714h	; 5094

; ======================================================================
; CODIGO 0x50ac..0x523a  (398 bytes)
; ======================================================================


pon_psg:		; Escribe E en el registro A del PSG y guarda copia
	call 00093h		;50ac   ; BIOS WRTPSG - Writes data to PSG-register | lo escribe en el PSG
	push hl			;50af
	push bc			;50b0
	ld c,a			;50b1
	ld b,000h		;50b2
	ld hl,0e41ah		;50b4   ; (copia del PSG)
	add hl,bc			;50b7
	ld (hl),e			;50b8
	pop bc			;50b9
	pop hl			;50ba
	ret			;50bb
lee_copia_psg:		; La copia de un registro del PSG. No la llama nada
	push hl			;50bc
	push bc			;50bd
	ld c,a			;50be
	ld b,000h		;50bf
	ld hl,0e41ah		;50c1   ; (copia del PSG)
	add hl,bc			;50c4
	ld a,(hl)			;50c5
	pop bc			;50c6
	pop hl			;50c7
	ret			;50c8
lee_musica:		; El byte de (IY), de la pagina 0 del cartucho
	push hl			;50c9
	push iy		;50ca
	pop hl			;50cc
	call lee_pagina_0		;50cd   ; el byte de
	pop hl			;50d0
	ret			;50d1

; ----------------------------------------------------------------------
; =====  EL CHICO  =====
; ----------------------------------------------------------------------
mueve_chico:		; Lee el mando: gira, da un paso o corre el jardin; mira si esta en el espejo
	ld a,(0c009h)		;50d2   ; sobre la telarana, un paso de cada cuatro
	or a			;50d5
	jp z,L_50E1		;50d6   ; si es 0
	ld a,(0c005h)		;50d9   ; contador de vueltas
	and 003h		;50dc
	jp nz,L_50EB		;50de
L_50E1:
	call lee_mando		;50e1   ; cursores o mando 1: la direccion mas alta de las dos
	ld ix,(0db0ch)		;50e4   ; ficha de la direccion
	or a			;50e8   ; nadie toca el mando?
	jr nz,L_50F2		;50e9
L_50EB:
	ld hl,007d0h		;50eb   ; la pausa que iguala el ritmo
	call pausa		;50ee   ; cuenta HL hacia atras
	ret			;50f1
L_50F2:
	ld h,000h		;50f2
	ld l,a			;50f4
	add hl,hl			;50f5   ; ocho bytes por direccion
	add hl,hl			;50f6
	add hl,hl			;50f7
	ld ix,0db06h		;50f8   ; (color del chico)
	ex de,hl			;50fc
	add ix,de		;50fd
	ld (0db0ch),ix		;50ff   ; apunta ficha de la direccion
	ld hl,0db0bh		;5103   ; (a donde mira el chico)
	ld b,(hl)			;5106
	cp b			;5107   ; si no miraba ya hacia ahi, solo gira
	jr z,L_5114		;5108
	ld hl,0079eh		;510a
	push af			;510d
	call pausa		;510e   ; cuenta HL hacia atras
	pop af			;5111
	jr L_512D		;5112
L_5114:
	call anda		;5114   ; salta a la rutina de la direccion A
	jr c,L_512D		;5117   ; choca, o cambia de habitacion
	push af			;5119
	ld hl,0dafbh		;511a   ; a los tres sprites
	ld c,(ix+005h)		;511d   ; paso en Y
	call suma_a_sprites		;5120   ; suma C a la misma coordenada de los tres sprites
	ld hl,0dafch		;5123   ; (X del chico)
	ld c,(ix+006h)		;5126   ; paso en X
	call suma_a_sprites		;5129   ; suma C a la misma coordenada de los tres sprites
	pop af			;512c
L_512D:
	push af			;512d
	ld hl,0dafdh		;512e   ; (la piel del chico)
	ld a,(ix+000h)		;5131   ; dibujo de la piel
	ld (hl),a			;5134
	pop af			;5135
	ld hl,0db0bh		;5136   ; (a donde mira el chico)
	ld (hl),a			;5139
	ld hl,0c000h		;513a   ; (el paso de andar (0 a 3))
	inc (hl)			;513d
	ld a,(hl)			;513e
	cp 004h		;513f   ; cuatro pasos
	ld a,(ix+007h)		;5141   ; que pie toca
	jr c,L_5151		;5144
	xor a			;5146
	ld (0c000h),a		;5147   ; apunta el paso de andar (0 a 3)
	ld a,(ix+007h)		;514a   ; que pie toca
	cpl			;514d
	ld (ix+007h),a		;514e   ; que pie toca
L_5151:
	or a			;5151   ; cambia de pie
	ld b,(ix+001h)		;5152   ; pelo y pies
	ld c,(ix+002h)		;5155   ; ropa
	jr z,L_5160		;5158   ; el otro dibujo
	ld b,(ix+003h)		;515a   ; pelo y pies, el otro paso
	ld c,(ix+004h)		;515d   ; ropa, el otro paso
L_5160:
	ld hl,0db01h		;5160   ; (el pelo y los pies del chico)
	ld de,00004h		;5163
	ld (hl),b			;5166
	add hl,de			;5167
	ld (hl),c			;5168
	ld hl,(0daf7h)		;5169   ; la habitacion
	ld a,0a3h		;516c   ; esta en la habitacion del espejo?
	cp h			;516e
	ret nz			;516f
	ld a,06ch		;5170
	cp l			;5172
	ret nz			;5173
	ld a,(0dafbh)		;5174   ; Y del chico
	cp 0a0h		;5177
	ret nz			;5179   ; Y del chico distinto de 160
	ld a,(0dafch)		;517a   ; a la altura del espejo
	cp 01ch		;517d
	ret nz			;517f   ; X del chico distinto de 28
	ld a,(0c0c7h)		;5180   ; y pegado a el
	cp 007h		;5183
	ret nz			;5185   ; bolas de cristal distinto de 7
	call cartel		;5186   ; el cartel de la habitacion
	jp cae_agujero		;5189   ; el chico gira y cae
suma_a_sprites:		; Suma C a la misma coordenada de los tres sprites
	ld de,00004h		;518c
	ld b,003h		;518f
L_5191:
	ld a,(hl)			;5191
	add a,c			;5192
	ld (hl),a			;5193
	add hl,de			;5194
	djnz L_5191		;5195   ; 3 veces
	ret			;5197
lee_mando:		; Cursores o mando 1: la direccion mas alta de las dos
	di			;5198
	xor a			;5199   ; teclado
	call 000d5h		;519a   ; BIOS GTSTCK - Returns the joystick status | el mando
	push af			;519d
	ld a,001h		;519e   ; mando 1
	call 000d5h		;51a0   ; BIOS GTSTCK - Returns the joystick status | el mando
	pop bc			;51a3
	cp b			;51a4   ; vale el mayor
	jp nc,L_51A9		;51a5
	ld a,b			;51a8
L_51A9:
	ei			;51a9
	ret			;51aa
lee_disparo:		; Espacio o boton 1
	di			;51ab
	xor a			;51ac   ; espacio
	call 000d8h		;51ad   ; BIOS GTTRIG - Returns current trigger status | el boton
	push af			;51b0
	ld a,001h		;51b1   ; boton 1
	call 000d8h		;51b3   ; BIOS GTTRIG - Returns current trigger status | el boton
	pop bc			;51b6
	cp b			;51b7   ; vale el mayor
	jp nc,L_51BC		;51b8
	ld a,b			;51bb
L_51BC:
	ei			;51bc
	ret			;51bd
grupo_acabado:		; Se ha acabado un grupo: espera un cuadro y suelta su premio (A = suceso)
	ld (0c0d3h),a		;51be   ; apunta casilla de trabajo
	ld a,(0c0d2h)		;51c1   ; contador de cuadros
	ld b,a			;51c4
L_51C5:
	ld a,(0c0d2h)		;51c5   ; deja pasar un cuadro
	cp b			;51c8
	jr z,L_51C5		;51c9
	ld b,00ah		;51cb   ; diez puntos secretos
	ld de,00005h		;51cd
	ld ix,0523ah		;51d0
L_51D4:
	ld a,(0daf7h)		;51d4   ; la habitacion
	cp (ix+000h)		;51d7   ; habitacion
	jr nz,L_51E3		;51da
	ld a,(0daf8h)		;51dc   ; la habitacion, byte alto
	cp (ix+001h)		;51df   ; habitacion
	ret z			;51e2
L_51E3:
	add ix,de		;51e3
	djnz L_51D4		;51e5   ; 10 veces
	jp suelta_premio		;51e7   ; busca en la tabla de premios esta habitacion y este suceso y lo pone en el suelo
mira_secretos:		; Si algo toca el punto escondido de la habitacion, sale su premio
	ld b,00ah		;51ea   ; diez puntos
	ld de,00005h		;51ec
	ld ix,0523ah		;51ef
	ld iy,0c0c8h		;51f3   ; (puntos secretos ya encontrados)
L_51F7:
	ld a,(0daf7h)		;51f7   ; es esta habitacion?
	cp (ix+000h)		;51fa   ; habitacion
	jr nz,L_5207		;51fd
	ld a,(0daf8h)		;51ff   ; la habitacion, byte alto
	cp (ix+001h)		;5202   ; habitacion
	jr z,L_520E		;5205
L_5207:
	add ix,de		;5207
	inc iy		;5209
	djnz L_51F7		;520b   ; 10 veces
	ret			;520d
L_520E:
	ld a,(ix+002h)		;520e   ; quien tiene que tocarlo
	or a			;5211
	jr z,L_5219		;5212
	ld hl,(0db54h)		;5214   ; el arma
	jr L_521C		;5217
L_5219:
	ld hl,(0dafbh)		;5219   ; el chico
L_521C:
	ld a,l			;521c
	and 0f8h		;521d   ; a ocho puntos de precision
	cp (ix+003h)		;521f   ; Y
	ret nz			;5222
	ld a,h			;5223
	and 0f8h		;5224
	cp (ix+004h)		;5226   ; X
	ret nz			;5229
	ld a,(iy+000h)		;522a   ; ya encontrado?
	or a			;522d
	ret nz			;522e
	ld a,001h		;522f
	ld (iy+000h),a		;5231   ; apuntado
	xor a			;5234   ; como si fuera el suceso 0
	ld (0c0d3h),a		;5235   ; apunta casilla de trabajo
	jr $+52		;5238

; ----------------------------------------------------------------------
; DATOS puntos_secretos: diez puntos escondidos: habitacion, quien tiene que
;   tocarlo (0 = el chico, otro = un disparo), Y y X
;   0x523a..0x526c  (50 bytes)
DATA_puntos_secretos:
	defb 046h,0a2h,000h,020h,050h	; 523a
	defb 06ch,0a3h,000h,028h,028h	; 523f
	defb 002h,0a7h,001h,030h,020h	; 5244
	defb 020h,0b0h,001h,036h,030h	; 5249
	defb 02ch,0b0h,001h,020h,020h	; 524e
	defb 060h,0b2h,000h,030h,040h	; 5253
	defb 086h,0b3h,000h,020h,050h	; 5258
	defb 098h,0b3h,001h,020h,050h	; 525d
	defb 0cah,0b4h,001h,020h,020h	; 5262
	defb 070h,0bah,000h,038h,030h	; 5267

; ======================================================================
; CODIGO 0x526c..0x5392  (294 bytes)
; ======================================================================


suelta_premio:		; Busca en la tabla de premios esta habitacion y este suceso y lo pone en el suelo
	ld de,00006h		;526c   ; seis bytes por ficha
	ld ix,01494h		;526f
L_5273:
	ld c,000h		;5273
	call lee_premio		;5275   ; un byte de la ficha de premio
	ld l,a			;5278
	ld c,001h		;5279
	call lee_premio		;527b   ; un byte de la ficha de premio
	ld h,a			;527e
	or l			;527f
	ret z			;5280   ; es esta habitacion?
	ld a,(0daf7h)		;5281   ; la habitacion
	cp l			;5284
	jp nz,L_528F		;5285
	ld a,(0daf8h)		;5288   ; la habitacion, byte alto
	cp h			;528b
	jp z,L_5294		;528c
L_528F:
	add ix,de		;528f
	jp L_5273		;5291   ; otra vuelta
L_5294:
	ld a,(0c0d3h)		;5294   ; el suceso
	ld b,a			;5297
	ld c,002h		;5298
	call lee_premio		;529a   ; un byte de la ficha de premio
	ld c,a			;529d
	ld a,b			;529e
	cp c			;529f
	jp z,L_52A8		;52a0   ; vale
	inc a			;52a3   ; y el del otro grupo de su clase
	cp c			;52a4
	jp nz,L_528F		;52a5
L_52A8:
	push ix		;52a8   ; la ficha, en IY
	pop iy		;52aa
	ld ix,0e062h		;52ac   ; (la tabla de enemigos)
L_52B0:
	ld a,(0daf7h)		;52b0   ; busca al grupo en la tabla de enemigos
	cp (ix+000h)		;52b3   ; habitacion
	jp nz,L_530C		;52b6
	ld a,(0daf8h)		;52b9   ; la habitacion, byte alto
	cp (ix+001h)		;52bc   ; habitacion
	jp nz,L_530C		;52bf
	ld a,(0c0d3h)		;52c2   ; casilla de trabajo
	cp (ix+002h)		;52c5   ; que grupo
	jp z,L_52D2		;52c8
	inc a			;52cb
	cp (ix+002h)		;52cc   ; que grupo
	jp nz,L_530C		;52cf
L_52D2:
	ld c,003h		;52d2
	call lee_premio2		;52d4   ; lo mismo con IY
	cp 004h		;52d7   ; las cerezas no lo quitan: el grupo volvera
	jp z,L_5315		;52d9
	push ix		;52dc
	ld ix,0dbe4h		;52de   ; busca un hueco en la tabla de objetos
	ld de,00005h		;52e2
L_52E5:
	ld a,(ix+002h)		;52e5   ; que objeto
	cp 0ffh		;52e8
	jp z,L_52FB		;52ea
	ld a,(ix+000h)		;52ed   ; habitacion
	or (ix+001h)		;52f0   ; habitacion
	jp z,L_5300		;52f3
	add ix,de		;52f6
	jp L_52E5		;52f8   ; otra vuelta
L_52FB:
	pop ix		;52fb
	jp L_5315		;52fd
L_5300:
	pop ix		;5300
	xor a			;5302   ; el grupo no vuelve a salir
	ld (ix+000h),a		;5303   ; habitacion
	ld (ix+001h),a		;5306   ; habitacion
	jp L_5315		;5309
L_530C:
	inc ix		;530c
	inc ix		;530e
	inc ix		;5310
	jp L_52B0		;5312   ; otra vuelta
L_5315:
	ld ix,0dbe4h		;5315   ; (la tabla de objetos)
	ld de,00005h		;5319
L_531C:
	ld a,(ix+002h)		;531c   ; que objeto
	cp 0ffh		;531f
	ret z			;5321
	ld a,(ix+000h)		;5322   ; habitacion
	or (ix+001h)		;5325   ; habitacion
	jp nz,L_5362		;5328
	ld c,000h		;532b
	call lee_premio2		;532d   ; lo mismo con IY
	ld l,a			;5330
	ld c,001h		;5331
	call lee_premio2		;5333   ; lo mismo con IY
	ld h,a			;5336
	ld bc,0012ch		;5337   ; la habitacion del centro
	add hl,bc			;533a
	ld (ix+000h),l		;533b   ; habitacion
	ld (ix+001h),h		;533e   ; habitacion
	ld c,003h		;5341   ; que objeto
	call lee_premio2		;5343   ; lo mismo con IY
	ld (ix+002h),a		;5346   ; que objeto
	ld c,004h		;5349   ; donde
	call lee_premio2		;534b   ; lo mismo con IY
	ld (ix+003h),a		;534e   ; donde, en la rejilla
	ld c,005h		;5351
	call lee_premio2		;5353   ; lo mismo con IY
	ld (ix+004h),a		;5356   ; donde, en la rejilla
	call rehace_habitacion		;5359   ; lo ensena
	ld a,006h		;535c   ; sale un premio
	call ruido		;535e   ; el efecto A
	ret			;5361
L_5362:
	add ix,de		;5362
	jp L_531C		;5364   ; otra vuelta
lee_premio:		; Un byte de la ficha de premio (IX + C), de la pagina 0
	push hl			;5367
	push bc			;5368
	push ix		;5369
	pop hl			;536b
	ld b,000h		;536c
	add hl,bc			;536e
	call lee_pagina_0		;536f   ; el byte de
	pop bc			;5372
	pop hl			;5373
	ret			;5374
lee_premio2:		; Lo mismo con IY
	push hl			;5375
	push bc			;5376
	push iy		;5377
	pop hl			;5379
	ld b,000h		;537a
	add hl,bc			;537c
	call lee_pagina_0		;537d   ; el byte de
	pop bc			;5380
	pop hl			;5381
	ret			;5382
musica:		; Pide una melodia: 0 calla, 0xFF prepara el motor
	ld hl,05392h		;5383
	push hl			;5386
	inc a			;5387
	jp z,prepara_musica		;5388   ; pone a cero el motor
	dec a			;538b
	jp z,calla_musica		;538c   ; 0: calla
	jp empieza_musica		;538f   ; pone la melodia A

; ----------------------------------------------------------------------
; DATOS ret_suelto_2: el `ret` al que vuelven las tres rutinas de 0x5383
;   0x5392..0x5393  (1 bytes)
DATA_ret_suelto_2:
	defb 0c9h	; 5392

; ----------------------------------------------------------------------
; DATOS tabla_musicas: seis melodias: que voces, un byte que no se lee y tres
;   direcciones (0 = sin voz)
;   0x5393..0x53c3  (48 bytes)
DATA_tabla_musicas:
	defb 003h,000h	; 5393
	defw 02000h,02081h,00000h	; 5395  -> DATA_musicas 0x2081 DATA_ret_de_la_bios
	defw 00003h,02102h,0212bh	; 539b
	defw 00000h,00003h,02154h	; 53a1  -> DATA_ret_de_la_bios 0x0003 0x2154
	defw 021ddh,00000h,00003h	; 53a7  -> 0x21dd DATA_ret_de_la_bios 0x0003
	defw 02266h,0236fh,00000h	; 53ad  -> 0x2266 0x236f DATA_ret_de_la_bios
	defw 00003h,02478h,024c3h	; 53b3
	defw 00000h,00003h,0250eh	; 53b9  -> DATA_ret_de_la_bios 0x0003 0x250e
	defw 02537h,00000h	; 53bf  -> 0x2537 DATA_ret_de_la_bios

; ======================================================================
; CODIGO 0x53c3..0x5535  (370 bytes)
; ======================================================================


pon_gancho:		; Engancha la interrupcion del juego
	di			;53c3
	push hl			;53c4
	push af			;53c5
	ld hl,04c62h		;53c6
	ld a,0c3h		;53c9   ; un `jp`
	im 1		;53cb
	ld (0fd9ah),a		;53cd   ; apunta gancho H.KEYI
	ld (0fd9bh),hl		;53d0   ; apunta a donde salta el gancho
	pop af			;53d3
	pop hl			;53d4
	ei			;53d5
	ret			;53d6
quita_gancho:		; Quita la interrupcion del juego
	di			;53d7
	push af			;53d8
	ld a,0c9h		;53d9   ; un `ret`
	ld (0fd9ah),a		;53db   ; apunta gancho H.KEYI
	pop af			;53de
	ei			;53df
	ret			;53e0
lee_pagina_0:		; El byte de (HL) del cartucho, que esta debajo de la BIOS
	di			;53e1
	push bc			;53e2
	push de			;53e3
	ld a,(0dae5h)		;53e4   ; ranura del cartucho
	call 0000ch		;53e7   ; BIOS RDSLT - Reads the value of an address in another slot | lee la otra pagina 0
	pop de			;53ea
	pop bc			;53eb
	ei			;53ec
	ret			;53ed
lee_pagina_3:		; El byte de (HL) del cartucho, que esta debajo de la RAM
	di			;53ee
	push bc			;53ef
	push de			;53f0
	ld a,(0dae7h)		;53f1   ; las ranuras del juego
	ld b,a			;53f4
	ld a,(0dae8h)		;53f5   ; ranuras con el cartucho, subranura
	ld c,a			;53f8
	ld a,(0daeah)		;53f9   ; ranuras del juego, subranura
	ld e,a			;53fc
	ld a,(0dae9h)		;53fd   ; ranuras del juego, puerto
	out (0a8h),a		;5400   ; las del cartucho
	ld a,(ix+000h)		;5402   ; hace tiempo
	ld a,e			;5405
	ld (0ffffh),a		;5406   ; apunta registro de subranuras
	ld a,(ix+000h)		;5409   ; hace tiempo
	ld d,(hl)			;540c   ; el byte
	ld a,b			;540d   ; y vuelve
	out (0a8h),a		;540e   ; cambia de ranura las paginas
	ld a,(ix+000h)		;5410   ; hace tiempo
	ld a,c			;5413
	ld (0ffffh),a		;5414   ; apunta registro de subranuras
	ld a,(ix+000h)		;5417   ; hace tiempo
	ld a,d			;541a
	pop de			;541b
	pop bc			;541c
	ei			;541d
	ret			;541e

; ----------------------------------------------------------------------
; =====  COMO SE MUEVE CADA ENEMIGO  =====
; ----------------------------------------------------------------------
mueve_enemigos:		; Cada grupo que este en la habitacion se mueve con su rutina
	ld hl,(0c0bah)		;541f   ; parados?
	ld a,h			;5422
	or l			;5423
	jr z,L_542B		;5424
	dec hl			;5426
	ld (0c0bah),hl		;5427   ; apunta vueltas que les quedan a los enemigos parados
	ret			;542a
L_542B:
	ld hl,0c034h		;542b   ; una pareja de banderas por clase
	ld a,(hl)			;542e
	or a			;542f
	push hl			;5430
	call nz,mueve_murcielagos		;5431   ; diez murcielagos
	pop hl			;5434
	inc hl			;5435
	inc hl			;5436
	ld a,(hl)			;5437
	or a			;5438
	push hl			;5439
	call nz,mueve_ratones		;543a   ; cuatro ratones
	pop hl			;543d
	inc hl			;543e
	inc hl			;543f
	ld a,(hl)			;5440
	or a			;5441
	push hl			;5442
	call nz,mueve_calavera		;5443   ; la calavera persigue al chico
	pop hl			;5446
	inc hl			;5447
	inc hl			;5448
	ld a,(hl)			;5449
	or a			;544a
	push hl			;544b
	call nz,mueve_esqueleto		;544c   ; el esqueleto con alas da vueltas y suelta murcielagos
	pop hl			;544f
	inc hl			;5450
	inc hl			;5451
	ld a,(hl)			;5452
	or a			;5453
	push hl			;5454
	call nz,mueve_tijeras		;5455   ; el que tira tijeras
	pop hl			;5458
	inc hl			;5459
	inc hl			;545a
	ld a,(hl)			;545b
	or a			;545c
	push hl			;545d
	call nz,mueve_hacha		;545e   ; el del hacha
	pop hl			;5461
	inc hl			;5462
	inc hl			;5463
	ld a,(hl)			;5464
	or a			;5465
	push hl			;5466
	call nz,mueve_marlin		;5467   ; el pez espada de la pared
	pop hl			;546a
	inc hl			;546b
	inc hl			;546c
	ld a,(hl)			;546d
	or a			;546e
	push hl			;546f
	call nz,mueve_escorpiones		;5470   ; cuatro escorpiones
	pop hl			;5473
	inc hl			;5474
	inc hl			;5475
	ld a,(hl)			;5476
	or a			;5477
	push hl			;5478
	call nz,mueve_arana		;5479   ; la arana va a por el chico
	pop hl			;547c
	inc hl			;547d
	inc hl			;547e
	ld a,(hl)			;547f
	or a			;5480
	push hl			;5481
	call nz,mueve_mano		;5482   ; la mano
	pop hl			;5485
	inc hl			;5486
	inc hl			;5487
	ld a,(hl)			;5488
	or a			;5489
	push hl			;548a
	call nz,mueve_soldados		;548b   ; los soldados del jardin
	pop hl			;548e
	inc hl			;548f
	inc hl			;5490
	ld a,(hl)			;5491
	or a			;5492
	push hl			;5493
	call nz,mueve_duende		;5494   ; el duende
	pop hl			;5497
	inc hl			;5498
	inc hl			;5499
	ld a,(hl)			;549a
	or a			;549b
	push hl			;549c
	call nz,mueve_calvos		;549d   ; los cuatro calvos
	pop hl			;54a0
	inc hl			;54a1
	inc hl			;54a2
	ld a,(hl)			;54a3
	or a			;54a4
	push hl			;54a5
	call nz,mueve_peludos		;54a6   ; los cuatro peludos rojos
	pop hl			;54a9
	inc hl			;54aa
	inc hl			;54ab
	ld a,(hl)			;54ac
	or a			;54ad
	push hl			;54ae
	call nz,mueve_bigben		;54af   ; big Ben va de lado a lado y dispara en cuatro direcciones
	pop hl			;54b2
	inc hl			;54b3
	inc hl			;54b4
	inc hl			;54b5
	inc hl			;54b6
	inc hl			;54b7
	inc hl			;54b8
	inc hl			;54b9
	ld a,(hl)			;54ba
	or a			;54bb
	push hl			;54bc
	call nz,mueve_jimmy		;54bd   ; jimmy saluda
	pop hl			;54c0
	inc hl			;54c1
	ld a,(hl)			;54c2
	or a			;54c3
	push hl			;54c4
	call nz,mueve_tanque_verde		;54c5   ; el tanque del jardin en las fases 3 a 5: aparece parpadeando y dispara
	pop hl			;54c8
	inc hl			;54c9
	ld a,(hl)			;54ca
	or a			;54cb
	call nz,mueve_tanque_gris		;54cc   ; el de las fases 6 y 8: lo mismo con otros colores
	ret			;54cf
mueve_murcielagos:		; Diez murcielagos: arriba y abajo rebotando, y de lado segun la altura
	cp 001h		;54d0   ; la primera vez, las velocidades
	jp nz,L_54E4		;54d2
	push hl			;54d5
	ld hl,05535h		;54d6
	ld de,0e314h		;54d9   ; (velocidades de los murcielagos)
	ld bc,0000ah		;54dc   ; 10 bytes
	ldir		;54df
	pop hl			;54e1
	ld (hl),002h		;54e2
L_54E4:
	ld hl,(0c063h)		;54e4   ; sprites de los murcielagos
	inc hl			;54e7
	ld de,0e314h		;54e8   ; (velocidades de los murcielagos)
	ld b,00ah		;54eb
L_54ED:
	ld a,(hl)			;54ed
	push hl			;54ee
	cp 0d1h		;54ef   ; esta fuera de la pantalla?
	jp z,L_552B		;54f1   ; lo esta
	inc hl			;54f4
	ld a,(de)			;54f5
	add a,(hl)			;54f6
	ld (hl),a			;54f7
	push af			;54f8
	ld a,(hl)			;54f9
	cp 010h		;54fa   ; arriba, rebota
	jp z,L_5504		;54fc
	cp 0b0h		;54ff   ; abajo, rebota
	jp nz,L_5508		;5501
L_5504:
	ld a,(de)			;5504
	neg		;5505
	ld (de),a			;5507
L_5508:
	pop af			;5508
	push af			;5509
	and 003h		;550a   ; el paso de lado: -2, -1, 1 o 2
	sub 002h		;550c
	jp c,L_5512		;550e
	inc a			;5511
L_5512:
	dec hl			;5512
	ld c,(hl)			;5513
	add a,c			;5514
	ld (hl),a			;5515
	pop af			;5516
	and 007h		;5517   ; aletea cada ocho pasos
	inc hl			;5519
	inc hl			;551a
	cp 007h		;551b
	jp nz,L_552B		;551d
	ld a,(hl)			;5520
	cp 030h		;5521
	ld a,034h		;5523
	jp z,L_552A		;5525
	ld a,030h		;5528
L_552A:
	ld (hl),a			;552a
L_552B:
	pop hl			;552b
	inc de			;552c
	inc hl			;552d
	inc hl			;552e
	inc hl			;552f
	inc hl			;5530
	inc hl			;5531
	djnz L_54ED		;5532   ; 10 veces
	ret			;5534

; ----------------------------------------------------------------------
; DATOS pasos_murcielagos: velocidad inicial de los diez murcielagos
;   0x5535..0x553f  (10 bytes)
DATA_pasos_murcielagos:
	defb 001h,0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h,0ffh	; 5535  ..........

; ======================================================================
; CODIGO 0x553f..0x565a  (283 bytes)
; ======================================================================


mueve_ratones:		; Cuatro ratones: en linea recta; al chocar, otra direccion al azar
	cp 001h		;553f   ; la primera vez, las direcciones
	jp nz,L_5553		;5541
	push hl			;5544
	ld hl,0565ah		;5545
	ld de,0e31eh		;5548   ; (velocidades de los ratones)
	ld bc,00008h		;554b   ; 8 bytes
	ldir		;554e
	pop hl			;5550
	ld (hl),002h		;5551
L_5553:
	ld ix,(0c067h)		;5553   ; sprites de los ratones
	ld de,0e31eh		;5557   ; (velocidades de los ratones)
	push de			;555a
	pop iy		;555b
	inc (iy+008h)		;555d   ; el contador del dibujo
	ld a,004h		;5560
L_5562:
	push af			;5562
	ld a,(ix+001h)		;5563   ; Y
	inc de			;5566
	cp 0d1h		;5567   ; esta fuera de la pantalla?
	jp z,L_5646		;5569   ; lo esta
	dec de			;556c
	ld a,(de)			;556d   ; lo que anda, Y
	add a,(ix+001h)		;556e   ; Y
	ld l,a			;5571
	inc de			;5572
	ld a,(de)			;5573   ; lo que anda, X
	add a,(ix+002h)		;5574   ; X
	ld h,a			;5577
	ld a,(ix+003h)		;5578   ; dibujo
	and 038h		;557b   ; a donde mira
	cp 010h		;557d
	jp z,L_559A		;557f
	cp 018h		;5582
	jp z,L_558F		;5584
	cp 020h		;5587
	jp z,L_5596		;5589
	jp L_55CA		;558c
L_558F:
	ld a,h			;558f   ; la punta del morro
	add a,00ch		;5590
	ld h,a			;5592
	jp L_55CA		;5593
L_5596:
	ld a,l			;5596   ; la punta del morro
	add a,00ch		;5597
	ld l,a			;5599
L_559A:
	push de			;559a
	push hl			;559b
	call a_letras		;559c   ; HL en puntos -> en letras
	call letra_en		;559f   ; la letra de la copia de la pantalla en la fila L y la columna H
	pop hl			;55a2
	pop de			;55a3
	cp 0f2h		;55a4
	jp z,L_55B1		;55a6   ; suelo libre
	cp 0f3h		;55a9
	jp z,L_55B1		;55ab
	jp L_55F7		;55ae
L_55B1:
	ld a,008h		;55b1   ; la otra esquina
	add a,h			;55b3
	ld h,a			;55b4
	push de			;55b5
	call a_letras		;55b6   ; HL en puntos -> en letras
	call letra_en		;55b9   ; la letra de la copia de la pantalla en la fila L y la columna H
	pop de			;55bc
	cp 0f2h		;55bd
	jp z,L_5623		;55bf   ; suelo libre
	cp 0f3h		;55c2
	jp z,L_5623		;55c4
	jp L_55F7		;55c7
L_55CA:
	push de			;55ca
	push hl			;55cb
	call a_letras		;55cc   ; HL en puntos -> en letras
	call letra_en		;55cf   ; la letra de la copia de la pantalla en la fila L y la columna H
	pop hl			;55d2
	pop de			;55d3
	cp 0f2h		;55d4
	jp z,L_55E1		;55d6   ; suelo libre
	cp 0f3h		;55d9
	jp z,L_55E1		;55db
	jp L_55F7		;55de
L_55E1:
	ld a,008h		;55e1   ; la otra esquina
	add a,l			;55e3
	ld l,a			;55e4
	push de			;55e5
	call a_letras		;55e6   ; HL en puntos -> en letras
	call letra_en		;55e9   ; la letra de la copia de la pantalla en la fila L y la columna H
	pop de			;55ec
	cp 0f2h		;55ed
	jp z,L_5623		;55ef   ; suelo libre
	cp 0f3h		;55f2
	jp z,L_5623		;55f4
L_55F7:
	call azar		;55f7   ; otra direccion al azar
	ld a,h			;55fa
	and 003h		;55fb   ; un numero al azar
	ld iy,05662h		;55fd   ; su dibujo
	ld c,a			;5601
	ld b,000h		;5602
	add iy,bc		;5604
	ld b,(iy+000h)		;5606
	ld (ix+003h),b		;5609   ; dibujo
	add a,a			;560c
	ld iy,0565ah		;560d   ; y sus pasos
	ld c,a			;5611
	ld b,000h		;5612
	add iy,bc		;5614
	dec de			;5616
	ld a,(iy+000h)		;5617
	ld (de),a			;561a
	inc de			;561b
	ld a,(iy+001h)		;561c
	ld (de),a			;561f
	jp L_5646		;5620
L_5623:
	dec de			;5623   ; anda
	ld a,(de)			;5624
	add a,(ix+001h)		;5625   ; Y
	ld (ix+001h),a		;5628   ; Y
	inc de			;562b
	ld a,(de)			;562c
	add a,(ix+002h)		;562d   ; X
	ld (ix+002h),a		;5630   ; X
	ld iy,0e31eh		;5633   ; (velocidades de los ratones)
	bit 3,(iy+008h)		;5637
	jp z,L_5646		;563b
	ld a,(ix+003h)		;563e   ; dibujo
	xor 004h		;5641   ; mueve las patas
	ld (ix+003h),a		;5643   ; dibujo
L_5646:
	ld bc,00005h		;5646
	add ix,bc		;5649
	inc de			;564b
	pop af			;564c
	dec a			;564d
	jp nz,L_5562		;564e
	ld hl,0e326h		;5651   ; (contador de los ratones)
	bit 3,(hl)		;5654
	ret z			;5656
	ld (hl),000h		;5657
	ret			;5659

; ----------------------------------------------------------------------
; DATOS pasos_raton: las cuatro direcciones del raton (Y, X)
;   0x565a..0x5662  (8 bytes)
DATA_pasos_raton:
	defb 000h,002h	; 565a
	defb 002h,000h	; 565c
	defb 000h,0feh	; 565e
	defb 0feh,000h	; 5660

; ----------------------------------------------------------------------
; DATOS dibujos_raton: y su dibujo
;   0x5662..0x5666  (4 bytes)
DATA_dibujos_raton:
	defb 018h,020h,028h,010h	; 5662

; ======================================================================
; CODIGO 0x5666..0x5851  (491 bytes)
; ======================================================================


mueve_calavera:		; La calavera persigue al chico; solo se ve si esta cerca o con las gafas
	cp 001h		;5666
	jp nz,L_5676		;5668
	ld (hl),002h		;566b
	xor a			;566d
	ld (0e339h),a		;566e   ; apunta contador de la calavera
	ld a,00eh		;5671   ; la aguanta: 15 golpes de 1
	ld (0e33ah),a		;5673   ; apunta aguante de la calavera
L_5676:
	ld hl,0e339h		;5676   ; (contador de la calavera)
	inc (hl)			;5679   ; solo se mueve una de cada dos vueltas
	bit 0,(hl)		;567a
	ret z			;567c
	ld ix,0dafbh		;567d   ; (Y del chico)
	ld iy,(0c06bh)		;5681   ; sprites de la calavera
	ld a,(hl)			;5685
	cp 007h		;5686   ; cada siete, otro dibujo
	call z,calavera_anima		;5688   ; cambia de dibujo
	ld a,(0c0afh)		;568b   ; lleva las gafas: se ve lo invisible
	or a			;568e
	call z,calavera_invisible		;568f   ; color 0: no se ve
	call nz,calavera_visible		;5692   ; se ve
	ld l,(ix+000h)		;5695
	ld h,(ix+001h)		;5698   ; Y
	ld e,(iy+001h)		;569b   ; Y
	ld d,(iy+002h)		;569e   ; X
	ld a,l			;56a1
	cp e			;56a2
	jp z,L_56E9		;56a3
	jp nc,L_56EE		;56a6
	jp L_56F3		;56a9
L_56AC:
	ld a,h			;56ac
	cp d			;56ad
	jp z,L_56F8		;56ae
	jp nc,L_56FD		;56b1
	jp L_5702		;56b4
L_56B7:
	ld a,l			;56b7   ; un punto hacia el chico
	add a,(iy+001h)		;56b8   ; Y
	ld (iy+001h),a		;56bb   ; Y
	ld (iy+006h),a		;56be   ; Y del segundo sprite
	ld a,h			;56c1
	add a,(iy+002h)		;56c2   ; X
	ld (iy+002h),a		;56c5   ; X
	ld (iy+007h),a		;56c8   ; X del segundo
	ld a,(ix+000h)		;56cb
	sub (iy+001h)		;56ce   ; que lejos esta
	call c,niega_a		;56d1   ; cambia el signo de A
	ld l,a			;56d4
	ld a,(ix+001h)		;56d5   ; Y
	sub (iy+002h)		;56d8   ; X
	call c,niega_a		;56db   ; cambia el signo de A
	ld h,a			;56de
	cp l			;56df
	jp c,L_5719		;56e0
L_56E3:
	cp 020h		;56e3   ; a menos de 32 puntos se ve
	call c,calavera_visible		;56e5   ; se ve
	ret			;56e8
L_56E9:
	ld l,000h		;56e9
	jp L_56AC		;56eb   ; otra vuelta
L_56EE:
	ld l,001h		;56ee
	jp L_56AC		;56f0   ; otra vuelta
L_56F3:
	ld l,0ffh		;56f3
	jp L_56AC		;56f5   ; otra vuelta
L_56F8:
	ld h,000h		;56f8
	jp L_56B7		;56fa   ; otra vuelta
L_56FD:
	ld h,001h		;56fd
	jp L_56B7		;56ff   ; otra vuelta
L_5702:
	ld h,0ffh		;5702
	jp L_56B7		;5704   ; otra vuelta
calavera_invisible:		; Color 0: no se ve
	ld (iy+004h),000h		;5707   ; color
	ld (iy+009h),000h		;570b   ; color del segundo
	ret			;570f
calavera_visible:		; Se ve
	ld (iy+004h),00eh		;5710   ; color
	ld (iy+009h),001h		;5714   ; color del segundo
	ret			;5718
L_5719:
	ld a,l			;5719
	jp L_56E3		;571a   ; otra vuelta
calavera_anima:		; Cambia de dibujo
	ld (hl),000h		;571d
	ld a,(iy+003h)		;571f   ; dibujo
	xor 018h		;5722
	ld (iy+003h),a		;5724   ; dibujo
	ld a,(iy+008h)		;5727   ; dibujo del segundo
	xor 018h		;572a
	ld (iy+008h),a		;572c   ; dibujo del segundo
	ret			;572f
niega_a:		; Cambia el signo de A
	neg		;5730
	ret			;5732
mueve_esqueleto:		; El esqueleto con alas da vueltas y suelta murcielagos
	cp 001h		;5733   ; la primera vez
	jp nz,L_574C		;5735
	push hl			;5738
	ld hl,05851h		;5739
	ld de,0e329h		;573c   ; (la vuelta del esqueleto, coseno)
	ld bc,0000fh		;573f   ; 15 bytes
	ldir		;5742
	ld a,031h		;5744   ; 50 golpes de 1
	ld (0e338h),a		;5746   ; apunta aguante del esqueleto
	pop hl			;5749
	ld (hl),002h		;574a
L_574C:
	ld ix,(0c06fh)		;574c   ; sprites del esqueleto
	ld a,(0e32ah)		;5750   ; la vuelta del esqueleto, seno
	sra a		;5753   ; un seno y un coseno con sumas y restas: da vueltas en circulo
	sra a		;5755
	sra a		;5757
	sra a		;5759
	ld b,a			;575b
	ld a,(0e329h)		;575c   ; la vuelta del esqueleto, coseno
	sub b			;575f
	ld (0e329h),a		;5760   ; apunta la vuelta del esqueleto, coseno
	sra a		;5763
	sra a		;5765
	sra a		;5767
	sra a		;5769
	ld b,a			;576b
	ld a,(0e32ah)		;576c   ; la vuelta del esqueleto, seno
	add a,b			;576f
	ld (0e32ah),a		;5770   ; apunta la vuelta del esqueleto, seno
	ld a,(0e329h)		;5773   ; la vuelta del esqueleto, coseno
	add a,05ah		;5776   ; el centro, X
	ld (ix+002h),a		;5778   ; X
	ld (ix+007h),a		;577b   ; X del segundo
	ld a,(0e32ah)		;577e   ; la vuelta del esqueleto, seno
	add a,050h		;5781   ; el centro, Y
	ld (ix+001h),a		;5783   ; Y
	ld (ix+006h),a		;5786   ; Y del segundo sprite
	ld hl,0e32bh		;5789   ; (contador del aleteo)
	inc (hl)			;578c
	bit 3,(hl)		;578d   ; aletea
	jp z,L_57A6		;578f
	ld a,(ix+003h)		;5792   ; dibujo
	xor 078h		;5795
	ld (ix+003h),a		;5797   ; dibujo
	ld a,(ix+008h)		;579a   ; dibujo del segundo
	xor 078h		;579d
	ld (ix+008h),a		;579f   ; dibujo del segundo
	xor a			;57a2
	ld (0e32bh),a		;57a3   ; apunta contador del aleteo
L_57A6:
	ld iy,(0c09fh)		;57a6   ; sprites de los murcielagos del esqueleto
	call azar		;57aa   ; numero al azar en HL
	ld a,h			;57ad
	and 03fh		;57ae   ; una de cada 64 vueltas suelta un murcielago
	jp nz,L_57D2		;57b0
	ld b,004h		;57b3
L_57B5:
	ld a,(iy+001h)		;57b5   ; busca uno libre
	cp 0d1h		;57b8   ; esta fuera de la pantalla?
	jp z,L_57C5		;57ba   ; lo esta
	ld de,00005h		;57bd   ; el sprite siguiente
	add iy,de		;57c0
	djnz L_57B5		;57c2   ; 4 veces
	ret			;57c4
L_57C5:
	ld a,(ix+001h)		;57c5   ; sale de donde esta el
	ld (iy+001h),a		;57c8   ; Y
	ld a,(ix+002h)		;57cb   ; X
	ld (iy+002h),a		;57ce   ; X
	ret			;57d1
L_57D2:
	ld b,004h		;57d2
	ld ix,0e32ch		;57d4   ; (velocidades de las crias)
L_57D8:
	ld a,(iy+001h)		;57d8   ; Y
	cp 0d1h		;57db   ; esta fuera de la pantalla?
	push bc			;57dd
	call nz,mueve_cria		;57de   ; un murcielago de los suyos
	pop bc			;57e1
	ld de,00005h		;57e2   ; el sprite siguiente
	add iy,de		;57e5
	inc ix		;57e7
	inc ix		;57e9
	inc ix		;57eb
	djnz L_57D8		;57ed   ; 4 veces
	ret			;57ef
mueve_cria:		; Un murcielago de los suyos
	ld a,(iy+001h)		;57f0   ; Y
	add a,(ix+000h)		;57f3
	cp 008h		;57f6   ; arriba
	jp c,L_583A		;57f8
	cp 0a8h		;57fb   ; abajo
	jp nc,L_583A		;57fd
	ld a,(iy+002h)		;5800   ; X
	add a,(ix+001h)		;5803   ; Y
	cp 010h		;5806   ; izquierda
	jp c,L_583A		;5808
	cp 0b0h		;580b   ; derecha
	jp nc,L_583A		;580d
	ld a,(ix+000h)		;5810   ; avanza
	add a,(iy+001h)		;5813   ; Y
	ld (iy+001h),a		;5816   ; Y
	ld a,(ix+001h)		;5819   ; Y
	add a,(iy+002h)		;581c   ; X
	ld (iy+002h),a		;581f   ; X
	inc (ix+002h)		;5822   ; X
	bit 2,(ix+002h)		;5825   ; X
	jp nz,L_582D		;5829
	ret			;582c
L_582D:
	ld a,(iy+003h)		;582d   ; dibujo
	xor 004h		;5830
	ld (iy+003h),a		;5832   ; dibujo
	ld (ix+002h),000h		;5835   ; X
	ret			;5839
L_583A:
	call azar		;583a   ; otra de las dieciseis direcciones
	ld a,h			;583d
	ld d,000h		;583e
	and 01eh		;5840
	ld e,a			;5842
	ld hl,05860h		;5843
	add hl,de			;5846
	ld a,(hl)			;5847
	ld (ix+000h),a		;5848
	inc hl			;584b
	ld a,(hl)			;584c
	ld (ix+001h),a		;584d   ; Y
	ret			;5850

; ----------------------------------------------------------------------
; DATOS ini_esqueleto: los valores iniciales de 0xE329
;   0x5851..0x5860  (15 bytes)
DATA_ini_esqueleto:
	defb 040h,000h,000h,0feh,0feh,000h,002h,0feh,000h,0feh,002h,000h,002h,002h,000h	; 5851  @..............

; ----------------------------------------------------------------------
; DATOS pasos_cria: las dieciseis velocidades de los murcielagos que suelta el
;   esqueleto
;   0x5860..0x5880  (32 bytes)
DATA_pasos_cria:
	defb 002h,001h	; 5860
	defb 001h,002h	; 5862
	defb 002h,0ffh	; 5864
	defb 001h,0feh	; 5866
	defb 0feh,001h	; 5868
	defb 0ffh,002h	; 586a
	defb 0feh,0ffh	; 586c
	defb 0ffh,0feh	; 586e
	defb 002h,002h	; 5870
	defb 002h,0feh	; 5872
	defb 0feh,002h	; 5874
	defb 0feh,0feh	; 5876
	defb 002h,000h	; 5878
	defb 0feh,000h	; 587a
	defb 000h,002h	; 587c
	defb 000h,0feh	; 587e

; ======================================================================
; CODIGO 0x5880..0x5a54  (468 bytes)
; ======================================================================


mueve_tijeras:		; El que tira tijeras: tres a la vez cuando esta en linea con el chico
	cp 001h		;5880   ; la primera vez
	jp nz,L_5899		;5882
	push hl			;5885
	ld hl,05a54h		;5886
	ld de,0e33bh		;5889   ; (altura del salto)
	ld bc,0000bh		;588c   ; 11 bytes
	ldir		;588f
	ld a,00eh		;5891   ; 15 golpes de 1
	ld (0e346h),a		;5893   ; apunta aguante del de las tijeras
	pop hl			;5896
	ld (hl),002h		;5897
L_5899:
	ld ix,(0c073h)		;5899   ; sprites del de las tijeras
	ld hl,(0e33bh)		;589d   ; la altura
	ld de,(0e33dh)		;58a0   ; la velocidad
	add hl,de			;58a4
	ld (0e33bh),hl		;58a5   ; apunta altura del salto
	ld a,h			;58a8
	add a,(ix+002h)		;58a9   ; X
	ld (ix+002h),a		;58ac   ; X
	ld (ix+007h),a		;58af   ; X del segundo
	cp 060h		;58b2   ; pasado el centro, frena
	jp nc,L_59FA		;58b4
	jp L_5A02		;58b7
L_58BA:
	ld a,(0e33fh)		;58ba   ; el paso de lado
	add a,(ix+001h)		;58bd   ; Y
	ld (ix+001h),a		;58c0   ; Y
	ld (ix+006h),a		;58c3   ; Y del segundo sprite
	cp 0a0h		;58c6
	jp nc,L_5A16		;58c8
	cp 010h		;58cb
	jp c,L_5A16		;58cd
	and 007h		;58d0   ; cada ocho puntos, otro dibujo
	jp nz,L_58E5		;58d2
	ld a,(ix+003h)		;58d5   ; dibujo
	xor 018h		;58d8
	ld (ix+003h),a		;58da   ; dibujo
	ld a,(ix+008h)		;58dd   ; dibujo del segundo
	xor 018h		;58e0
	ld (ix+008h),a		;58e2   ; dibujo del segundo
L_58E5:
	ld iy,0dafbh		;58e5   ; (Y del chico)
	ld ix,(0c0a3h)		;58e9   ; sprites de las tijeras
	ld a,(ix+001h)		;58ed   ; Y
	and (ix+006h)		;58f0   ; quedan tijeras en el aire?
	and (ix+00bh)		;58f3   ; Y del tercero
	cp 0d1h		;58f6   ; esta fuera de la pantalla?
	jp nz,L_5982		;58f8   ; no: esta a la vista
	ld ix,(0c073h)		;58fb   ; sprites del de las tijeras
	ld a,(ix+001h)		;58ff   ; Y
	and 0fch		;5902
	ld b,a			;5904
	ld a,(iy+000h)		;5905   ; Y del chico
	and 0fch		;5908   ; en linea con el chico, a cuatro puntos
	cp b			;590a
	jp z,L_5950		;590b
	ld a,(ix+002h)		;590e   ; X
	and 0fch		;5911
	ld b,a			;5913
	ld a,(iy+001h)		;5914   ; X del chico
	and 0fch		;5917
	cp b			;5919
	jp z,tira_tijeras_v		;591a   ; las lanza en vertical
	ret			;591d
tira_tijeras_v:		; Las lanza en vertical
	call tijeras_en_mano		;591e   ; las pone donde esta el que las tira
	ld b,000h		;5921
	ld a,(0dafbh)		;5923   ; Y del chico
	cp (ix+001h)		;5926   ; Y
	ld a,0fdh		;5929   ; hacia el
	ld c,058h		;592b
	jp c,L_5934		;592d
	ld a,003h		;5930
	ld c,060h		;5932
L_5934:
	ld (iy+000h),a		;5934   ; la primera, Y
	ld (iy+001h),b		;5937   ; la primera, X
	ld (iy+002h),a		;593a   ; la segunda, Y
	ld (iy+003h),b		;593d   ; la segunda, X
	ld (iy+004h),a		;5940   ; la tercera, Y
	ld (iy+005h),b		;5943   ; la tercera, X
	ld (ix+003h),c		;5946   ; dibujo
	ld (ix+008h),c		;5949   ; dibujo del segundo
	ld (ix+00dh),c		;594c   ; la ropa del chico
	ret			;594f
L_5950:
	call tijeras_en_mano		;5950   ; las pone donde esta el que las tira
	ld b,000h		;5953
	ld a,(0dafch)		;5955   ; X del chico
	cp (ix+002h)		;5958   ; X
	ld a,0fdh		;595b   ; hacia el
	ld c,064h		;595d
	jp c,L_5966		;595f
	ld a,003h		;5962
	ld c,05ch		;5964
L_5966:
	ld (iy+000h),b		;5966   ; la primera, Y
	ld (iy+001h),a		;5969   ; la primera, X
	ld (iy+002h),b		;596c   ; la segunda, Y
	ld (iy+003h),a		;596f   ; la segunda, X
	ld (iy+004h),b		;5972   ; la tercera, Y
	ld (iy+005h),a		;5975   ; la tercera, X
	ld (ix+003h),c		;5978   ; dibujo
	ld (ix+008h),c		;597b   ; dibujo del segundo
	ld (ix+00dh),c		;597e   ; la ropa del chico
	ret			;5981
L_5982:
	ld ix,(0c0a3h)		;5982   ; sprites de las tijeras
	ld iy,0e340h		;5986   ; (velocidades de las tijeras)
	ld de,00005h		;598a   ; el sprite siguiente
	ld b,003h		;598d
	call azar		;598f   ; numero al azar en HL
	ld a,h			;5992
	and 00fh		;5993   ; de vez en cuando, el abanico
	or a			;5995
	jp z,L_5A21		;5996
L_5999:
	ld a,(iy+000h)		;5999   ; velocidad de la tijera, Y
	add a,(ix+001h)		;599c   ; Y
	ld (ix+001h),a		;599f   ; Y
	ld a,(iy+001h)		;59a2   ; velocidad de la tijera, X
	add a,(ix+002h)		;59a5   ; X
	ld (ix+002h),a		;59a8   ; X
	ld a,(ix+001h)		;59ab   ; Y
	cp 010h		;59ae
	jp c,L_59CE		;59b0   ; Y menor de 16
	cp 0a0h		;59b3
	jp nc,L_59CE		;59b5
	ld a,(ix+002h)		;59b8   ; X
	cp 018h		;59bb
	jp c,L_59CE		;59bd   ; X menor de 24
	cp 0a8h		;59c0
	jp nc,L_59CE		;59c2
L_59C5:
	add ix,de		;59c5
	inc iy		;59c7
	inc iy		;59c9
	djnz L_5999		;59cb   ; 3 veces
	ret			;59cd
L_59CE:
	ld (ix+001h),0d1h		;59ce   ; fuera de la pantalla
	jp L_59C5		;59d2   ; otra vuelta
tijeras_en_mano:		; Las pone donde esta el que las tira
	ld ix,(0c0a3h)		;59d5   ; sprites de las tijeras
	ld iy,(0c073h)		;59d9   ; sprites del de las tijeras
	ld a,(iy+001h)		;59dd   ; Y
	ld (ix+001h),a		;59e0   ; Y
	ld (ix+006h),a		;59e3   ; Y del segundo sprite
	ld (ix+00bh),a		;59e6   ; Y del tercero
	ld a,(iy+002h)		;59e9   ; X
	ld (ix+002h),a		;59ec   ; X
	ld (ix+007h),a		;59ef   ; X del segundo
	ld (ix+00ch),a		;59f2   ; X del tercero
	ld iy,0e340h		;59f5   ; (velocidades de las tijeras)
	ret			;59f9
L_59FA:
	bit 7,d		;59fa
	jp z,L_5A0A		;59fc
	jp L_58BA		;59ff
L_5A02:
	bit 7,d		;5a02
	jp nz,L_5A0A		;5a04
	jp L_58BA		;5a07
L_5A0A:
	ld hl,00000h		;5a0a   ; al pasar el centro cambia el signo
	or a			;5a0d
	sbc hl,de		;5a0e
	ld (0e33dh),hl		;5a10   ; apunta velocidad del salto
	jp L_58BA		;5a13
L_5A16:
	ld a,(0e33fh)		;5a16   ; rebota en la pared
	neg		;5a19
	ld (0e33fh),a		;5a1b   ; apunta paso de lado
	jp L_58E5		;5a1e
L_5A21:
	ld a,(iy+002h)		;5a21   ; velocidad de la segunda, Y
	or a			;5a24
	call z,abre_tijeras_1		;5a25   ; abre el abanico
	ld a,(iy+003h)		;5a28   ; velocidad de la segunda, X
	or a			;5a2b
	call z,abre_tijeras_2		;5a2c   ; idem
	ld a,(iy+004h)		;5a2f   ; velocidad de la tercera, Y
	or a			;5a32
	call z,abre_tijeras_3		;5a33   ; idem
	ld a,(iy+005h)		;5a36   ; velocidad de la tercera, X
	or a			;5a39
	call z,abre_tijeras_4		;5a3a   ; idem
	jp L_5999		;5a3d   ; otra vuelta
abre_tijeras_1:		; Abre el abanico: una tijera se desvia
	ld (iy+002h),001h		;5a40   ; velocidad de la segunda, Y
	ret			;5a44
abre_tijeras_2:		; Idem
	ld (iy+003h),001h		;5a45   ; velocidad de la segunda, X
	ret			;5a49
abre_tijeras_3:		; Idem
	ld (iy+004h),0ffh		;5a4a   ; velocidad de la tercera, Y
	ret			;5a4e
abre_tijeras_4:		; Idem
	ld (iy+005h),0ffh		;5a4f   ; velocidad de la tercera, X
	ret			;5a53

; ----------------------------------------------------------------------
; DATOS ini_tijeras: los valores iniciales de 0xE33B
;   0x5a54..0x5a5f  (11 bytes)
DATA_ini_tijeras:
	defb 000h,000h,010h,000h,001h,000h,000h,000h,000h,000h,000h	; 5a54  ...........

; ======================================================================
; CODIGO 0x5a5f..0x5c5f  (512 bytes)
; ======================================================================


mueve_hacha:		; El del hacha: la lanza y vuelve a su mano
	cp 001h		;5a5f   ; la primera vez
	jp nz,L_5A78		;5a61
	push hl			;5a64
	ld hl,05c5fh		;5a65
	ld de,0e347h		;5a68   ; (altura del salto)
	ld bc,00008h		;5a6b   ; 8 bytes
	ldir		;5a6e
	ld a,00eh		;5a70   ; 15 golpes de 1
	ld (0e34fh),a		;5a72   ; apunta aguante del del hacha
	pop hl			;5a75
	ld (hl),002h		;5a76
L_5A78:
	ld ix,(0c077h)		;5a78   ; sprites del del hacha
	ld hl,(0e347h)		;5a7c   ; altura del salto
	ld de,(0e349h)		;5a7f   ; velocidad del salto
	add hl,de			;5a83
	ld (0e347h),hl		;5a84   ; apunta altura del salto
	ld a,h			;5a87
	add a,(ix+001h)		;5a88   ; Y
	ld (ix+001h),a		;5a8b   ; Y
	ld (ix+006h),a		;5a8e   ; Y del segundo sprite
	cp 058h		;5a91
	jp nc,L_5BE0		;5a93
	jp L_5BE8		;5a96
L_5A99:
	ld a,(0e34bh)		;5a99   ; paso de lado
	add a,(ix+002h)		;5a9c   ; X
	ld (ix+002h),a		;5a9f   ; X
	ld (ix+007h),a		;5aa2   ; X del segundo
	cp 0a8h		;5aa5
	jp nc,L_5BFC		;5aa7
	cp 018h		;5aaa
	jp c,L_5BFC		;5aac
	and 007h		;5aaf
	jp nz,L_5AC4		;5ab1
	ld a,(ix+003h)		;5ab4   ; dibujo
	xor 018h		;5ab7
	ld (ix+003h),a		;5ab9   ; dibujo
	ld a,(ix+008h)		;5abc   ; dibujo del segundo
	xor 018h		;5abf
	ld (ix+008h),a		;5ac1   ; dibujo del segundo
L_5AC4:
	ld iy,0dafbh		;5ac4   ; (Y del chico)
	ld ix,(0c0a1h)		;5ac8   ; sprite del hacha
	ld a,(ix+001h)		;5acc   ; Y
	cp 0d1h		;5acf   ; esta fuera de la pantalla?
	jp nz,L_5B29		;5ad1   ; no: esta a la vista
	ld ix,(0c077h)		;5ad4   ; sprites del del hacha
	ld a,(ix+001h)		;5ad8   ; Y
	and 0fch		;5adb   ; en linea con el chico, a cuatro puntos
	ld b,a			;5add
	ld a,(iy+000h)		;5ade   ; Y del chico
	and 0fch		;5ae1
	cp b			;5ae3
	jp z,L_5B10		;5ae4
	ld a,(ix+002h)		;5ae7   ; X
	and 0fch		;5aea
	ld b,a			;5aec
	ld a,(iy+001h)		;5aed   ; X del chico
	and 0fch		;5af0
	cp b			;5af2
	jp z,L_5AF7		;5af3
	ret			;5af6
L_5AF7:
	call hacha_en_mano		;5af7   ; la pone donde esta el que la tira
	ld b,000h		;5afa
	ld a,(0dafbh)		;5afc   ; Y del chico
	cp (ix+001h)		;5aff   ; Y
	ld a,0feh		;5b02
	jp c,L_5B09		;5b04
	ld a,002h		;5b07
L_5B09:
	ld (iy+000h),a		;5b09   ; Y del chico
	ld (iy+001h),b		;5b0c   ; X del chico
	ret			;5b0f
L_5B10:
	call hacha_en_mano		;5b10   ; la pone donde esta el que la tira
	ld b,000h		;5b13
	ld a,(0dafch)		;5b15   ; X del chico
	cp (ix+002h)		;5b18   ; X
	ld a,0feh		;5b1b
	jp c,L_5B22		;5b1d
	ld a,002h		;5b20
L_5B22:
	ld (iy+000h),b		;5b22   ; Y del chico
	ld (iy+001h),a		;5b25   ; X del chico
	ret			;5b28
L_5B29:
	ld ix,(0c0a1h)		;5b29   ; sprite del hacha
	ld iy,0e34ch		;5b2d   ; (velocidad del hacha, Y)
	ld a,(iy+000h)		;5b31   ; velocidad del hacha, Y
	or a			;5b34
	jp z,L_5B8E		;5b35
	add a,(ix+001h)		;5b38   ; Y
	ld (ix+001h),a		;5b3b   ; Y
L_5B3E:
	ld a,(iy+001h)		;5b3e   ; velocidad del hacha, X
	or a			;5b41
	jp z,L_5B9E		;5b42
	add a,(ix+002h)		;5b45   ; X
	ld (ix+002h),a		;5b48   ; X
L_5B4B:
	ld iy,(0c077h)		;5b4b   ; sprites del del hacha
	ld a,(iy+002h)		;5b4f   ; X
	and 003h		;5b52
	jp nz,L_5B66		;5b54
	ld a,(ix+003h)		;5b57   ; gira al volar
	add a,004h		;5b5a
	cp 068h		;5b5c
	jp nz,L_5B63		;5b5e
	ld a,058h		;5b61
L_5B63:
	ld (ix+003h),a		;5b63   ; dibujo
L_5B66:
	ld a,(0e34eh)		;5b66   ; ya vuelve?
	or a			;5b69
	jp z,L_5C07		;5b6a   ; si es 0
	ld a,(ix+001h)		;5b6d   ; Y
	and 0fch		;5b70   ; ha llegado a su mano?
	ld b,a			;5b72
	ld a,(iy+001h)		;5b73   ; Y
	and 0fch		;5b76
	cp b			;5b78
	jp nz,L_5C07		;5b79
	ld a,(ix+002h)		;5b7c   ; X
	and 0fch		;5b7f
	ld b,a			;5b81
	ld a,(iy+002h)		;5b82   ; X
	and 0fch		;5b85
	cp b			;5b87
	jp nz,L_5C07		;5b88
	jp L_5BBE		;5b8b
L_5B8E:
	ld a,(ix+002h)		;5b8e   ; X
	cp 018h		;5b91
	jp c,L_5BAE		;5b93   ; X menor de 24
	cp 0a8h		;5b96
	jp nc,L_5BAE		;5b98
	jp L_5B3E		;5b9b   ; otra vuelta
L_5B9E:
	ld a,(ix+001h)		;5b9e   ; Y
	cp 010h		;5ba1
	jp c,L_5BB6		;5ba3   ; Y menor de 16
	cp 098h		;5ba6
	jp nc,L_5BB6		;5ba8
	jp L_5B4B		;5bab   ; otra vuelta
L_5BAE:
	ld a,001h		;5bae
	ld (0e34eh),a		;5bb0   ; apunta el hacha vuelve
	jp L_5B3E		;5bb3   ; otra vuelta
L_5BB6:
	ld a,001h		;5bb6
	ld (0e34eh),a		;5bb8   ; apunta el hacha vuelve
	jp L_5B4B		;5bbb   ; otra vuelta
L_5BBE:
	ld (ix+001h),0d1h		;5bbe   ; fuera de la pantalla
	ret			;5bc2
hacha_en_mano:		; La pone donde esta el que la tira
	ld ix,(0c0a1h)		;5bc3   ; sprite del hacha
	ld iy,(0c077h)		;5bc7   ; sprites del del hacha
	ld a,(iy+001h)		;5bcb   ; Y
	ld (ix+001h),a		;5bce   ; Y
	ld a,(iy+002h)		;5bd1   ; X
	ld (ix+002h),a		;5bd4   ; X
	ld iy,0e34ch		;5bd7   ; (velocidad del hacha, Y)
	xor a			;5bdb
	ld (iy+002h),a		;5bdc
	ret			;5bdf
L_5BE0:
	bit 7,d		;5be0
	jp z,L_5BF0		;5be2
	jp L_5A99		;5be5
L_5BE8:
	bit 7,d		;5be8
	jp nz,L_5BF0		;5bea
	jp L_5A99		;5bed
L_5BF0:
	ld hl,00000h		;5bf0
	or a			;5bf3
	sbc hl,de		;5bf4
	ld (0e349h),hl		;5bf6   ; apunta velocidad del salto
	jp L_5A99		;5bf9
L_5BFC:
	ld a,(0e34bh)		;5bfc   ; paso de lado
	neg		;5bff
	ld (0e34bh),a		;5c01   ; apunta paso de lado
	jp L_5AC4		;5c04
L_5C07:
	ld a,(0e34eh)		;5c07   ; el hacha vuelve
	or a			;5c0a
	ret z			;5c0b   ; si es 0
	ld ix,(0c077h)		;5c0c   ; sprites del del hacha
	ld iy,(0c0a1h)		;5c10   ; hacia el que la tiro
	ld hl,l5c27h		;5c14
	push hl			;5c17
	ld a,(iy+001h)		;5c18   ; Y
	cp (ix+001h)		;5c1b   ; Y
	jp z,L_5C3B		;5c1e
	jp c,L_5C41		;5c21
	jp nc,L_5C47		;5c24
L_5C27:
	ld hl,l5c3ah		;5c27
	push hl			;5c2a
	ld a,(iy+002h)		;5c2b   ; X
	cp (ix+002h)		;5c2e   ; X
	jp z,L_5C4D		;5c31
	jp c,L_5C53		;5c34
	jp nc,L_5C59		;5c37
L_5C3A:
	ret			;5c3a
L_5C3B:
	ld a,000h		;5c3b
	ld (0e34ch),a		;5c3d   ; apunta velocidad del hacha, Y
	ret			;5c40
L_5C41:
	ld a,002h		;5c41
	ld (0e34ch),a		;5c43   ; apunta velocidad del hacha, Y
	ret			;5c46
L_5C47:
	ld a,0feh		;5c47
	ld (0e34ch),a		;5c49   ; apunta velocidad del hacha, Y
	ret			;5c4c
L_5C4D:
	ld a,000h		;5c4d
	ld (0e34dh),a		;5c4f   ; apunta velocidad del hacha, X
	ret			;5c52
L_5C53:
	ld a,002h		;5c53
	ld (0e34dh),a		;5c55   ; apunta velocidad del hacha, X
	ret			;5c58
L_5C59:
	ld a,0feh		;5c59
	ld (0e34dh),a		;5c5b   ; apunta velocidad del hacha, X
	ret			;5c5e

; ----------------------------------------------------------------------
; DATOS ini_hacha: los valores iniciales de 0xE347
;   0x5c5f..0x5c67  (8 bytes)
DATA_ini_hacha:
	defb 000h,000h,008h,000h,001h,000h,000h,000h	; 5c5f  ........

; ======================================================================
; CODIGO 0x5c67..0x5dc3  (348 bytes)
; ======================================================================


mueve_marlin:		; El pez espada de la pared: no se mueve, colea
	cp 001h		;5c67
	jp nz,L_5C73		;5c69
	ld (hl),002h		;5c6c
	ld a,027h		;5c6e   ; 40 golpes de 1
	ld (0e328h),a		;5c70   ; apunta aguante del pez espada
L_5C73:
	ld hl,0e327h		;5c73   ; colea cada ocho vueltas
	inc (hl)			;5c76
	bit 3,(hl)		;5c77
	ld ix,(0c07bh)		;5c79   ; sprites del pez espada
	jp z,L_5C91		;5c7d
	ld (ix+003h),038h		;5c80   ; dibujo
	ld (ix+008h),03ch		;5c84   ; dibujo del segundo
	ld (ix+00dh),040h		;5c88   ; la ropa del chico
	ld (ix+012h),044h		;5c8c   ; dibujo del cuarto
	ret			;5c90
L_5C91:
	ld (ix+003h),048h		;5c91   ; dibujo
	ld (ix+008h),04ch		;5c95   ; dibujo del segundo
	ld (ix+00dh),050h		;5c99   ; la ropa del chico
	ld (ix+012h),054h		;5c9d   ; dibujo del cuarto
	ret			;5ca1
mueve_escorpiones:		; Cuatro escorpiones: a ratos quietos, a ratos andando al azar
	cp 001h		;5ca2
	jp nz,L_5CC2		;5ca4
	ld (hl),002h		;5ca7
	ld hl,05dc3h		;5ca9
	ld de,0e350h		;5cac   ; (pasos y tiempos de los escorpiones)
	ld bc,0000ch		;5caf   ; 12 bytes
	ldir		;5cb2
	ld a,009h		;5cb4   ; 10 golpes de 1 cada uno
	ld (0e35ch),a		;5cb6   ; apunta aguante de los escorpiones
	ld (0e35dh),a		;5cb9   ; apunta aguante de los escorpiones
	ld (0e35eh),a		;5cbc   ; apunta aguante de los escorpiones
	ld (0e35fh),a		;5cbf   ; apunta aguante de los escorpiones
L_5CC2:
	ld ix,(0c07fh)		;5cc2   ; sprites de los escorpiones
	ld iy,0e350h		;5cc6   ; (pasos y tiempos de los escorpiones)
	ld a,004h		;5cca   ; cuatro
L_5CCC:
	push af			;5ccc
	dec (iy+002h)		;5ccd   ; se acabo el paseo?
	jp z,L_5D74		;5cd0
	ld a,(ix+001h)		;5cd3   ; a donde va
	add a,(iy+000h)		;5cd6   ; paso en Y
	ld l,a			;5cd9
	ld a,(ix+002h)		;5cda   ; X
	add a,(iy+001h)		;5cdd   ; paso en X
	ld h,a			;5ce0
	push hl			;5ce1
	call a_letras		;5ce2   ; las cuatro esquinas tienen que ser suelo libre
	call letra_en		;5ce5   ; la letra de la copia de la pantalla en la fila L y la columna H
	pop hl			;5ce8
	cp 0f2h		;5ce9
	jp z,L_5CF3		;5ceb   ; suelo libre
	cp 0f3h		;5cee
	jp nz,L_5DAE		;5cf0
L_5CF3:
	ld a,00fh		;5cf3
	add a,h			;5cf5
	ld h,a			;5cf6
	push hl			;5cf7
	call a_letras		;5cf8   ; HL en puntos -> en letras
	call letra_en		;5cfb   ; la letra de la copia de la pantalla en la fila L y la columna H
	pop hl			;5cfe
	cp 0f2h		;5cff
	jp z,L_5D09		;5d01   ; suelo libre
	cp 0f3h		;5d04
	jp nz,L_5DAE		;5d06
L_5D09:
	ld a,00fh		;5d09
	add a,l			;5d0b
	ld l,a			;5d0c
	push hl			;5d0d
	call a_letras		;5d0e   ; HL en puntos -> en letras
	call letra_en		;5d11   ; la letra de la copia de la pantalla en la fila L y la columna H
	pop hl			;5d14
	cp 0f2h		;5d15
	jp z,L_5D1F		;5d17   ; suelo libre
	cp 0f3h		;5d1a
	jp nz,L_5DAE		;5d1c
L_5D1F:
	ld a,h			;5d1f
	sub 00fh		;5d20
	ld h,a			;5d22
	call a_letras		;5d23   ; HL en puntos -> en letras
	call letra_en		;5d26   ; la letra de la copia de la pantalla en la fila L y la columna H
	cp 0f2h		;5d29
	jp z,L_5D33		;5d2b   ; suelo libre
	cp 0f3h		;5d2e
	jp nz,L_5DAE		;5d30   ; no es suelo libre
L_5D33:
	ld a,(ix+002h)		;5d33   ; anda
	add a,(iy+001h)		;5d36   ; paso en X
	ld (ix+002h),a		;5d39   ; X
	ld (ix+007h),a		;5d3c   ; X del segundo
	ld a,(ix+001h)		;5d3f   ; Y
	add a,(iy+000h)		;5d42   ; paso en Y
	ld (ix+001h),a		;5d45   ; Y
	ld (ix+006h),a		;5d48   ; Y del segundo sprite
L_5D4B:
	ld a,(iy+002h)		;5d4b   ; vueltas que le quedan
	and 003h		;5d4e
	jp nz,L_5D63		;5d50
	ld a,(ix+003h)		;5d53   ; dibujo
	xor 008h		;5d56
	ld (ix+003h),a		;5d58   ; dibujo
	ld a,(ix+008h)		;5d5b   ; dibujo del segundo
	xor 008h		;5d5e
	ld (ix+008h),a		;5d60   ; dibujo del segundo
L_5D63:
	inc iy		;5d63
	inc iy		;5d65
	inc iy		;5d67
	ld de,0000ah		;5d69   ; el siguiente: dos sprites
	add ix,de		;5d6c
	pop af			;5d6e
	dec a			;5d6f
	jp nz,L_5CCC		;5d70
	ret			;5d73
L_5D74:
	call azar_menos1_2		;5d74   ; otra direccion al azar
	ld (iy+000h),a		;5d77   ; paso en Y
	call azar_menos1_2		;5d7a   ; un numero al azar de -2 a 2
	ld (iy+001h),a		;5d7d   ; paso en X
	ld a,(iy+000h)		;5d80   ; paso en Y
	or a			;5d83
	jp m,L_5D98		;5d84
	jp p,L_5DA3		;5d87
L_5D8A:
	call azar		;5d8a   ; y cuanto tiempo: de 16 a 79 vueltas
	ld a,h			;5d8d
	and 03fh		;5d8e   ; un numero al azar
	add a,010h		;5d90
	ld (iy+002h),a		;5d92   ; vueltas que le quedan
	jp L_5D63		;5d95   ; otra vuelta
L_5D98:
	ld (ix+003h),010h		;5d98   ; dibujo
	ld (ix+008h),014h		;5d9c   ; dibujo del segundo
	jp L_5D8A		;5da0   ; otra vuelta
L_5DA3:
	ld (ix+003h),020h		;5da3   ; dibujo
	ld (ix+008h),024h		;5da7   ; dibujo del segundo
	jp L_5D8A		;5dab   ; otra vuelta
L_5DAE:
	ld (iy+002h),001h		;5dae   ; da la vuelta
	jp L_5D4B		;5db2   ; otra vuelta
azar_menos1_2:		; Un numero al azar de -2 a 2
	call azar		;5db5   ; numero al azar en HL
	xor a			;5db8
	ld h,a			;5db9
	push hl			;5dba
	add hl,hl			;5dbb
	add hl,hl			;5dbc
	pop de			;5dbd
	add hl,de			;5dbe
	ld a,h			;5dbf
	dec a			;5dc0
	dec a			;5dc1
	ret			;5dc2

; ----------------------------------------------------------------------
; DATOS ini_escorpiones: los valores iniciales de 0xE350
;   0x5dc3..0x5dcf  (12 bytes)
DATA_ini_escorpiones:
	defb 000h,000h,001h	; 5dc3
	defb 000h,000h,001h	; 5dc6
	defb 000h,000h,001h	; 5dc9
	defb 000h,000h,001h	; 5dcc

; ======================================================================
; CODIGO 0x5dcf..0x5e74  (165 bytes)
; ======================================================================


mueve_arana:		; La arana va a por el chico; cuando le muerde, se vuelve al centro
	cp 001h		;5dcf
	jp nz,L_5DE6		;5dd1
	ld (hl),002h		;5dd4
	ld hl,05e74h		;5dd6
	ld de,0e360h		;5dd9   ; (la arana se retira)
	ld bc,00004h		;5ddc   ; 4 bytes
	ldir		;5ddf
	ld a,007h		;5de1   ; 8 golpes de 1
	ld (0e364h),a		;5de3   ; apunta aguante de la arana
L_5DE6:
	ld ix,(0c083h)		;5de6   ; sprites de la arana
	ld iy,0e360h		;5dea   ; (la arana se retira)
	inc (iy+001h)		;5dee   ; contador
	bit 0,(iy+001h)		;5df1   ; una de cada dos vueltas
	jp z,L_5E3C		;5df5
	ld a,(iy+000h)		;5df8   ; se retira
	or a			;5dfb
	ld hl,(0dafbh)		;5dfc   ; a por el chico
	jp z,L_5E05		;5dff
	ld hl,(05e78h)		;5e02   ; o de vuelta al centro
L_5E05:
	ld (0e362h),hl		;5e05   ; apunta a donde va la arana
	ld hl,l5e1bh		;5e08
	push hl			;5e0b
	ld a,(ix+001h)		;5e0c   ; Y
	cp (iy+002h)		;5e0f   ; meta, Y
	jp z,paso_0		;5e12   ; no se mueve
	jp c,paso_mas		;5e15   ; un punto adelante
	jp nz,paso_menos		;5e18   ; un punto atras
L_5E1B:
	add a,b			;5e1b
	ld (ix+001h),a		;5e1c   ; Y
	ld (ix+006h),a		;5e1f   ; Y del segundo sprite
	ld hl,l5e35h		;5e22
	push hl			;5e25
	ld a,(ix+002h)		;5e26   ; X
	cp (iy+003h)		;5e29   ; meta, X
	jp z,paso_0		;5e2c   ; no se mueve
	jp c,paso_mas		;5e2f   ; un punto adelante
	jp nc,paso_menos		;5e32   ; un punto atras
L_5E35:
	add a,b			;5e35
	ld (ix+002h),a		;5e36   ; X
	ld (ix+007h),a		;5e39   ; X del segundo
L_5E3C:
	ld a,(iy+001h)		;5e3c   ; mueve las patas
	and 007h		;5e3f
	jp nz,L_5E55		;5e41
	ld a,(ix+003h)		;5e44   ; dibujo
	xor 008h		;5e47
	ld (ix+003h),a		;5e49   ; dibujo
	ld a,(ix+008h)		;5e4c   ; dibujo del segundo
	xor 008h		;5e4f
	ld (ix+008h),a		;5e51   ; dibujo del segundo
	ret			;5e54
L_5E55:
	ld a,(ix+001h)		;5e55   ; ha llegado?
	cp (iy+002h)		;5e58   ; meta, Y
	ret nz			;5e5b
	ld a,(ix+002h)		;5e5c   ; X
	cp (iy+003h)		;5e5f   ; meta, X
	ret nz			;5e62
	ld a,(iy+000h)		;5e63   ; da la vuelta
	cpl			;5e66
	ld (iy+000h),a		;5e67   ; se retira
	ret			;5e6a
paso_0:		; No se mueve
	ld b,000h		;5e6b
	ret			;5e6d
paso_mas:		; Un punto adelante
	ld b,001h		;5e6e
	ret			;5e70
paso_menos:		; Un punto atras
	ld b,0ffh		;5e71
	ret			;5e73

; ----------------------------------------------------------------------
; DATOS ini_arana: los valores iniciales de 0xE360 y la esquina a la que se
;   retira (Y 0x68, X 0x70)
;   0x5e74..0x5e7a  (6 bytes)
DATA_ini_arana:
	defb 000h,000h,000h,000h	; 5e74
	defb 068h,070h	; 5e78

; ======================================================================
; CODIGO 0x5e7a..0x60a5  (555 bytes)
; ======================================================================


mueve_mano:		; La mano: va al hombro del chico y se le agarra
	ld ix,(0c087h)		;5e7a   ; sprite de la mano
	ld iy,0dafbh		;5e7e   ; (Y del chico)
	ld a,(ix+001h)		;5e82   ; Y
	cp 0d1h		;5e85   ; esta fuera de la pantalla?
	ret z			;5e87   ; agarrada, o con las gafas, se ve
	ld a,(0c0afh)		;5e88   ; lleva las gafas: se ve lo invisible
	or a			;5e8b
	jp nz,L_5E9D		;5e8c   ; si no es 0
	ld a,(0e36ah)		;5e8f   ; cuanto lleva agarrada la mano
	or a			;5e92
	jp nz,L_5E9D		;5e93   ; si no es 0
	ld (ix+004h),000h		;5e96   ; color
	jp L_5EA1		;5e9a
L_5E9D:
	ld (ix+004h),00bh		;5e9d   ; color
L_5EA1:
	ld a,(ix+001h)		;5ea1   ; hacia el chico
	cp (iy+000h)		;5ea4   ; Y del chico
	jp z,L_5EB9		;5ea7
	jp nc,L_5ED5		;5eaa
	ld (ix+003h),060h		;5ead   ; dibujo
	ld a,001h		;5eb1
	add a,(ix+001h)		;5eb3   ; Y
	ld (ix+001h),a		;5eb6   ; Y
L_5EB9:
	ld b,(ix+002h)		;5eb9   ; X
	ld a,(iy+001h)		;5ebc   ; X del chico
	add a,00fh		;5ebf   ; al lado derecho del chico
	ld c,a			;5ec1
	ld a,b			;5ec2
	cp c			;5ec3
	ret z			;5ec4
	jp nc,L_5EE4		;5ec5
	ld (ix+003h),05ch		;5ec8   ; dibujo
	ld a,001h		;5ecc
	add a,(ix+002h)		;5ece   ; X
	ld (ix+002h),a		;5ed1   ; X
	ret			;5ed4
L_5ED5:
	ld (ix+003h),058h		;5ed5   ; dibujo
	ld a,0ffh		;5ed9
	add a,(ix+001h)		;5edb   ; Y
	ld (ix+001h),a		;5ede   ; Y
	jp L_5EB9		;5ee1   ; otra vuelta
L_5EE4:
	ld (ix+003h),064h		;5ee4   ; dibujo
	ld a,0ffh		;5ee8
	add a,(ix+002h)		;5eea   ; X
	ld (ix+002h),a		;5eed   ; X
	ret			;5ef0
mueve_soldados:		; Los soldados del jardin: entran por arriba, bajan y disparan
	cp 001h		;5ef1
	jp nz,L_5F05		;5ef3
	push hl			;5ef6
	ld hl,060a5h		;5ef7
	ld de,0e371h		;5efa   ; (variables de los soldados)
	ld bc,00018h		;5efd   ; 24 bytes
	ldir		;5f00
	pop hl			;5f02
	ld (hl),002h		;5f03
L_5F05:
	ld ix,(0c08bh)		;5f05   ; sprites de los soldados
	ld b,004h		;5f09   ; cuatro soldados
	ld de,0000fh		;5f0b   ; el siguiente: tres sprites
L_5F0E:
	ld a,(ix+001h)		;5f0e   ; hay hueco?
	cp 0d1h		;5f11   ; esta fuera de la pantalla?
	jp nz,L_5F47		;5f13   ; no: esta a la vista
	call azar		;5f16   ; numero al azar en HL
	ld a,h			;5f19
	and 07fh		;5f1a   ; uno de cada 128
	jp nz,L_5F47		;5f1c
	ld a,(0d7f1h)		;5f1f   ; arriba tiene que haber suelo
	cp 0f0h		;5f22
	jp c,L_5F47		;5f24   ; la letra de arriba, en el centro menor de 240
	ld a,(0d7f2h)		;5f27   ; y la de al lado
	cp 0f0h		;5f2a
	jp c,L_5F47		;5f2c   ; y la de al lado menor de 240
	ld (ix+001h),000h		;5f2f   ; entra por arriba, en el centro
	ld (ix+002h),060h		;5f33   ; X
	ld (ix+006h),000h		;5f37   ; Y del segundo sprite
	ld (ix+007h),060h		;5f3b   ; X del segundo
	ld (ix+00bh),000h		;5f3f   ; Y del tercero
	ld (ix+00ch),060h		;5f43   ; X del tercero
L_5F47:
	ld a,(ix+001h)		;5f47   ; Y
	cp 0b0h		;5f4a   ; por abajo se va
	jp c,L_5F5B		;5f4c   ; Y menor de 176
	ld (ix+001h),0d1h		;5f4f   ; fuera de la pantalla
	ld (ix+006h),0d1h		;5f53   ; fuera de la pantalla
	ld (ix+00bh),0d1h		;5f57   ; fuera de la pantalla
L_5F5B:
	add ix,de		;5f5b
	djnz L_5F0E		;5f5d   ; 4 veces
	ld hl,(0c0a5h)		;5f5f   ; sprites de las balas
	inc hl			;5f62
	exx			;5f63
	ld ix,(0c08bh)		;5f64   ; sprites de los soldados
	ld iy,0e371h		;5f68   ; (variables de los soldados)
	ld a,004h		;5f6c
L_5F6E:
	push af			;5f6e
	ld a,(ix+001h)		;5f6f   ; Y
	cp 0d1h		;5f72   ; esta fuera de la pantalla?
	jp z,L_6038		;5f74   ; lo esta
	inc (iy+002h)		;5f77   ; contador de los pies
	ld a,(iy+002h)		;5f7a   ; contador de los pies
	and 003h		;5f7d   ; mueve los pies
	jp nz,L_5F9A		;5f7f
	ld a,(ix+003h)		;5f82   ; dibujo
	xor 01ch		;5f85
	ld (ix+003h),a		;5f87   ; dibujo
	ld a,(ix+008h)		;5f8a   ; dibujo del segundo
	xor 014h		;5f8d
	ld (ix+008h),a		;5f8f   ; dibujo del segundo
	ld a,(ix+00dh)		;5f92   ; la ropa del chico
	xor 00ch		;5f95
	ld (ix+00dh),a		;5f97   ; la ropa del chico
L_5F9A:
	ld a,(ix+002h)		;5f9a   ; X
	add a,(iy+001h)		;5f9d   ; paso en X
	ld h,a			;5fa0
	ld a,(ix+001h)		;5fa1   ; Y
	add a,008h		;5fa4
	ld l,a			;5fa6
	push hl			;5fa7
	call a_letras		;5fa8   ; HL en puntos -> en letras
	call letra_en		;5fab   ; las cuatro esquinas, en el suelo
	pop hl			;5fae
	cp 0f0h		;5faf
	jp c,L_5FE5		;5fb1   ; no es suelo
	ld a,l			;5fb4
	add a,007h		;5fb5
	ld l,a			;5fb7
	push hl			;5fb8
	call a_letras		;5fb9   ; HL en puntos -> en letras
	call letra_en		;5fbc   ; la letra de la copia de la pantalla en la fila L y la columna H
	pop hl			;5fbf
	cp 0f0h		;5fc0
	jp c,L_5FE5		;5fc2   ; no es suelo
	ld a,h			;5fc5
	add a,010h		;5fc6
	ld h,a			;5fc8
	push hl			;5fc9
	call a_letras		;5fca   ; HL en puntos -> en letras
	call letra_en		;5fcd   ; la letra de la copia de la pantalla en la fila L y la columna H
	pop hl			;5fd0
	cp 0f0h		;5fd1
	jp c,L_5FE5		;5fd3   ; no es suelo
	ld a,l			;5fd6
	add a,0f9h		;5fd7
	ld l,a			;5fd9
	call a_letras		;5fda   ; HL en puntos -> en letras
	call letra_en		;5fdd   ; la letra de la copia de la pantalla en la fila L y la columna H
	cp 0f0h		;5fe0
	jp nc,L_5FED		;5fe2   ; suelo
L_5FE5:
	ld a,(iy+001h)		;5fe5   ; la otra direccion
	neg		;5fe8
	ld (iy+001h),a		;5fea   ; paso en X
L_5FED:
	ld a,(ix+002h)		;5fed   ; X
	add a,(iy+001h)		;5ff0   ; paso en X
	ld (ix+002h),a		;5ff3   ; X
	ld (ix+007h),a		;5ff6   ; X del segundo
	ld (ix+00ch),a		;5ff9   ; X del tercero
	call azar		;5ffc   ; numero al azar en HL
	ld a,h			;5fff
	and 003h		;6000   ; a veces baja un punto
	jp nz,L_6038		;6002
	ld a,(ix+001h)		;6005   ; Y
	cp 0a8h		;6008
	jp nc,L_602F		;600a   ; Y, 168 o mas
	add a,010h		;600d
	ld l,a			;600f
	ld h,(ix+002h)		;6010   ; X
	push hl			;6013
	call a_letras		;6014   ; HL en puntos -> en letras
	call letra_en		;6017   ; la letra de la copia de la pantalla en la fila L y la columna H
	pop hl			;601a
	cp 0f0h		;601b
	jp c,L_6038		;601d   ; no es suelo
	ld a,h			;6020
	add a,00fh		;6021
	ld h,a			;6023
	call a_letras		;6024   ; HL en puntos -> en letras
	call letra_en		;6027   ; la letra de la copia de la pantalla en la fila L y la columna H
	cp 0f0h		;602a
	jp c,L_6038		;602c   ; no es suelo
L_602F:
	inc (ix+001h)		;602f   ; Y
	inc (ix+006h)		;6032   ; Y del segundo sprite
	inc (ix+00bh)		;6035   ; Y del tercero
L_6038:
	exx			;6038
	ld a,(hl)			;6039
	cp 0d1h		;603a   ; esta fuera de la pantalla?
	jp z,L_607A		;603c   ; lo esta
	add a,003h		;603f   ; tres puntos hacia abajo
	ld (hl),a			;6041
	cp 0bfh		;6042
	jp c,L_604C		;6044
L_6047:
	ld (hl),0d1h		;6047
	jp L_608E		;6049
L_604C:
	push hl			;604c
	ld e,(hl)			;604d
	inc hl			;604e
	ld d,(hl)			;604f
	push de			;6050
	pop hl			;6051
	call a_letras		;6052   ; HL en puntos -> en letras
	call letra_en		;6055   ; la letra de la copia de la pantalla en la fila L y la columna H
	pop hl			;6058
	cp 007h		;6059   ; choca con las piedras
	jp c,L_608E		;605b
	cp 01ah		;605e
	jp c,L_6047		;6060
	cp 070h		;6063
	jp c,L_608E		;6065
	cp 080h		;6068
	jp c,L_6047		;606a
	cp 0aah		;606d
	jp c,L_608E		;606f
	cp 0b8h		;6072
	jp c,L_6047		;6074
	jp L_608E		;6077
L_607A:
	ld a,(ix+001h)		;607a   ; el soldado dispara desde donde esta
	cp 0d1h		;607d   ; esta fuera de la pantalla?
	jp z,L_608E		;607f   ; lo esta
	ld a,(ix+001h)		;6082   ; Y
	add a,010h		;6085
	ld (hl),a			;6087
	ld a,(ix+002h)		;6088   ; X
	inc hl			;608b
	ld (hl),a			;608c
	dec hl			;608d
L_608E:
	exx			;608e
	ld de,0000fh		;608f   ; el siguiente: tres sprites
	add ix,de		;6092
	ld de,00006h		;6094
	add iy,de		;6097
	exx			;6099
	ld de,00005h		;609a   ; el sprite siguiente
	add hl,de			;609d
	exx			;609e
	pop af			;609f
	dec a			;60a0
	jp nz,L_5F6E		;60a1
	ret			;60a4

; ----------------------------------------------------------------------
; DATOS ini_soldados: los valores iniciales de 0xE371, seis por soldado
;   0x60a5..0x60bd  (24 bytes)
DATA_ini_soldados:
	defb 000h,001h,000h,000h,000h,000h	; 60a5
	defb 000h,0ffh,000h,000h,000h,000h	; 60ab
	defb 000h,001h,000h,000h,000h,000h	; 60b1
	defb 000h,0ffh,000h,000h,000h,000h	; 60b7

; ======================================================================
; CODIGO 0x60bd..0x6275  (440 bytes)
; ======================================================================


mueve_duende:		; El duende: invisible hasta que se para, y entonces lanza la mano
	cp 001h		;60bd
	jp nz,L_60D4		;60bf
	ld (hl),002h		;60c2
	ld hl,06275h		;60c4
	ld de,0e36bh		;60c7   ; (variables del duende)
	ld bc,00005h		;60ca   ; 5 bytes
	ldir		;60cd
	ld a,063h		;60cf   ; 100 golpes de 1
	ld (0e370h),a		;60d1   ; apunta aguante del duende
L_60D4:
	ld ix,(0c08fh)		;60d4   ; sprites del duende
	ld iy,0e36bh		;60d8   ; (variables del duende)
	ld a,(iy+004h)		;60dc   ; andando no se le ve
	or a			;60df
	jp z,L_60F2		;60e0
L_60E3:
	ld (ix+004h),001h		;60e3   ; color
	ld (ix+009h),00bh		;60e7   ; color del segundo
	ld (ix+00eh),00dh		;60eb   ; color del tercero
	jp L_6103		;60ef
L_60F2:
	ld a,(0c0afh)		;60f2   ; con las gafas, si
	or a			;60f5
	jp nz,L_60E3		;60f6   ; si no es 0
	xor a			;60f9
	ld (ix+004h),a		;60fa   ; color
	ld (ix+009h),a		;60fd   ; color del segundo
	ld (ix+00eh),a		;6100   ; color del tercero
L_6103:
	inc (iy+002h)		;6103   ; contador del dibujo
	ld a,(iy+002h)		;6106   ; contador del dibujo
	and 003h		;6109
	jp nz,L_6139		;610b
	ld a,(ix+003h)		;610e   ; dibujo
	cp 0a0h		;6111
	jp z,L_6129		;6113
	ld a,(ix+008h)		;6116   ; dibujo del segundo
	xor 078h		;6119
	ld (ix+008h),a		;611b   ; dibujo del segundo
	ld a,(ix+00dh)		;611e   ; la ropa del chico
	xor 078h		;6121
	ld (ix+00dh),a		;6123   ; la ropa del chico
	jp L_6139		;6126
L_6129:
	ld a,(ix+008h)		;6129   ; dibujo del segundo
	xor 008h		;612c
	ld (ix+008h),a		;612e   ; dibujo del segundo
	ld a,(ix+00dh)		;6131   ; la ropa del chico
	xor 018h		;6134
	ld (ix+00dh),a		;6136   ; la ropa del chico
L_6139:
	ld a,(iy+000h)		;6139   ; paso en Y
	add a,(ix+001h)		;613c   ; Y
	ld c,a			;613f
	ld b,(ix+002h)		;6140   ; X
	push bc			;6143
	ld d,000h		;6144   ; las cuatro esquinas, primero en Y
	ld e,007h		;6146
	call cabe_duende		;6148   ; si la letra de ese punto es de suelo libre
	pop bc			;614b
	jp nz,L_6246		;614c
	push bc			;614f
	ld d,00fh		;6150
	ld e,007h		;6152
	call cabe_duende		;6154   ; si la letra de ese punto es de suelo libre
	pop bc			;6157
	jp nz,L_6246		;6158
	push bc			;615b
	ld d,000h		;615c
	ld e,010h		;615e
	call cabe_duende		;6160   ; si la letra de ese punto es de suelo libre
	pop bc			;6163
	jp nz,L_6246		;6164
	push bc			;6167
	ld d,00fh		;6168
	ld e,010h		;616a
	call cabe_duende		;616c   ; si la letra de ese punto es de suelo libre
	pop bc			;616f
	jp nz,L_6246		;6170
	ld (ix+001h),c		;6173   ; Y
	ld (ix+006h),c		;6176   ; Y del segundo sprite
	ld (ix+00bh),c		;6179   ; Y del tercero
L_617C:
	ld a,(iy+001h)		;617c   ; y luego en X
	add a,(ix+002h)		;617f   ; X
	ld b,a			;6182
	ld c,(ix+001h)		;6183   ; Y
	push bc			;6186
	ld d,0ffh		;6187
	ld e,008h		;6189
	call cabe_duende		;618b   ; si la letra de ese punto es de suelo libre
	pop bc			;618e
	jp nz,L_6258		;618f
	push bc			;6192
	ld d,0ffh		;6193
	ld e,00fh		;6195
	call cabe_duende		;6197   ; si la letra de ese punto es de suelo libre
	pop bc			;619a
	jp nz,L_6258		;619b
	push bc			;619e
	ld d,010h		;619f
	ld e,008h		;61a1
	call cabe_duende		;61a3   ; si la letra de ese punto es de suelo libre
	pop bc			;61a6
	jp nz,L_6258		;61a7
	push bc			;61aa
	ld d,010h		;61ab
	ld e,00fh		;61ad
	call cabe_duende		;61af   ; si la letra de ese punto es de suelo libre
	pop bc			;61b2
	jp nz,L_6258		;61b3
	ld (ix+002h),b		;61b6   ; X
	ld (ix+007h),b		;61b9   ; X del segundo
	ld (ix+00ch),b		;61bc   ; X del tercero
L_61BF:
	dec (iy+003h)		;61bf   ; se acabo el paseo?
	ret nz			;61c2
	ld a,(iy+004h)		;61c3   ; parado
	cpl			;61c6   ; se para, o vuelve a andar
	ld (iy+004h),a		;61c7   ; parado
	or a			;61ca
	jp z,L_6202		;61cb
	ld (iy+000h),000h		;61ce   ; paso en Y
	ld (iy+001h),000h		;61d2   ; paso en X
	ld (iy+003h),028h		;61d6   ; parado 40 vueltas
	ld (ix+003h),0b4h		;61da   ; y se le ve
	ld (ix+008h),0b8h		;61de   ; dibujo del segundo
	ld (ix+00dh),0bch		;61e2   ; la ropa del chico
	ld iy,(0c087h)		;61e6   ; sprite de la mano
	ld a,0d1h		;61ea   ; Y = 0xD1: fuera de la pantalla
	cp (iy+001h)		;61ec   ; la mano ya esta fuera?
	ret nz			;61ef
	ld a,(ix+001h)		;61f0   ; lanza la mano
	ld (iy+001h),a		;61f3   ; Y
	ld a,(ix+002h)		;61f6   ; X
	ld (iy+002h),a		;61f9   ; X
	ld a,007h		;61fc   ; 8 golpes de 1
	ld (0e369h),a		;61fe   ; apunta aguante de la mano
	ret			;6201
L_6202:
	call azar_menos1_1		;6202   ; a donde y cuanto tiempo, al azar
	ld (iy+000h),a		;6205   ; paso en Y
	call azar_menos1_1		;6208   ; un numero al azar de -1 a 1
	ld (iy+001h),a		;620b   ; paso en X
	call azar		;620e   ; numero al azar en HL
	ld a,h			;6211
	and 07fh		;6212   ; un numero al azar
	add a,020h		;6214
	ld (iy+003h),a		;6216   ; vueltas que le quedan
	ld a,(iy+000h)		;6219   ; paso en Y
	or a			;621c
	jp p,duende_al_otro		;621d
duende_a_un_lado:		; Mira a un lado
	ld (ix+003h),0a0h		;6220   ; dibujo
	ld (ix+008h),0a4h		;6224   ; dibujo del segundo
	ld (ix+00dh),0a8h		;6228   ; la ropa del chico
	ret			;622c
duende_al_otro:		; Mira al otro
	ld (ix+003h),0b4h		;622d   ; dibujo
	ld (ix+008h),0b8h		;6231   ; dibujo del segundo
	ld (ix+00dh),0bch		;6235   ; la ropa del chico
	ret			;6239
azar_menos1_1:		; Un numero al azar de -1 a 1 (0 a 4 partido)
	call azar		;623a   ; numero al azar en HL
	xor a			;623d
	ld h,a			;623e
	ld d,a			;623f
	ld e,l			;6240
	add hl,hl			;6241
	add hl,de			;6242
	ld a,h			;6243
	dec a			;6244
	ret			;6245
L_6246:
	ld a,(iy+000h)		;6246   ; paso en Y
	neg		;6249
	ld (iy+000h),a		;624b   ; paso en Y
	or a			;624e
	call p,duende_al_otro		;624f
	call m,duende_a_un_lado		;6252
	jp L_617C		;6255
L_6258:
	ld a,(iy+001h)		;6258   ; paso en X
	neg		;625b
	ld (iy+001h),a		;625d   ; paso en X
	jp L_61BF		;6260   ; otra vuelta
cabe_duende:		; Si la letra de ese punto es de suelo libre
	ld a,b			;6263
	add a,d			;6264
	ld h,a			;6265
	ld a,c			;6266
	add a,e			;6267
	ld l,a			;6268
	call a_letras		;6269   ; HL en puntos -> en letras
	call letra_en		;626c   ; la letra de la copia de la pantalla en la fila L y la columna H
	cp 0f2h		;626f
	ret z			;6271   ; suelo libre
	cp 0f3h		;6272
	ret			;6274

; ----------------------------------------------------------------------
; DATOS ini_duende: los valores iniciales de 0xE36B
;   0x6275..0x627a  (5 bytes)
DATA_ini_duende:
	defb 000h,000h,000h,014h,0ffh	; 6275

; ======================================================================
; CODIGO 0x627a..0x6414  (410 bytes)
; ======================================================================


mueve_calvos:		; Los cuatro calvos: dan vueltas y tiran bolas de fuego; solo uno es de verdad
	cp 001h		;627a
	jp nz,L_62BB		;627c
	ld (hl),002h		;627f
	ld hl,06414h		;6281
	ld de,0e389h		;6284   ; (variables de los calvos)
	ld bc,00012h		;6287   ; 18 bytes
	ldir		;628a
	ld a,095h		;628c   ; 150 golpes de 1
	ld (0e39bh),a		;628e   ; apunta aguante del calvo
	call azar		;6291   ; numero al azar en HL
	ld a,h			;6294
	and 003h		;6295   ; cual de los cuatro es el de verdad
	ld (0e391h),a		;6297   ; apunta cual es el de verdad
	ld a,(0c0b0h)		;629a   ; con las gafas, se le ve la ropa de otro color
	or a			;629d
	jp z,L_62BB		;629e   ; si es 0
	ld a,(0e391h)		;62a1   ; cual es el de verdad
	ld l,a			;62a4
	ld h,000h		;62a5
	ld ix,(0c093h)		;62a7   ; sprites de los calvos
	push hl			;62ab
	add hl,hl			;62ac
	add hl,hl			;62ad
	add hl,hl			;62ae
	add hl,hl			;62af
	pop de			;62b0
	or a			;62b1
	sbc hl,de		;62b2
	ex de,hl			;62b4
	add ix,de		;62b5
	ld (ix+009h),006h		;62b7   ; color del segundo
L_62BB:
	ld ix,(0c093h)		;62bb   ; sprites de los calvos
	ld iy,0e389h		;62bf   ; (variables de los calvos)
	ld a,004h		;62c3   ; cuatro
L_62C5:
	push af			;62c5
	ld l,(iy+000h)		;62c6   ; su sitio en la vuelta
	ld h,(iy+001h)		;62c9   ; por donde va en la tabla de pasos
	ld b,(hl)			;62cc
	inc hl			;62cd
	ld c,(hl)			;62ce
	inc hl			;62cf
	ld a,(ix+001h)		;62d0   ; los tres sprites a la vez
	add a,b			;62d3
	ld (ix+001h),a		;62d4   ; Y
	ld a,(ix+002h)		;62d7   ; X
	add a,c			;62da
	ld (ix+002h),a		;62db   ; X
	ld a,(ix+006h)		;62de   ; Y del segundo sprite
	add a,b			;62e1
	ld (ix+006h),a		;62e2   ; Y del segundo sprite
	ld a,(ix+007h)		;62e5   ; X del segundo
	add a,c			;62e8
	ld (ix+007h),a		;62e9   ; X del segundo
	ld a,(ix+00bh)		;62ec   ; Y del tercero
	add a,b			;62ef
	ld (ix+00bh),a		;62f0   ; Y del tercero
	ld a,(ix+00ch)		;62f3   ; X del tercero
	add a,c			;62f6
	ld (ix+00ch),a		;62f7   ; X del tercero
	ld a,(iy+00ah)		;62fa   ; velocidad de su bola, Y
	or (iy+00bh)		;62fd   ; ya ha tirado?
	jp nz,L_6321		;6300
	ld a,(ix+001h)		;6303   ; en linea con el chico
	and 0fch		;6306
	ld b,a			;6308
	ld a,(0dafbh)		;6309   ; Y del chico
	and 0fch		;630c
	cp b			;630e
	jp z,L_63CB		;630f
	ld a,(ix+002h)		;6312   ; X
	and 0fch		;6315
	ld b,a			;6317
	ld a,(0dafch)		;6318   ; X del chico
	and 0fch		;631b
	cp b			;631d
	jp z,L_63DE		;631e
L_6321:
	ld a,(0e392h)		;6321   ; por que paso de la vuelta van
	and 003h		;6324
	jp nz,L_6339		;6326
	ld a,(ix+008h)		;6329   ; dibujo del segundo
	xor 008h		;632c
	ld (ix+008h),a		;632e   ; dibujo del segundo
	ld a,(ix+00dh)		;6331   ; la ropa del chico
	xor 018h		;6334
	ld (ix+00dh),a		;6336   ; la ropa del chico
L_6339:
	ld a,(0e392h)		;6339   ; por que paso de la vuelta van
	cp 032h		;633c   ; cincuenta pasos cada lado
	jp nz,L_6357		;633e   ; por que paso de la vuelta van distinto de 50
	ld de,0642eh		;6341
	ld a,h			;6344
	xor d			;6345
	jp nz,L_6351		;6346
	ld a,l			;6349
	xor e			;634a
	jp nz,L_6351		;634b
	ld hl,06426h		;634e   ; la vuelta entera: otra vez al principio
L_6351:
	ld (iy+000h),l		;6351   ; por donde va en la tabla de pasos
	ld (iy+001h),h		;6354   ; por donde va en la tabla de pasos
L_6357:
	inc iy		;6357
	inc iy		;6359
	ld de,0000fh		;635b   ; el siguiente: tres sprites
	add ix,de		;635e
	pop af			;6360
	dec a			;6361
	jp nz,L_62C5		;6362
	ld a,(0e392h)		;6365   ; por que paso de la vuelta van
	inc a			;6368
	cp 033h		;6369
	jp nz,L_636F		;636b
	xor a			;636e
L_636F:
	ld (0e392h),a		;636f   ; apunta por que paso de la vuelta van
	ld ix,(0c0a7h)		;6372   ; sprites de los disparos
	ld iy,0e393h		;6376   ; (velocidades de las bolas de fuego)
	ld de,00005h		;637a   ; el sprite siguiente
	ld b,004h		;637d   ; cuatro bolas de fuego
L_637F:
	ld a,(iy+000h)		;637f   ; velocidad de la bola, Y
	or (iy+001h)		;6382   ; velocidad de la bola, X
	jp z,L_63B4		;6385
	ld a,(iy+000h)		;6388   ; velocidad de la bola, Y
	add a,(ix+001h)		;638b   ; Y
	ld (ix+001h),a		;638e   ; Y
	ld a,(iy+001h)		;6391   ; velocidad de la bola, X
	add a,(ix+002h)		;6394   ; X
	ld (ix+002h),a		;6397   ; X
	ld a,(ix+001h)		;639a   ; Y
	cp 008h		;639d
	jp c,L_63BD		;639f   ; Y menor de 8
	cp 0b8h		;63a2
	jp nc,L_63BD		;63a4
	ld a,(ix+002h)		;63a7   ; X
	cp 010h		;63aa
	jp c,L_63BD		;63ac   ; X menor de 16
	cp 0c0h		;63af
	jp nc,L_63BD		;63b1
L_63B4:
	add ix,de		;63b4
	inc iy		;63b6
	inc iy		;63b8
	djnz L_637F		;63ba   ; 4 veces
	ret			;63bc
L_63BD:
	xor a			;63bd
	ld (iy+000h),a		;63be   ; velocidad de la bola, Y
	ld (iy+001h),a		;63c1   ; velocidad de la bola, X
	ld (ix+001h),0d1h		;63c4   ; fuera de la pantalla
	jp L_63B4		;63c8   ; otra vuelta
L_63CB:
	ld a,(0dafch)		;63cb   ; hacia el
	cp (ix+002h)		;63ce   ; X
	ld a,0fdh		;63d1
	jp c,L_63D8		;63d3
	ld a,003h		;63d6
L_63D8:
	ld (iy+00bh),a		;63d8   ; velocidad de su bola, X
	jp L_63EE		;63db
L_63DE:
	ld a,(0dafbh)		;63de   ; hacia el
	cp (ix+001h)		;63e1   ; Y
	ld a,0fdh		;63e4
	jp c,L_63EB		;63e6
	ld a,003h		;63e9
L_63EB:
	ld (iy+00ah),a		;63eb   ; velocidad de su bola, Y
L_63EE:
	pop af			;63ee
	push af			;63ef
	push iy		;63f0
	ld iy,(0c0a7h)		;63f2   ; sprites de los disparos
	neg		;63f6
	add a,004h		;63f8
	ld b,a			;63fa
	add a,a			;63fb
	add a,a			;63fc
	add a,b			;63fd
	ld e,a			;63fe
	ld d,000h		;63ff
	add iy,de		;6401
	ld a,(ix+001h)		;6403   ; Y
	ld (iy+001h),a		;6406   ; Y
	ld a,(ix+002h)		;6409   ; X
	ld (iy+002h),a		;640c   ; X
	pop iy		;640f
	jp L_6321		;6411

; ----------------------------------------------------------------------
; DATOS ini_calvos: los valores iniciales de 0xE389: cuatro punteros a la
;   tabla de pasos (que va dentro: 0x6426) y las velocidades de lo que tiran
;   0x6414..0x642f  (27 bytes)
DATA_ini_calvos:
	defw 06426h,06428h,0642ah,0642ch	; 6414
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 641c  ..........
	defb 000h,002h	; 6426
	defb 002h,000h	; 6428
	defb 000h,0feh	; 642a
	defb 0feh,000h	; 642c
	defb 000h	; 642e

; ======================================================================
; CODIGO 0x642f..0x655c  (301 bytes)
; ======================================================================


mueve_peludos:		; Los cuatro peludos rojos: sale uno cada vez, de su esquina, a por el chico
	cp 001h		;642f
	jp nz,L_6449		;6431
	ld (hl),002h		;6434
	ld hl,0655ch		;6436
	ld de,0e39ch		;6439   ; (variables de los peludos)
	ld bc,0001dh		;643c   ; 29 bytes
	ldir		;643f
	ld a,0c7h		;6441   ; 200 golpes de 1
	ld (0e3b9h),a		;6443   ; apunta aguante del peludo
	call otro_peludo		;6446   ; elige al de verdad
L_6449:
	ld ix,(0c097h)		;6449   ; sprites de los peludos
	ld bc,(0e3b6h)		;644d   ; y sus sprites
	add ix,bc		;6451
	ld iy,(0e3b4h)		;6453   ; a cual le toca salir
	inc (iy+001h)		;6457   ; tiempo que lleva
	ld a,(iy+001h)		;645a   ; su tiempo
	cp 024h		;645d   ; se le acabo
	jp z,L_6517		;645f
	ld a,(iy+000h)		;6462   ; se retira
	or a			;6465
	ld hl,(0dafbh)		;6466   ; a por el chico
	jp z,L_6472		;6469
	ld l,(iy+004h)		;646c   ; o de vuelta a su esquina
	ld h,(iy+005h)		;646f   ; su esquina, X
L_6472:
	ld (iy+002h),l		;6472   ; meta, Y
	ld (iy+003h),h		;6475   ; meta, X
	ld hl,l648bh		;6478
	push hl			;647b
	ld a,(ix+001h)		;647c   ; Y
	cp (iy+002h)		;647f   ; meta, Y
	jp z,paso_peludo_0		;6482   ; no se mueve
	jp c,paso_peludo_mas		;6485   ; tres puntos adelante
	jp nz,paso_peludo_menos		;6488   ; tres puntos atras
L_648B:
	add a,b			;648b
	ld (ix+001h),a		;648c   ; Y
	ld a,(ix+006h)		;648f   ; Y del segundo sprite
	add a,b			;6492
	ld (ix+006h),a		;6493   ; Y del segundo sprite
	ld a,(ix+00bh)		;6496   ; Y del tercero
	add a,b			;6499
	ld (ix+00bh),a		;649a   ; Y del tercero
	ld a,(ix+010h)		;649d   ; Y del cuarto
	add a,b			;64a0
	ld (ix+010h),a		;64a1   ; Y del cuarto
	ld hl,l64b7h		;64a4
	push hl			;64a7
	ld a,(ix+002h)		;64a8   ; X
	cp (iy+003h)		;64ab   ; meta, X
	jp z,paso_peludo_0		;64ae   ; no se mueve
	jp c,paso_peludo_mas		;64b1   ; tres puntos adelante
	jp nc,paso_peludo_menos		;64b4   ; tres puntos atras
L_64B7:
	add a,b			;64b7
	ld (ix+002h),a		;64b8   ; X
	ld a,(ix+007h)		;64bb   ; X del segundo
	add a,b			;64be
	ld (ix+007h),a		;64bf   ; X del segundo
	ld a,(ix+00ch)		;64c2   ; X del tercero
	add a,b			;64c5
	ld (ix+00ch),a		;64c6   ; X del tercero
	ld a,(ix+011h)		;64c9   ; X del cuarto
	add a,b			;64cc
	ld (ix+011h),a		;64cd   ; X del cuarto
	ld a,(iy+001h)		;64d0   ; tiempo que lleva
	and 007h		;64d3
	jp nz,L_64FD		;64d5
	ld a,(ix+00dh)		;64d8   ; la ropa del chico
	cp 0b8h		;64db
	jp c,L_64F0		;64dd
	xor 008h		;64e0
	ld (ix+00dh),a		;64e2   ; la ropa del chico
	ld a,(ix+012h)		;64e5   ; dibujo del cuarto
	xor 008h		;64e8
	ld (ix+012h),a		;64ea   ; dibujo del cuarto
	jp L_64FD		;64ed
L_64F0:
	xor 018h		;64f0
	ld (ix+00dh),a		;64f2   ; la ropa del chico
	ld a,(ix+012h)		;64f5   ; dibujo del cuarto
	xor 018h		;64f8
	ld (ix+012h),a		;64fa   ; dibujo del cuarto
L_64FD:
	ld a,(ix+001h)		;64fd   ; Y
	and 0f8h		;6500
	ld b,a			;6502
	ld a,(iy+002h)		;6503   ; meta, Y
	and 0f8h		;6506
	cp b			;6508
	ret nz			;6509
	ld a,(ix+002h)		;650a   ; X
	and 0f8h		;650d
	ld b,a			;650f
	ld a,(iy+003h)		;6510   ; meta, X
	and 0f8h		;6513
	cp b			;6515
	ret nz			;6516
L_6517:
	ld a,(iy+000h)		;6517   ; se retira
	cpl			;651a   ; vuelve, o le toca al siguiente
	ld (iy+000h),a		;651b   ; se retira
	ld (iy+001h),000h		;651e   ; tiempo que lleva
	or a			;6522
	ret nz			;6523
	ld hl,(0e3b4h)		;6524   ; a cual le toca salir
	ld de,0e3b4h		;6527   ; (a cual le toca salir)
	ld ix,(0e3b6h)		;652a   ; y sus sprites
	ld bc,00006h		;652e   ; seis bytes de variables
	add hl,bc			;6531
	ld bc,00014h		;6532   ; y cuatro sprites
	add ix,bc		;6535
	ld a,h			;6537   ; era el cuarto?
	cp d			;6538
	jp nz,L_6548		;6539
	ld a,l			;653c
	cp e			;653d
	jp nz,L_6548		;653e
	ld hl,0e39ch		;6541   ; (variables de los peludos)
	ld ix,00000h		;6544
L_6548:
	ld (0e3b4h),hl		;6548   ; apunta a cual le toca salir
	ld (0e3b6h),ix		;654b   ; apunta y sus sprites
	call otro_peludo		;654f   ; le toca a otro
	ret			;6552
paso_peludo_0:		; No se mueve
	ld b,000h		;6553
	ret			;6555
paso_peludo_mas:		; Tres puntos adelante
	ld b,003h		;6556
	ret			;6558
paso_peludo_menos:		; Tres puntos atras
	ld b,0fdh		;6559
	ret			;655b

; ----------------------------------------------------------------------
; DATOS ini_peludos: los valores iniciales de 0xE39C: cuatro de seis bytes (y
;   la esquina a la que vuelve cada uno), punteros y vidas
;   0x655c..0x6579  (29 bytes)
DATA_ini_peludos:
	defb 000h,000h,000h,000h,008h,010h	; 655c
	defb 000h,000h,000h,000h,008h,0b0h	; 6562
	defb 000h,000h,000h,000h,098h,0b0h	; 6568
	defb 000h,000h,000h,000h,098h,010h	; 656e
	defb 09ch,0e3h,000h,000h,000h	; 6574

; ======================================================================
; CODIGO 0x6579..0x66c3  (330 bytes)
; ======================================================================


otro_peludo:		; Le toca a otro: elige al azar el de verdad
	ld ix,0e39ch		;6579   ; (variables de los peludos)
	ld a,(ix+01ch)		;657d
	call sprite_peludo		;6580   ; el de antes, rojo oscuro como los demas
	ld (ix+004h),006h		;6583   ; color
	ld (ix+009h),001h		;6587   ; color del segundo
	ld (ix+00eh),006h		;658b   ; color del tercero
	ld (ix+013h),006h		;658f   ; color del cuarto
	ld ix,0e39ch		;6593   ; (variables de los peludos)
	call azar		;6597   ; numero al azar en HL
	ld a,h			;659a
	and 003h		;659b   ; el azar
	ld (ix+01ch),a		;659d
	call sprite_peludo		;65a0   ; los sprites del monstruo A
	ld a,(0c0b0h)		;65a3   ; lleva las gafas: se distingue al jefe de verdad
	or a			;65a6
	ret z			;65a7   ; sin las gafas, todos iguales
	ld (ix+004h),004h		;65a8   ; color
	ld (ix+009h),001h		;65ac   ; color del segundo
	ld (ix+00eh),004h		;65b0   ; color del tercero
	ld (ix+013h),004h		;65b4   ; color del cuarto
	ret			;65b8
sprite_peludo:		; Los sprites del monstruo A
	ld l,a			;65b9
	ld h,000h		;65ba
	add hl,hl			;65bc
	add hl,hl			;65bd
	push hl			;65be
	add hl,hl			;65bf
	add hl,hl			;65c0
	pop de			;65c1
	add hl,de			;65c2
	ld de,(0c097h)		;65c3   ; sprites de los peludos
	add hl,de			;65c7
	push hl			;65c8
	pop ix		;65c9
	ret			;65cb
mueve_bigben:		; Big Ben va de lado a lado y dispara en cuatro direcciones
	cp 001h		;65cc
	jp nz,L_65E3		;65ce
	ld (hl),002h		;65d1
	ld hl,066c3h		;65d3
	ld de,0e3bah		;65d6   ; (variables de Big Ben)
	ld bc,00004h		;65d9   ; 4 bytes
	ldir		;65dc
	ld a,0f9h		;65de   ; 250 golpes de 1
	ld (0e3beh),a		;65e0   ; apunta aguante de Big Ben
L_65E3:
	ld ix,(0c09bh)		;65e3   ; sprites de Big Ben
	ld iy,0e3bah		;65e7   ; (variables de Big Ben)
	dec (iy+000h)		;65eb   ; cambia de rumbo?
	jp z,L_660B		;65ee
	push ix		;65f1
	ld b,008h		;65f3
	ld c,(iy+001h)		;65f5   ; paso en X
	ld de,00005h		;65f8   ; el sprite siguiente
L_65FB:
	ld a,(ix+002h)		;65fb   ; los ocho sprites
	add a,c			;65fe
	ld (ix+002h),a		;65ff   ; X
	add ix,de		;6602
	djnz L_65FB		;6604   ; 8 veces
	pop ix		;6606
	jp L_6624		;6608
L_660B:
	call azar		;660b   ; a un lado o al otro, al azar
	ld e,l			;660e
	ld h,000h		;660f
	ld d,000h		;6611
	add hl,de			;6613
	add hl,de			;6614
	dec h			;6615
	ld (iy+001h),h		;6616   ; paso en X
	call azar		;6619   ; numero al azar en HL
	ld a,h			;661c
	and 03fh		;661d   ; un numero al azar
	add a,014h		;661f
	ld (iy+000h),a		;6621   ; vueltas que le quedan
L_6624:
	ld a,(iy+000h)		;6624   ; vueltas que le quedan
	and 007h		;6627
	jp nz,L_6641		;6629
	push ix		;662c
	ld b,008h		;662e
	ld de,00005h		;6630   ; el sprite siguiente
L_6633:
	ld a,(ix+003h)		;6633   ; dibujo
	xor 060h		;6636   ; mueve los brazos
	ld (ix+003h),a		;6638   ; dibujo
	add ix,de		;663b
	djnz L_6633		;663d   ; 8 veces
	pop ix		;663f
L_6641:
	ld a,(ix+002h)		;6641   ; los topes
	cp 010h		;6644
	call c,bigben_a_derecha		;6646   ; X menor de 16
	cp 0a0h		;6649
	call nc,bigben_a_izquierda		;664b   ; rebota
	ld ix,(0c0a7h)		;664e   ; sprites de los disparos
	ld iy,066c7h		;6652   ; cuatro disparos
	ld b,004h		;6656
	ld de,00005h		;6658   ; el sprite siguiente
L_665B:
	ld a,(ix+001h)		;665b   ; Y
	cp 0d1h		;665e   ; esta fuera de la pantalla?
	jp nz,L_6684		;6660   ; no: esta a la vista
	push iy		;6663
	ld iy,(0c09bh)		;6665   ; sale otra vez de su pecho
	ld a,(iy+001h)		;6669   ; Y
	add a,020h		;666c
	ld (ix+001h),a		;666e   ; Y
	ld a,(iy+002h)		;6671   ; X
	add a,00ch		;6674
	ld (ix+002h),a		;6676   ; X
	pop iy		;6679
L_667B:
	inc iy		;667b
	inc iy		;667d
	add ix,de		;667f
	djnz L_665B		;6681   ; 4 veces
	ret			;6683
L_6684:
	ld a,(iy+000h)		;6684   ; hacia donde va, Y
	add a,(ix+001h)		;6687   ; Y
	ld (ix+001h),a		;668a   ; Y
	ld a,(iy+001h)		;668d   ; hacia donde va, X
	add a,(ix+002h)		;6690   ; X
	ld (ix+002h),a		;6693   ; X
	ld a,(ix+001h)		;6696   ; Y
	cp 0b8h		;6699
	jp nc,L_66AE		;669b   ; Y, 184 o mas
	ld a,(ix+002h)		;669e   ; X
	cp 010h		;66a1
	jp c,L_66AE		;66a3   ; X menor de 16
	cp 0b8h		;66a6
	jp nc,L_66AE		;66a8
	jp L_667B		;66ab   ; otra vuelta
L_66AE:
	ld (ix+001h),0d1h		;66ae   ; fuera de la pantalla
	ld (ix+002h),000h		;66b2   ; X
	jp L_667B		;66b6   ; otra vuelta
bigben_a_derecha:		; Rebota
	ld (iy+001h),001h		;66b9   ; paso en X
	ret			;66bd
bigben_a_izquierda:		; Rebota
	ld (iy+001h),0ffh		;66be   ; paso en X
	ret			;66c2

; ----------------------------------------------------------------------
; DATOS ini_bigben: los valores iniciales de 0xE3BA
;   0x66c3..0x66c7  (4 bytes)
DATA_ini_bigben:
	defb 00ah,000h,000h,000h	; 66c3

; ----------------------------------------------------------------------
; DATOS pasos_bigben: hacia donde van sus cuatro disparos (Y, X)
;   0x66c7..0x66cf  (8 bytes)
DATA_pasos_bigben:
	defb 004h,0feh	; 66c7
	defb 005h,0ffh	; 66c9
	defb 005h,001h	; 66cb
	defb 004h,002h	; 66cd

; ======================================================================
; CODIGO 0x66cf..0x67de  (271 bytes)
; ======================================================================


mueve_jimmy:		; Jimmy saluda
	ld ix,(0c0a9h)		;66cf   ; sprites de Jimmy
	ld a,(0c005h)		;66d3   ; contador de vueltas
	and 007h		;66d6   ; una de cada ocho vueltas
	ret nz			;66d8
	ld a,(ix+003h)		;66d9   ; dibujo
	xor 00ch		;66dc
	ld (ix+003h),a		;66de   ; dibujo
	ld a,(ix+008h)		;66e1   ; dibujo del segundo
	xor 014h		;66e4
	ld (ix+008h),a		;66e6   ; dibujo del segundo
	ld a,(ix+00dh)		;66e9   ; la ropa del chico
	xor 01ch		;66ec
	ld (ix+00dh),a		;66ee   ; la ropa del chico
	ret			;66f1
mueve_tanque_verde:		; El tanque del jardin en las fases 3 a 5: aparece parpadeando y dispara
	cp 033h		;66f2
	jp z,tanque_listo		;66f4   ; ya esta entero
	cp 034h		;66f7   ; ya esta?
	jp z,L_6753		;66f9
	inc a			;66fc
	ld (hl),a			;66fd   ; parpadea 51 vueltas
	ld ix,(0c0abh)		;66fe   ; sprites del tanque verde
	and 001h		;6702
	jp z,L_6720		;6704
	ld (ix+004h),003h		;6707   ; color
	ld (ix+009h),001h		;670b   ; color del segundo
	ld (ix+00eh),003h		;670f   ; color del tercero
	ld (ix+013h),003h		;6713   ; color del cuarto
	ld (ix+018h),001h		;6717   ; color del quinto
	ld (ix+01dh),003h		;671b   ; color del sexto
	ret			;671f
L_6720:
	xor a			;6720
	ld de,00005h		;6721   ; el sprite siguiente
	ld b,006h		;6724
L_6726:
	ld (ix+004h),a		;6726   ; color
	add ix,de		;6729
	djnz L_6726		;672b   ; 6 veces
	ret			;672d
tanque_listo:		; Ya esta entero: fuerza = 10 por fase
	inc a			;672e
	ld (hl),a			;672f
	ld a,(0c0bch)		;6730   ; la fase
	or a			;6733
	jp nz,L_6738		;6734   ; si no es 0
	inc a			;6737   ; sin fase, cuenta como la 1
L_6738:
	ld (0c0bch),a		;6738   ; apunta la fase
	ld b,a			;673b
	xor a			;673c
L_673D:
	add a,00ah		;673d   ; diez por fase
	djnz L_673D		;673f
	ld (0e3c9h),a		;6741   ; apunta aguante del tanque
	ld a,(0c0bch)		;6744   ; la fase
	ld hl,067deh		;6747   ; cuantos disparos
	ld d,000h		;674a
	ld e,a			;674c
	add hl,de			;674d
	ld a,(hl)			;674e
	ld (0e3bfh),a		;674f   ; apunta disparos del tanque
	ret			;6752
L_6753:
	ld ix,(0c0a7h)		;6753   ; sprites de los disparos
	ld iy,0e3bfh		;6757   ; (disparos del tanque)
	ld b,(iy+000h)		;675b   ; cuantos disparos
	ld hl,(0c0abh)		;675e   ; sprites del tanque verde
	inc hl			;6761
	ld a,(hl)			;6762
	cp 0d1h		;6763   ; se ha roto?
	ret z			;6765   ; lo esta
L_6766:
	ld a,(ix+001h)		;6766   ; Y
	cp 0d1h		;6769   ; esta fuera de la pantalla?
	call z,sale_disparo		;676b   ; Y = 209
	ld a,(ix+001h)		;676e   ; Y
	add a,(iy+001h)		;6771   ; velocidad, Y
	ld (ix+001h),a		;6774   ; Y
	ld a,(ix+002h)		;6777   ; X
	add a,(iy+002h)		;677a   ; velocidad, X
	ld (ix+002h),a		;677d   ; X
	ld a,(ix+001h)		;6780   ; Y
	cp 0bfh		;6783
	jp nc,L_67A1		;6785   ; Y, 191 o mas
	ld a,(ix+002h)		;6788   ; X
	cp 010h		;678b
	jp c,L_67A1		;678d   ; X menor de 16
	cp 0c0h		;6790
	jp nc,L_67A1		;6792
L_6795:
	ld de,00005h		;6795   ; el sprite siguiente
	add ix,de		;6798
	inc iy		;679a
	inc iy		;679c
	djnz L_6766		;679e
	ret			;67a0
L_67A1:
	ld (ix+001h),0d1h		;67a1   ; fuera de la pantalla
	ld (ix+002h),000h		;67a5   ; X
	jp L_6795		;67a9   ; otra vuelta
sale_disparo:		; Un disparo nuevo del tanque
	ld hl,067e6h		;67ac   ; a la izquierda o a la derecha, segun donde esta el chico
	ld a,(0dafch)		;67af   ; X del chico
	cp 060h		;67b2
	jp c,L_67BA		;67b4   ; X del chico menor de 96
	ld hl,067f0h		;67b7
L_67BA:
	push hl			;67ba
	ld (ix+001h),038h		;67bb   ; Y
	ld (ix+002h),064h		;67bf   ; X
L_67C3:
	call azar		;67c3   ; una de seis direcciones
	ld a,h			;67c6
	and 007h		;67c7   ; un numero al azar
	cp 006h		;67c9
	jp nc,L_67C3		;67cb
	add a,a			;67ce
	ld d,000h		;67cf
	ld e,a			;67d1
	pop hl			;67d2
	add hl,de			;67d3
	ld a,(hl)			;67d4
	ld (iy+001h),a		;67d5   ; velocidad, Y
	inc hl			;67d8
	ld a,(hl)			;67d9
	ld (iy+002h),a		;67da   ; velocidad, X
	ret			;67dd

; ----------------------------------------------------------------------
; DATOS disparos_tanque: cuantos disparos lleva el tanque segun la fase
;   0x67de..0x67e6  (8 bytes)
DATA_disparos_tanque:
	defb 000h,001h,001h,001h,002h,002h,003h,004h	; 67de  ........

; ----------------------------------------------------------------------
; DATOS pasos_tanque: hacia donde salen, seis a cada lado (Y, X)
;   0x67e6..0x67fc  (22 bytes)
DATA_pasos_tanque:
	defb 001h,0fch	; 67e6
	defb 002h,0fch	; 67e8
	defb 003h,0fdh	; 67ea
	defb 004h,0feh	; 67ec
	defb 004h,0ffh	; 67ee
	defb 004h,000h	; 67f0
	defb 004h,001h	; 67f2
	defb 004h,002h	; 67f4
	defb 003h,003h	; 67f6
	defb 002h,004h	; 67f8
	defb 001h,004h	; 67fa

; ======================================================================
; CODIGO 0x67fc..0x684e  (82 bytes)
; ======================================================================


mueve_tanque_gris:		; El de las fases 6 y 8: lo mismo con otros colores
	cp 033h		;67fc
	jp z,tanque_listo		;67fe   ; ya esta entero
	cp 034h		;6801
	jp z,L_682A		;6803
	inc a			;6806
	ld (hl),a			;6807
	ld ix,(0c0adh)		;6808   ; sprites del tanque gris
	and 001h		;680c
	jp z,L_6720		;680e
	ld (ix+004h),00eh		;6811   ; color
	ld (ix+009h),00eh		;6815   ; color del segundo
	ld (ix+00eh),00eh		;6819   ; color del tercero
	ld (ix+013h),00eh		;681d   ; color del cuarto
	ld (ix+018h),001h		;6821   ; color del quinto
	ld (ix+01dh),001h		;6825   ; color del sexto
	ret			;6829
L_682A:
	ld ix,(0c0a7h)		;682a   ; sprites de los disparos
	ld iy,0e3bfh		;682e   ; (disparos del tanque)
	ld b,(iy+000h)		;6832   ; cuantos disparos
	ld hl,(0c0adh)		;6835   ; sprites del tanque gris
	inc hl			;6838
	ld a,(hl)			;6839
	cp 0d1h		;683a   ; esta fuera de la pantalla?
	ret z			;683c   ; lo esta
	jp L_6766		;683d
anda:		; Salta a la rutina de la direccion A
	push af			;6840   ; la tabla, menos una entrada: las direcciones van de 1 a 8
	ld de,l684ch		;6841
	ld h,000h		;6844
	ld l,a			;6846
	add hl,hl			;6847
	add hl,de			;6848
	ld e,(hl)			;6849
	inc hl			;684a
	ld d,(hl)			;684b
L_684C:
	ex de,hl			;684c
	jp (hl)			;684d

; ----------------------------------------------------------------------
; DATOS tabla_andar: las rutinas de las ocho direcciones del mando
;   0x684e..0x685e  (16 bytes)
DATA_tabla_andar:
	defw 06895h	; 684e  -> anda_arriba
	defw 0696ch	; 6850  -> anda_arriba_derecha
	defw 0685eh	; 6852  -> anda_derecha
	defw 069eeh	; 6854  -> anda_abajo_derecha
	defw 06926h	; 6856  -> anda_abajo
	defw 06a16h	; 6858  -> anda_abajo_izquierda
	defw 068efh	; 685a  -> anda_izquierda
	defw 069adh	; 685c  -> anda_arriba_izquierda

; ======================================================================
; CODIGO 0x685e..0x6b2f  (721 bytes)
; ======================================================================


anda_derecha:		; A la derecha
	ld a,0efh		;685e   ; la letra del paso a la derecha
	ld (0c0d3h),a		;6860   ; apunta casilla de trabajo
	ld d,010h		;6863
	ld e,018h		;6865
	ld b,010h		;6867
	ld c,010h		;6869
	call hay_paso		;686b   ; si delante hay un paso a otra habitacion
	jp c,L_6882		;686e   ; hay paso
	ld d,010h		;6871
	ld e,002h		;6873
	ld b,010h		;6875
	ld c,00dh		;6877
	call hay_pared		;6879   ; si delante hay algo que no se pisa
	jp c,no_anda		;687c   ; choca
	jp si_anda		;687f   ; se mueve
L_6882:
	ld a,003h		;6882
	call cambia_habitacion		;6884   ; pasa a la de al lado
	ld hl,0dafch		;6887   ; (X del chico)
	ld c,070h		;688a
	call suma_a_sprites		;688c   ; suma C a la misma coordenada de los tres sprites
	call pinta_chico		;688f   ; los tres sprites del chico y sus dibujos
	jp L_6A4A		;6892
anda_arriba:		; Arriba
	ld a,0ech		;6895   ; la letra del paso de arriba
	ld (0c0d3h),a		;6897   ; apunta casilla de trabajo
	ld d,000h		;689a
	ld e,0ffh		;689c
	ld b,0f8h		;689e
	ld c,0ffh		;68a0
	call hay_paso		;68a2   ; si delante hay un paso a otra habitacion
	jp c,L_68BD		;68a5   ; hay paso
	ld d,002h		;68a8
	ld e,0ffh		;68aa
	ld b,00dh		;68ac
	ld c,0ffh		;68ae
	call hay_pared		;68b0   ; si delante hay algo que no se pisa
	jp c,no_anda		;68b3   ; choca
	or a			;68b6
	jp z,L_68D0		;68b7
	jp si_anda		;68ba   ; se mueve
L_68BD:
	ld a,001h		;68bd
	call cambia_habitacion		;68bf   ; pasa a la de al lado
	ld hl,0dafbh		;68c2   ; (Y del chico)
	ld c,090h		;68c5
	call suma_a_sprites		;68c7   ; suma C a la misma coordenada de los tres sprites
	call pinta_chico		;68ca   ; los tres sprites del chico y sus dibujos
	jp L_6A4A		;68cd
L_68D0:
	ld a,(0d8b1h)		;68d0   ; la letra de debajo del tunel
	cp 0fah		;68d3   ; justo debajo del tunel
	jr nz,L_68DD		;68d5   ; la letra de debajo del tunel distinto de 250
	call quita_soldados		;68d7   ; delante del tunel
	jp si_anda		;68da   ; se mueve
L_68DD:
	ld a,(0dafbh)		;68dd   ; Y del chico
	cp 090h		;68e0   ; en el jardin, de la mitad para arriba el que se mueve es el suelo
	jp nc,si_anda		;68e2   ; Y del chico, 144 o mas
	ld a,(0c000h)		;68e5   ; el paso de andar (0 a 3)
	or a			;68e8
	call z,sube_jardin		;68e9   ; en el jardin no se mueve el chico
	jp L_6A44		;68ec
anda_izquierda:		; A la izquierda
	ld a,0eeh		;68ef   ; la letra del paso a la izquierda
	ld (0c0d3h),a		;68f1   ; apunta casilla de trabajo
	ld d,0ffh		;68f4
	ld e,018h		;68f6
	ld b,0ffh		;68f8
	ld c,010h		;68fa
	call hay_paso		;68fc   ; si delante hay un paso a otra habitacion
	jp c,L_6913		;68ff   ; hay paso
	ld d,0ffh		;6902
	ld e,002h		;6904
	ld b,0ffh		;6906
	ld c,00dh		;6908
	call hay_pared		;690a   ; si delante hay algo que no se pisa
	jp c,no_anda		;690d   ; choca
	jp si_anda		;6910   ; se mueve
L_6913:
	ld a,007h		;6913
	call cambia_habitacion		;6915   ; pasa a la de al lado
	ld hl,0dafch		;6918   ; (X del chico)
	ld c,090h		;691b
	call suma_a_sprites		;691d   ; suma C a la misma coordenada de los tres sprites
	call pinta_chico		;6920   ; los tres sprites del chico y sus dibujos
	jp L_6A4A		;6923
anda_abajo:		; Abajo
	ld a,0edh		;6926   ; la letra del paso de abajo
	ld (0c0d3h),a		;6928   ; apunta casilla de trabajo
	ld d,000h		;692b
	ld e,010h		;692d
	ld b,0f8h		;692f
	ld c,010h		;6931
	call hay_paso		;6933   ; si delante hay un paso a otra habitacion
	jp c,L_694E		;6936   ; hay paso
	ld d,002h		;6939
	ld e,010h		;693b
	ld b,00dh		;693d
	ld c,010h		;693f
	call hay_pared		;6941   ; si delante hay algo que no se pisa
	jp c,no_anda		;6944   ; choca
	or a			;6947
	jp z,L_6961		;6948
	jp si_anda		;694b   ; se mueve
L_694E:
	ld a,005h		;694e
	call cambia_habitacion		;6950   ; pasa a la de al lado
	ld hl,0dafbh		;6953   ; (Y del chico)
	ld c,070h		;6956
	call suma_a_sprites		;6958   ; suma C a la misma coordenada de los tres sprites
	call pinta_chico		;695b   ; los tres sprites del chico y sus dibujos
	jp L_6A4A		;695e
L_6961:
	ld a,(0dafbh)		;6961   ; en el jardin no se baja del borde
	cp 0afh		;6964
	jp c,si_anda		;6966   ; Y del chico menor de 175
	jp no_anda		;6969   ; choca
anda_arriba_derecha:		; En diagonal: no se pasa de habitacion
	ld (ix+005h),0ffh		;696c   ; a la derecha y arriba
	ld (ix+006h),001h		;6970   ; paso en X
	ld d,009h		;6974
	ld e,0feh		;6976
	ld b,012h		;6978
	ld c,007h		;697a
	call hay_pared		;697c   ; si delante hay algo que no se pisa
	jp c,no_anda		;697f   ; choca
	or a			;6982
	jp z,L_6989		;6983
	jp si_anda		;6986   ; se mueve
L_6989:
	ld a,(0d8b1h)		;6989   ; la letra de debajo del tunel
	cp 0fah		;698c
	jp nz,L_6997		;698e   ; la letra de debajo del tunel distinto de 250
	call quita_soldados		;6991   ; delante del tunel
	jp si_anda		;6994   ; se mueve
L_6997:
	ld a,(0dafbh)		;6997   ; Y del chico
	cp 090h		;699a
	jp nc,si_anda		;699c   ; Y del chico, 144 o mas
	ld a,(0c000h)		;699f   ; el paso de andar (0 a 3)
	or a			;69a2
	call z,sube_jardin		;69a3   ; en el jardin no se mueve el chico
	ld (ix+005h),000h		;69a6   ; paso en Y
	jp L_6A59		;69aa
anda_arriba_izquierda:		; En diagonal
	ld (ix+005h),0ffh		;69ad   ; a la izquierda y arriba
	ld (ix+006h),0ffh		;69b1   ; paso en X
	ld d,006h		;69b5
	ld e,0feh		;69b7
	ld b,0fdh		;69b9
	ld c,007h		;69bb
	call hay_pared		;69bd   ; si delante hay algo que no se pisa
	jp c,no_anda		;69c0   ; choca
	or a			;69c3
	jp z,L_69CA		;69c4
	jp si_anda		;69c7   ; se mueve
L_69CA:
	ld a,(0d8b1h)		;69ca   ; la letra de debajo del tunel
	cp 0fah		;69cd
	jp nz,L_69D8		;69cf   ; la letra de debajo del tunel distinto de 250
	call quita_soldados		;69d2   ; delante del tunel
	jp si_anda		;69d5   ; se mueve
L_69D8:
	ld a,(0dafbh)		;69d8   ; Y del chico
	cp 090h		;69db
	jp nc,si_anda		;69dd   ; Y del chico, 144 o mas
	ld a,(0c000h)		;69e0   ; el paso de andar (0 a 3)
	or a			;69e3
	call z,sube_jardin		;69e4   ; en el jardin no se mueve el chico
	ld (ix+005h),000h		;69e7   ; paso en Y
	jp L_6A59		;69eb
anda_abajo_derecha:		; En diagonal
	ld (ix+005h),001h		;69ee   ; a la derecha y abajo
	ld (ix+006h),001h		;69f2   ; paso en X
	ld d,012h		;69f6
	ld e,00ah		;69f8
	ld b,009h		;69fa
	ld c,011h		;69fc
	call hay_pared		;69fe   ; si delante hay algo que no se pisa
	jp c,no_anda		;6a01   ; choca
	or a			;6a04
	jp z,L_6A0B		;6a05
	jp si_anda		;6a08   ; se mueve
L_6A0B:
	ld a,(0dafbh)		;6a0b   ; Y del chico
	cp 0a7h		;6a0e
	jp c,si_anda		;6a10   ; Y del chico menor de 167
	jp no_anda		;6a13   ; choca
anda_abajo_izquierda:		; En diagonal
	ld (ix+005h),001h		;6a16   ; a la izquierda y abajo
	ld (ix+006h),0ffh		;6a1a   ; paso en X
	ld d,006h		;6a1e
	ld e,011h		;6a20
	ld b,0fdh		;6a22
	ld c,00ah		;6a24
	call hay_pared		;6a26   ; si delante hay algo que no se pisa
	jp c,no_anda		;6a29   ; choca
	or a			;6a2c
	jp z,L_6A33		;6a2d
	jp si_anda		;6a30   ; se mueve
L_6A33:
	ld a,(0dafbh)		;6a33   ; Y del chico
	cp 0a7h		;6a36
	jp c,si_anda		;6a38   ; Y del chico menor de 167
	jp no_anda		;6a3b   ; choca
no_anda:		; Choca: las mismas pausas y sin moverse
	ld hl,0041ah		;6a3e   ; 8.8 ms
	call pausa		;6a41   ; cuenta HL hacia atras
L_6A44:
	ld hl,0012ch		;6a44   ; 2.5 ms
	call pausa		;6a47   ; cuenta HL hacia atras
L_6A4A:
	pop af			;6a4a   ; acarreo: no se mueve
	scf			;6a4b
	ret			;6a4c
si_anda:		; Se mueve, con las pausas del ritmo
	ld hl,0041ah		;6a4d   ; 8.8 ms
	call pausa		;6a50   ; cuenta HL hacia atras
	ld hl,0012ch		;6a53   ; 2.5 ms
	call pausa		;6a56   ; cuenta HL hacia atras
L_6A59:
	pop af			;6a59   ; sin acarreo: se mueve
	or a			;6a5a
	ret			;6a5b
hay_paso:		; Si delante hay un paso a otra habitacion, en alguno de los dos puntos
	push bc			;6a5c
	call letra_bajo_el_chico		;6a5d   ; la letra que hay a
	call abre_paso		;6a60   ; paso abierto
	pop de			;6a63
	ret c			;6a64   ; el segundo punto
	call letra_bajo_el_chico		;6a65   ; la letra que hay a
	call abre_paso		;6a68   ; paso abierto
	ret			;6a6b
abre_paso:		; Paso abierto, o puerta cerrada con llave (la gasta y la apunta en la lista)
	ld a,(0c0d3h)		;6a6c   ; casilla de trabajo
	cp b			;6a6f   ; es el paso?
	jp z,L_6ADB		;6a70
	sub 004h		;6a73   ; cuatro menos: la misma puerta, con cerradura
	cp b			;6a75
	jp z,L_6A7C		;6a76
	jp L_6AD9		;6a79
L_6A7C:
	ld iy,0c00ah		;6a7c   ; ya la abrio antes?
	ld b,00ah		;6a80
L_6A82:
	ld a,(iy+000h)		;6a82   ; una casilla vacia: se acabo la lista
	or (iy+001h)		;6a85   ; habitacion ya abierta
	jp z,L_6AA3		;6a88
	ld a,(0daf7h)		;6a8b   ; la habitacion
	cp (iy+000h)		;6a8e   ; habitacion ya abierta
	jp nz,L_6A9D		;6a91
	ld a,(0daf8h)		;6a94   ; la habitacion, byte alto
	cp (iy+001h)		;6a97   ; habitacion ya abierta
	jp z,L_6ADB		;6a9a
L_6A9D:
	inc iy		;6a9d
	inc iy		;6a9f
	djnz L_6A82		;6aa1   ; 10 veces
L_6AA3:
	ld a,(0c002h)		;6aa3   ; las llaves
	or a			;6aa6   ; sin llaves no se pasa
	jp z,L_6AD9		;6aa7   ; si es 0
	dec a			;6aaa   ; la gasta
	ld (0c002h),a		;6aab   ; apunta las llaves
	ld a,03fh		;6aae   ; y se borra del panel, aunque queden mas
	ld (0d9c0h),a		;6ab0   ; apunta hueco de la llave
	ld (0d9c1h),a		;6ab3   ; apunta hueco de la llave
	ld iy,0c00ah		;6ab6   ; (habitaciones con la puerta ya abierta)
L_6ABA:
	ld a,(iy+000h)		;6aba   ; la primera casilla vacia
	or (iy+001h)		;6abd   ; habitacion ya abierta
	jp z,L_6ACA		;6ac0
	inc iy		;6ac3
	inc iy		;6ac5
	jp L_6ABA		;6ac7   ; otra vuelta
L_6ACA:
	ld a,(0daf7h)		;6aca   ; la habitacion
	ld (iy+000h),a		;6acd   ; habitacion ya abierta
	ld a,(0daf8h)		;6ad0   ; la habitacion, byte alto
	ld (iy+001h),a		;6ad3   ; habitacion ya abierta
	jp L_6ADB		;6ad6
L_6AD9:
	or a			;6ad9
	ret			;6ada
L_6ADB:
	scf			;6adb
	ret			;6adc
hay_pared:		; Si delante hay algo que no se pisa, en alguno de los dos puntos
	push bc			;6add
	call letra_bajo_el_chico		;6ade   ; la letra que hay a
	call pisable		;6ae1   ; 0xCE a 0xE6 y desde 0xF0 se pisa
	pop de			;6ae4
	ret c			;6ae5
	call letra_bajo_el_chico		;6ae6   ; la letra que hay a
	call pisable		;6ae9   ; 0xCE a 0xE6 y desde 0xF0 se pisa
	ret			;6aec
pisable:		; 0xCE a 0xE6 y desde 0xF0 se pisa; lo demas, no
	ld a,0cdh		;6aed   ; hasta 0xCD, pared y muebles
	cp b			;6aef
	jp nc,L_6B04		;6af0
	ld a,0e6h		;6af3   ; 0xCE a 0xE6: objetos y telarana
	cp b			;6af5
	jp nc,L_6AFF		;6af6
	ld a,0efh		;6af9   ; 0xE7 a 0xEF: puertas y pasos
	cp b			;6afb
	jp nc,L_6B04		;6afc
L_6AFF:
	ld a,(0c006h)		;6aff   ; color del suelo; 0 = jardin
	or a			;6b02
	ret			;6b03
L_6B04:
	scf			;6b04
	ret			;6b05
letra_bajo_el_chico:		; La letra que hay a (E, D) puntos del chico
	ld a,(0dafbh)		;6b06   ; Y del chico
	add a,e			;6b09
	ld l,a			;6b0a
	ld a,(0dafch)		;6b0b   ; X del chico
	add a,d			;6b0e
	ld h,a			;6b0f
	call a_letras		;6b10   ; HL en puntos -> en letras
	call letra_en		;6b13   ; la letra de la copia de la pantalla en la fila L y la columna H
	ld b,a			;6b16
	ret			;6b17
quita_soldados:		; Delante del tunel, segun la fase, se van los enemigos
	ld a,(0c048h)		;6b18   ; soldados del jardin
	or a			;6b1b
	ret z			;6b1c   ; si es 0
	ld a,(0c0bch)		;6b1d   ; la fase
	dec a			;6b20
	ld hl,06b2fh		;6b21
	ld d,000h		;6b24
	ld e,a			;6b26
	add hl,de			;6b27
	ld a,(hl)			;6b28   ; segun la fase
	or a			;6b29
	ret z			;6b2a
	call quita_enemigos		;6b2b   ; vacia la lista de sprites y las banderas de los grupos
	ret			;6b2e

; ----------------------------------------------------------------------
; DATOS se_van_tanques: por fase: 1 = al ponerse delante del tunel desaparecen
;   los soldados
;   0x6b2f..0x6b36  (7 bytes)
DATA_se_van_tanques:
	defb 000h,000h,001h,001h,001h,001h,001h	; 6b2f

; ======================================================================
; CODIGO 0x6b36..0x6d22  (492 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  AGUJEROS Y TRAMPILLAS  =====
; ----------------------------------------------------------------------
cae_agujero:		; El chico gira y cae; se busca la puerta en la tabla y se monta el sitio nuevo
	xor a			;6b36
	call musica		;6b37   ; pide una melodia
	ld hl,(0daf7h)		;6b3a   ; la habitacion
	ld de,0000eh		;6b3d
	ld ix,08535h		;6b40   ; ficha de catorce bytes
L_6B44:
	ld c,(ix+000h)		;6b44   ; habitacion de donde sale
	ld b,(ix+001h)		;6b47   ; habitacion de donde sale
	ld a,b			;6b4a
	cp h			;6b4b
	jp nz,L_6B54		;6b4c
	ld a,c			;6b4f
	cp l			;6b50
	jp z,L_6B59		;6b51
L_6B54:
	add ix,de		;6b54
	jp L_6B44		;6b56   ; otra vuelta
L_6B59:
	ld l,(ix+002h)		;6b59   ; la habitacion nueva
	ld h,(ix+003h)		;6b5c   ; a donde va
	ld (0daf7h),hl		;6b5f   ; apunta la habitacion
	ld l,(ix+004h)		;6b62   ; ventana
	ld h,(ix+005h)		;6b65   ; ventana
	ld (0daf5h),hl		;6b68   ; apunta donde empieza la ventana en la rejilla
	push ix		;6b6b
	ld ix,0dafbh		;6b6d   ; (Y del chico)
	ld a,(0db4eh)		;6b71   ; color de la ropa
	ld (ix+003h),00bh		;6b74   ; la piel
	ld (ix+007h),001h		;6b78   ; los colores de siempre
	ld (ix+00bh),a		;6b7c   ; fase que se deja
	ld a,006h		;6b7f   ; melodia 6: la caida
	call musica		;6b81   ; pide una melodia
	ld a,0d1h		;6b84   ; Y = 0xD1: fuera de la pantalla
	ld (0db54h),a		;6b86   ; apunta Y del arma
	ld b,005h		;6b89
L_6B8B:
	push bc			;6b8b   ; cinco vueltas
	ld de,0db0eh		;6b8c   ; ocho direcciones
	ld b,008h		;6b8f
L_6B91:
	push bc			;6b91
	ld a,009h		;6b92
	sub b			;6b94
	ld (0db0bh),a		;6b95   ; apunta a donde mira el chico
	call dibujos_direccion		;6b98   ; los tres dibujos del chico en una direccion
	push de			;6b9b
	call pinta_chico		;6b9c   ; los tres sprites del chico y sus dibujos
	ld hl,00bb8h		;6b9f   ; 25.1 ms
	call pausa		;6ba2   ; cuenta HL hacia atras
	pop de			;6ba5
	inc de			;6ba6
	inc de			;6ba7
	inc de			;6ba8
	inc de			;6ba9
	inc de			;6baa
	pop bc			;6bab
	djnz L_6B91		;6bac   ; 8 veces
	pop bc			;6bae
	djnz L_6B8B		;6baf   ; 5 veces
	ld de,0db0eh		;6bb1   ; (tabla de las ocho direcciones)
	call dibujos_direccion		;6bb4   ; los tres dibujos del chico en una direccion
	call pinta_chico		;6bb7   ; los tres sprites del chico y sus dibujos
	pop ix		;6bba
	ld a,(ix+007h)		;6bbc   ; Y
	ld b,(ix+006h)		;6bbf   ; X
	ld iy,0dafbh		;6bc2   ; (Y del chico)
	ld (iy+000h),a		;6bc6   ; Y
	ld (iy+001h),b		;6bc9   ; X
	ld (iy+004h),a		;6bcc   ; Y
	ld (iy+005h),b		;6bcf   ; X
	ld (iy+008h),a		;6bd2   ; Y
	ld (iy+009h),b		;6bd5   ; X
	ld a,001h		;6bd8
	ld (0db0bh),a		;6bda   ; apunta a donde mira el chico
	push ix		;6bdd
	call esconde_enemigos		;6bdf   ; corta la lista de sprites
	call quita_enemigos		;6be2   ; vacia la lista de sprites y las banderas de los grupos
	pop ix		;6be5
	ld de,0c0bdh		;6be7   ; (fases pisadas)
	ld hl,0d8bfh		;6bea   ; (marcas de las fases 1 a 4)
	ld b,004h		;6bed
L_6BEF:
	ld a,(de)			;6bef   ; que fases ha pisado
	or a			;6bf0
	ld (hl),05dh		;6bf1
	jp z,L_6BF8		;6bf3
	ld (hl),03ch		;6bf6
L_6BF8:
	inc hl			;6bf8
	inc de			;6bf9
	djnz L_6BEF		;6bfa   ; 4 veces
	ld hl,0d8dfh		;6bfc   ; (marcas de las fases 5 a 8)
	ld b,004h		;6bff
L_6C01:
	ld a,(de)			;6c01
	or a			;6c02
	ld (hl),05dh		;6c03
	jp z,L_6C0A		;6c05
	ld (hl),03ch		;6c08
L_6C0A:
	inc hl			;6c0a
	inc de			;6c0b
	djnz L_6C01		;6c0c   ; 4 veces
	ld a,(ix+00bh)		;6c0e   ; fase que se deja
	sub 031h		;6c11
	jp c,L_6C1F		;6c13
	ld hl,0c0bdh		;6c16   ; (fases pisadas)
	ld d,000h		;6c19
	ld e,a			;6c1b
	add hl,de			;6c1c
	ld (hl),001h		;6c1d
L_6C1F:
	ld a,(ix+00bh)		;6c1f   ; fase que se deja
	ld c,03ch		;6c22
	call pinta_fase		;6c24   ; la marca de una fase en el panel
	ld a,(ix+00dh)		;6c27   ; fase en la que se entra
	ld c,03dh		;6c2a
	call pinta_fase		;6c2c   ; la marca de una fase en el panel
	ld a,(ix+00dh)		;6c2f   ; fase en la que se entra
	sub 030h		;6c32
	ld (0c0bch),a		;6c34   ; apunta la fase
	push ix		;6c37
	call 00041h		;6c39   ; BIOS DISSCR - Inhibits the screen display | apaga la pantalla
	call rehace_habitacion		;6c3c   ; monta la habitacion de nuevo y la ensena
	pop ix		;6c3f
	ld a,(0c006h)		;6c41   ; color del suelo; 0 = jardin
	ld (0c0d3h),a		;6c44   ; apunta casilla de trabajo
	ld a,(ix+008h)		;6c47   ; color del suelo
	ld (0c006h),a		;6c4a   ; apunta color del suelo; 0 = jardin
	or a			;6c4d
	ld hl,0c000h		;6c4e   ; (el paso de andar (0 a 3))
	ld (0c007h),hl		;6c51   ; apunta juego de letras: 0xC000 casa, 0xD000 jardin
	jp nz,L_6C5D		;6c54
	ld hl,0d000h		;6c57
	ld (0c007h),hl		;6c5a   ; apunta juego de letras: 0xC000 casa, 0xD000 jardin
L_6C5D:
	push ix		;6c5d
	call sube_letras		;6c5f   ; sube los juegos de letras a los tres tercios de la pantalla y les pone el color de la fase
	call panel_arma		;6c62   ; el dibujo del arma elegida
	call pinta_chico		;6c65   ; los tres sprites del chico y sus dibujos
	ld a,(0c0d3h)		;6c68   ; casilla de trabajo
	push af			;6c6b
	call rehace_habitacion		;6c6c   ; monta la habitacion de nuevo y la ensena
	pop af			;6c6f
	ld (0c0d3h),a		;6c70   ; apunta casilla de trabajo
	call cartel		;6c73   ; el cartel de la habitacion
	pop ix		;6c76
	ld h,(ix+00ah)		;6c78   ; letras del panel
	ld l,(ix+009h)		;6c7b   ; letras del panel
	ld de,01984h		;6c7e   ; VRAM: fila 12, columna 4
	ld bc,00012h		;6c81   ; 18 bytes
	call sube_del_cartucho		;6c84   ; BC bytes de HL
	ld b,000h		;6c87
L_6C89:
	push bc			;6c89
	call pinta_chico		;6c8a   ; los tres sprites del chico y sus dibujos
	pop bc			;6c8d
	djnz L_6C89		;6c8e   ; 256 veces
	call rehace_habitacion		;6c90   ; monta la habitacion de nuevo y la ensena
	ld a,(0c006h)		;6c93   ; color del suelo; 0 = jardin
	or a			;6c96
	jp nz,L_6CA0		;6c97   ; si no es 0
	ld a,003h		;6c9a   ; melodia 3: el jardin
	call musica		;6c9c   ; pide una melodia
	ret			;6c9f
L_6CA0:
	ld a,005h		;6ca0   ; melodia 5: la casa
	call musica		;6ca2   ; pide una melodia
	ret			;6ca5
dibujos_direccion:		; Los tres dibujos del chico en una direccion
	ld hl,0dafdh		;6ca6   ; (la piel del chico)
	ld b,003h		;6ca9
L_6CAB:
	ld a,(de)			;6cab
	ld (hl),a			;6cac
	inc hl			;6cad
	inc hl			;6cae
	inc hl			;6caf
	inc hl			;6cb0
	inc de			;6cb1
	djnz L_6CAB		;6cb2   ; 3 veces
	ret			;6cb4
pinta_fase:		; La marca de una fase en el panel
	sub 030h		;6cb5
	ret z			;6cb7
	dec a			;6cb8
	ld hl,0d8dbh		;6cb9   ; (marcas de las fases 5 a 8)
	cp 004h		;6cbc
	jp nc,L_6CC4		;6cbe
	ld hl,0d8bfh		;6cc1   ; (marcas de las fases 1 a 4)
L_6CC4:
	ld d,000h		;6cc4
	ld e,a			;6cc6
	add hl,de			;6cc7
	ld (hl),c			;6cc8
	ret			;6cc9
mira_suelo:		; Las cuatro esquinas sobre un agujero: cae. En el centro, telarana u objeto
	xor a			;6cca
	ld (0c009h),a		;6ccb   ; apunta pisa la telarana
	ld d,002h		;6cce   ; las cuatro esquinas: arriba a la izquierda
	ld e,002h		;6cd0
	call letra_no_agujero		;6cd2   ; acarreo si esa letra no es de agujero
	jp c,L_6CFA		;6cd5   ; no es agujero
	ld d,00dh		;6cd8   ; arriba a la derecha
	ld e,002h		;6cda
	call letra_no_agujero		;6cdc   ; acarreo si esa letra no es de agujero
	jp c,L_6CFA		;6cdf   ; no es agujero
	ld d,00dh		;6ce2   ; abajo a la derecha
	ld e,00dh		;6ce4
	call letra_no_agujero		;6ce6   ; acarreo si esa letra no es de agujero
	jp c,L_6CFA		;6ce9   ; no es agujero
	ld d,002h		;6cec   ; abajo a la izquierda
	ld e,00dh		;6cee
	call letra_no_agujero		;6cf0   ; acarreo si esa letra no es de agujero
	jp c,L_6CFA		;6cf3   ; no es agujero
	call cae_agujero		;6cf6   ; las cuatro: cae
	ret			;6cf9
L_6CFA:
	ld d,008h		;6cfa   ; el centro del chico
	ld e,008h		;6cfc
	call letra_bajo_el_chico		;6cfe   ; la letra que hay a
	cp 0e6h		;6d01   ; telarana
	jp z,en_telarana		;6d03   ; sobre la telarana se anda a un cuarto y no se dispara
	cp 0ceh		;6d06   ; nada que coger
	ret c			;6d08
	cp 0e6h		;6d09
	ret nc			;6d0b
	ld b,a			;6d0c
	sub 0ceh		;6d0d   ; cual
	ld hl,06d22h		;6d0f
	and 0feh		;6d12
	ld e,a			;6d14
	sla a		;6d15
	ld d,000h		;6d17
	add hl,de			;6d19
	ld e,(hl)			;6d1a
	inc hl			;6d1b
	ld d,(hl)			;6d1c
	ex de,hl			;6d1d
	ld de,0ffffh		;6d1e   ; de donde quitarlo: una letra a la izquierda o arriba, segun la mitad
	jp (hl)			;6d21

; ----------------------------------------------------------------------
; DATOS tabla_coger: las doce rutinas de los objetos, por la letra (0xCE-0xE5,
;   de dos en dos)
;   0x6d22..0x6d3a  (24 bytes)
DATA_tabla_coger:
	defw 06d40h	; 6d22  -> coge_bola
	defw 06d56h	; 6d24  -> coge_cerezas
	defw 06d6ch	; 6d26  -> coge_frasco
	defw 06d88h	; 6d28  -> coge_cafe
	defw 06d9eh	; 6d2a  -> coge_arma
	defw 06dc3h	; 6d2c  -> coge_lampara
	defw 06de0h	; 6d2e  -> coge_cruz
	defw 06e27h	; 6d30  -> coge_bomba
	defw 06e06h	; 6d32  -> coge_gafas
	defw 06e45h	; 6d34  -> coge_bengalas
	defw 06e65h	; 6d36  -> coge_cuchillo
	defw 06e85h	; 6d38  -> coge_llave

; ======================================================================
; CODIGO 0x6d3a..0x725f  (1317 bytes)
; ======================================================================


en_telarana:		; Sobre la telarana se anda a un cuarto y no se dispara
	ld a,001h		;6d3a
	ld (0c009h),a		;6d3c   ; apunta pisa la telarana
	ret			;6d3f

; ----------------------------------------------------------------------
; =====  LO QUE HACE CADA OBJETO  =====
; ----------------------------------------------------------------------
coge_bola:		; Bola de cristal: una mas (hay siete) y su cartel
	ld c,a			;6d40
	ld a,0ceh		;6d41
	cp b			;6d43
	ld a,c			;6d44
	jr nz,L_6D4B		;6d45
	ld d,000h		;6d47
	ld e,0ffh		;6d49
L_6D4B:
	call borra_objeto		;6d4b   ; lo quita de la tabla de objetos y del suelo
	ld hl,0c0c7h		;6d4e   ; (bolas de cristal)
	inc (hl)			;6d51
	call cartel		;6d52   ; el cartel de la habitacion
	ret			;6d55
coge_cerezas:		; Cerezas: 10 de fuerza
	push af			;6d56
	ld a,00ah		;6d57   ; 10 de fuerza
	call suma_fuerza		;6d59   ; suma A
	pop af			;6d5c
	ld c,a			;6d5d
	ld a,0d0h		;6d5e
	cp b			;6d60
	ld a,c			;6d61
	jp nz,borra_objeto		;6d62   ; lo quita de la tabla de objetos y del suelo
	ld d,0ffh		;6d65
	ld e,000h		;6d67
	jp borra_objeto		;6d69   ; lo quita de la tabla de objetos y del suelo
coge_frasco:		; Frasco de medicina: 20 de fuerza y 2000 vueltas sin recibir dano
	push af			;6d6c
	ld a,014h		;6d6d   ; 20 de fuerza
	call suma_fuerza		;6d6f   ; suma A
	pop af			;6d72
	ld hl,007d0h		;6d73
	ld (0c0b8h),hl		;6d76   ; apunta vueltas que le quedan sin recibir dano
	ld c,a			;6d79
	ld a,0d2h		;6d7a
	cp b			;6d7c
	ld a,c			;6d7d
	jp nz,borra_objeto		;6d7e   ; lo quita de la tabla de objetos y del suelo
	ld d,0ffh		;6d81
	ld e,000h		;6d83
	jp borra_objeto		;6d85   ; lo quita de la tabla de objetos y del suelo
coge_cafe:		; Cafe: 50 de fuerza
	push af			;6d88
	ld a,032h		;6d89   ; 50 de fuerza
	call suma_fuerza		;6d8b   ; suma A
	pop af			;6d8e
	ld c,a			;6d8f
	ld a,0d4h		;6d90
	cp b			;6d92
	ld a,c			;6d93
	jp nz,borra_objeto		;6d94   ; lo quita de la tabla de objetos y del suelo
	ld d,0ffh		;6d97
	ld e,000h		;6d99
	jp borra_objeto		;6d9b   ; lo quita de la tabla de objetos y del suelo
coge_arma:		; El arma principal: un nivel mas
	ld hl,0c023h		;6d9e   ; (nivel del arma principal (1 a 4))
	inc (hl)			;6da1
	push af			;6da2
	ld a,(hl)			;6da3
	ld (0c01eh),a		;6da4   ; apunta arma elegida (0 = ninguna)
	ld a,062h		;6da7
	ld (0da1fh),a		;6da9   ; apunta hueco del arma principal
	ld a,063h		;6dac
	ld (0da20h),a		;6dae   ; apunta hueco del arma principal
	pop af			;6db1
	ld c,a			;6db2
	ld a,0d6h		;6db3
	cp b			;6db5
	ld a,c			;6db6
	jr nz,L_6DBD		;6db7
	ld d,000h		;6db9
	ld e,0ffh		;6dbb
L_6DBD:
	call borra_objeto		;6dbd   ; lo quita de la tabla de objetos y del suelo
	jp panel_arma		;6dc0   ; el dibujo del arma elegida
coge_lampara:		; Lampara: una mas
	ld c,a			;6dc3
	ld hl,0c0b2h		;6dc4   ; (las lamparas)
	inc (hl)			;6dc7
	ld a,064h		;6dc8
	ld (0da23h),a		;6dca   ; apunta hueco de la lampara
	ld a,065h		;6dcd
	ld (0da43h),a		;6dcf   ; apunta hueco de la lampara
	ld a,0d8h		;6dd2
	cp b			;6dd4
	ld a,c			;6dd5
	jp nz,borra_objeto		;6dd6   ; lo quita de la tabla de objetos y del suelo
	ld d,0ffh		;6dd9
	ld e,000h		;6ddb
	jp borra_objeto		;6ddd   ; lo quita de la tabla de objetos y del suelo
coge_cruz:		; Cruz: el dano, a la mitad, y el chico cambia de color
	ld c,a			;6de0
	ld a,001h		;6de1
	ld (0c0b3h),a		;6de3   ; apunta lleva la cruz
	ld a,066h		;6de6
	ld (0d9c2h),a		;6de8   ; apunta hueco de la cruz
	ld a,067h		;6deb
	ld (0d9e2h),a		;6ded   ; apunta hueco de la cruz
	ld a,00eh		;6df0
	ld (0db4eh),a		;6df2   ; apunta color de la ropa
	ld (0db06h),a		;6df5   ; apunta color del chico
	ld a,0dah		;6df8
	cp b			;6dfa
	ld a,c			;6dfb
	jp nz,borra_objeto		;6dfc   ; lo quita de la tabla de objetos y del suelo
	ld d,0ffh		;6dff
	ld e,000h		;6e01
	jp borra_objeto		;6e03   ; lo quita de la tabla de objetos y del suelo
coge_gafas:		; Gafas: se ve lo invisible
	ld c,a			;6e06
	ld a,001h		;6e07
	ld (0c0afh),a		;6e09   ; apunta lleva las gafas: se ve lo invisible
	ld (0c0b0h),a		;6e0c   ; apunta lleva las gafas: se distingue al jefe de verdad
	ld a,06ah		;6e0f
	ld (0d9e0h),a		;6e11   ; apunta hueco de las gafas
	ld a,06bh		;6e14
	ld (0d9e1h),a		;6e16   ; apunta hueco de las gafas
	ld a,0deh		;6e19
	cp b			;6e1b
	ld a,c			;6e1c
	jp nz,borra_objeto		;6e1d   ; lo quita de la tabla de objetos y del suelo
	ld d,000h		;6e20
	ld e,0ffh		;6e22
	jp borra_objeto		;6e24   ; lo quita de la tabla de objetos y del suelo
coge_bomba:		; Bomba (arma 5)
	ld c,a			;6e27
	ld a,001h		;6e28
	ld (0c02ah),a		;6e2a   ; apunta tiene la bomba
	ld a,068h		;6e2d
	ld (0da3fh),a		;6e2f   ; apunta hueco de la bomba
	ld a,069h		;6e32
	ld (0da40h),a		;6e34   ; apunta hueco de la bomba
	ld a,0dch		;6e37
	cp b			;6e39
	ld a,c			;6e3a
	jp nz,borra_objeto		;6e3b   ; lo quita de la tabla de objetos y del suelo
	ld d,000h		;6e3e
	ld e,0ffh		;6e40
	jp borra_objeto		;6e42   ; lo quita de la tabla de objetos y del suelo
coge_bengalas:		; Pistola de bengalas (arma 6)
	push af			;6e45
	ld a,001h		;6e46
	ld (0c02ch),a		;6e48   ; apunta tiene las bengalas
	ld a,06ch		;6e4b
	ld (0da21h),a		;6e4d   ; apunta hueco de las bengalas
	ld a,06dh		;6e50
	ld (0da22h),a		;6e52   ; apunta hueco de las bengalas
	pop af			;6e55
	ld c,a			;6e56
	ld a,0e0h		;6e57
	cp b			;6e59
	ld a,c			;6e5a
	jp nz,borra_objeto		;6e5b   ; lo quita de la tabla de objetos y del suelo
	ld d,000h		;6e5e
	ld e,0ffh		;6e60
	jp borra_objeto		;6e62   ; lo quita de la tabla de objetos y del suelo
coge_cuchillo:		; Cuchillo (arma 7)
	push af			;6e65
	ld a,001h		;6e66
	ld (0c02dh),a		;6e68   ; apunta tiene el cuchillo
	ld a,06eh		;6e6b
	ld (0da41h),a		;6e6d   ; apunta hueco del cuchillo
	ld a,06fh		;6e70
	ld (0da42h),a		;6e72   ; apunta hueco del cuchillo
	pop af			;6e75
	ld c,a			;6e76
	ld a,0e2h		;6e77
	cp b			;6e79
	ld a,c			;6e7a
	jp nz,borra_objeto		;6e7b   ; lo quita de la tabla de objetos y del suelo
	ld d,000h		;6e7e
	ld e,0ffh		;6e80
	jp borra_objeto		;6e82   ; lo quita de la tabla de objetos y del suelo
coge_llave:		; Una llave mas
	ld hl,0c002h		;6e85   ; (las llaves)
	inc (hl)			;6e88
	push af			;6e89
	ld a,060h		;6e8a
	ld (0d9c0h),a		;6e8c   ; apunta hueco de la llave
	ld a,061h		;6e8f
	ld (0d9c1h),a		;6e91   ; apunta hueco de la llave
	pop af			;6e94
	ld c,a			;6e95
	ld a,0e4h		;6e96
	cp b			;6e98
	ld a,c			;6e99
	jp nz,borra_objeto		;6e9a   ; lo quita de la tabla de objetos y del suelo
	ld d,000h		;6e9d
	ld e,0ffh		;6e9f
borra_objeto:		; Lo quita de la tabla de objetos y del suelo
	ld ix,0dbdfh		;6ea1   ; donde esta el chico, en letras
	ld iy,0dafbh		;6ea5   ; (Y del chico)
	ld l,(iy+000h)		;6ea9
	ld h,(iy+001h)		;6eac
	call a_letras		;6eaf   ; HL en puntos -> en letras
	inc h			;6eb2
	inc l			;6eb3
	inc l			;6eb4
	inc l			;6eb5
	inc h			;6eb6
	push af			;6eb7
	ld a,h			;6eb8
	add a,d			;6eb9
	ld h,a			;6eba
	ld a,l			;6ebb
	add a,e			;6ebc
	ld l,a			;6ebd
	pop af			;6ebe
	ld e,h			;6ebf
	ld d,000h		;6ec0
	ld h,d			;6ec2
	add hl,hl			;6ec3   ; fila por 76 mas columna
	add hl,hl			;6ec4
	push hl			;6ec5
	add hl,hl			;6ec6
	push hl			;6ec7
	add hl,hl			;6ec8
	add hl,hl			;6ec9
	add hl,hl			;6eca
	pop bc			;6ecb
	add hl,bc			;6ecc
	pop bc			;6ecd
	add hl,bc			;6ece
	add hl,de			;6ecf
	push hl			;6ed0
	ld hl,(0daf7h)		;6ed1   ; la habitacion
	ld bc,0012ch		;6ed4
	add hl,bc			;6ed7
	ex de,hl			;6ed8
	pop hl			;6ed9
L_6EDA:
	ld bc,00005h		;6eda   ; busca su ficha
	add ix,bc		;6edd
	ld b,a			;6edf
	ld a,(ix+000h)		;6ee0   ; habitacion
	cp e			;6ee3
	ld a,b			;6ee4
	jp nz,L_6EDA		;6ee5
	ld b,a			;6ee8
	ld a,(ix+001h)		;6ee9   ; habitacion
	cp d			;6eec
	ld a,b			;6eed
	jp nz,L_6EDA		;6eee
	ld b,a			;6ef1
	ld a,(ix+002h)		;6ef2   ; que objeto
	cp b			;6ef5
	ld a,b			;6ef6
	jp nz,L_6EDA		;6ef7
	ld b,a			;6efa
	ld a,(ix+003h)		;6efb   ; donde, en la rejilla
	cp l			;6efe
	ld a,b			;6eff
	jp nz,L_6EDA		;6f00
	ld b,a			;6f03
	ld a,(ix+004h)		;6f04   ; donde, en la rejilla
	cp h			;6f07
	ld a,b			;6f08
	jp nz,L_6EDA		;6f09
	xor a			;6f0c
	ld (ix+000h),a		;6f0d   ; habitacion
	ld (ix+001h),a		;6f10   ; habitacion
	call rehace_habitacion		;6f13   ; monta la habitacion de nuevo y la ensena
	ld a,007h		;6f16   ; se coge un objeto
	call ruido		;6f18   ; el efecto A
	ret			;6f1b
letra_no_agujero:		; Acarreo si esa letra no es de agujero
	call letra_bajo_el_chico		;6f1c   ; la letra que hay a
	cp 0f8h		;6f1f
	jp nc,L_6F26		;6f21   ; desde 0xF8 es agujero
	scf			;6f24
	ret			;6f25
L_6F26:
	or a			;6f26
	ret			;6f27

; ----------------------------------------------------------------------
; =====  LAS ARMAS  =====
; ----------------------------------------------------------------------
mueve_arma:		; El arma en el aire, el disparo nuevo y la tecla de cambiar
	ld a,(0c02bh)		;6f28   ; hay un arma en el aire?
	or a			;6f2b
	jp z,dispara		;6f2c   ; si es 0
	ld a,(0c025h)		;6f2f   ; como va el arma: 0 vuela, 1 choca, 5 ha dado
	or a			;6f32
	jp nz,estalla		;6f33   ; si no es 0
	ld a,(0c01eh)		;6f36   ; arma elegida (0 = ninguna)
	or a			;6f39
	jp z,cambia_arma		;6f3a   ; si es 0
	cp 001h		;6f3d   ; el cuchillo
	jp z,L_6FDE		;6f3f
	cp 007h		;6f42
	jp z,L_6FDE		;6f44
	cp 005h		;6f47   ; la bomba
	jp z,L_701D		;6f49
	ld a,(0db54h)		;6f4c   ; Y del arma
	ld hl,0c020h		;6f4f   ; (velocidad del disparo, Y)
	add a,(hl)			;6f52
	ld (0db54h),a		;6f53   ; apunta Y del arma
	ld a,(0db55h)		;6f56   ; X del arma
	inc hl			;6f59
	add a,(hl)			;6f5a
	ld (0db55h),a		;6f5b   ; apunta X del arma
	inc hl			;6f5e
	inc (hl)			;6f5f   ; un paso mas
	ld a,001h		;6f60
	ld (0c025h),a		;6f62   ; apunta como va el arma: 0 vuela, 1 choca, 5 ha dado
	ld a,(0c01eh)		;6f65   ; arma elegida (0 = ninguna)
	cp 002h		;6f68
	jp nz,L_6F73		;6f6a   ; arma elegida distinto de 2
	ld a,(hl)			;6f6d
	cp 00ch		;6f6e   ; el revolver solo llega a doce pasos
	jp nc,estalla		;6f70   ; la explosion
L_6F73:
	ld a,(0db54h)		;6f73   ; los bordes
	cp 00ah		;6f76
	jp c,estalla		;6f78   ; Y del arma menor de 10
	cp 0b8h		;6f7b
	jp nc,estalla		;6f7d   ; la explosion
	ld a,(0db55h)		;6f80   ; X del arma
	cp 00eh		;6f83
	jp c,estalla		;6f85   ; X del arma menor de 14
	cp 0c0h		;6f88
	jp nc,estalla		;6f8a   ; la explosion
	ld a,(0c006h)		;6f8d   ; color del suelo; 0 = jardin
	or a			;6f90
	jp nz,L_6FC3		;6f91   ; si no es 0
	ld a,(0db54h)		;6f94   ; Y del arma
	ld l,a			;6f97
	ld a,(0db55h)		;6f98   ; X del arma
	ld h,a			;6f9b
	call a_letras		;6f9c   ; HL en puntos -> en letras
	call letra_en		;6f9f   ; la letra de la copia de la pantalla en la fila L y la columna H
	cp 007h		;6fa2   ; en el jardin chocan con otras letras
	jp c,L_702E		;6fa4
	cp 01ah		;6fa7
	jp c,estalla		;6fa9   ; la explosion
	cp 070h		;6fac
	jp c,L_702E		;6fae
	cp 080h		;6fb1
	jp c,estalla		;6fb3   ; la explosion
	cp 0aah		;6fb6
	jp c,L_702E		;6fb8
	cp 0b8h		;6fbb
	jp c,estalla		;6fbd   ; la explosion
	jp L_702E		;6fc0
L_6FC3:
	ld a,(0db54h)		;6fc3   ; en la casa, solo con los cuadros y las paredes de arriba
	ld l,a			;6fc6
	ld a,(0db55h)		;6fc7   ; X del arma
	ld h,a			;6fca
	call a_letras		;6fcb   ; HL en puntos -> en letras
	call letra_en		;6fce   ; la letra de la copia de la pantalla en la fila L y la columna H
	cp 082h		;6fd1
	jp z,estalla		;6fd3   ; la explosion
	cp 084h		;6fd6
	jp z,estalla		;6fd8   ; la explosion
	jp L_702E		;6fdb
L_6FDE:
	ld hl,(0c02eh)		;6fde   ; dura cuatro vueltas
	dec hl			;6fe1
	ld (0c02eh),hl		;6fe2   ; apunta lo que le queda al golpe
	ld a,h			;6fe5
	or l			;6fe6
	jp z,arma_quieta		;6fe7   ; quita el arma del aire
	jp L_710F		;6fea
enciende_lampara:		; Arma 8: gasta una lampara y se hace la luz
	xor a			;6fed
	ld (0c02bh),a		;6fee   ; apunta hay un arma en el aire
	ld a,(0c0b1h)		;6ff1   ; 1 de noche, 3 acaba de encender la lampara
	cp 001h		;6ff4
	jp nz,cambia_arma		;6ff6   ; 1 de noche, 3 acaba de encender la lampara distinto de 1
	ld a,(0c0b2h)		;6ff9   ; las lamparas
	dec a			;6ffc
	ld (0c0b2h),a		;6ffd   ; la gasta
	jr nz,L_7015		;7000
	ld a,03fh		;7002   ; era la ultima: fuera del panel
	ld (0da23h),a		;7004   ; apunta hueco de la lampara
	ld (0da43h),a		;7007   ; apunta hueco de la lampara
	call sube_pantalla		;700a   ; la copia de la pantalla
	ld a,003h		;700d
	ld (0c0b1h),a		;700f   ; apunta 1 de noche, 3 acaba de encender la lampara
	jp L_71E1		;7012
L_7015:
	ld a,003h		;7015
	ld (0c0b1h),a		;7017   ; apunta 1 de noche, 3 acaba de encender la lampara
	jp cambia_arma		;701a   ; GRAPH o el boton 2: el arma siguiente que se tenga
L_701D:
	ld hl,(0c02eh)		;701d   ; la bomba espera 150 vueltas
	dec hl			;7020
	ld (0c02eh),hl		;7021   ; apunta lo que le queda al golpe
	ld a,h			;7024
	or l			;7025
	ld a,005h		;7026
	ld (0c025h),a		;7028   ; apunta como va el arma: 0 vuela, 1 choca, 5 ha dado
	jp z,estalla		;702b   ; la explosion
L_702E:
	xor a			;702e
	ld (0c025h),a		;702f   ; apunta como va el arma: 0 vuela, 1 choca, 5 ha dado
	jp cambia_arma		;7032   ; GRAPH o el boton 2: el arma siguiente que se tenga
estalla:		; La explosion: tres dibujos y se acaba
	ld a,(0c026h)		;7035   ; dibujo de la explosion
	or a			;7038
	jr nz,L_7048		;7039   ; si no es 0
	ld a,(0c025h)		;703b   ; como va el arma: 0 vuela, 1 choca, 5 ha dado
	cp 001h		;703e
	jp z,L_7082		;7040   ; como va el arma = 1
	cp 005h		;7043
	jp z,L_7082		;7045
L_7048:
	dec a			;7048
	ld h,000h		;7049
	ld l,a			;704b
	add hl,hl			;704c
	add hl,hl			;704d
	add hl,hl			;704e
	add hl,hl			;704f   ; 32 bytes por dibujo
	add hl,hl			;7050
	ld de,0fb00h		;7051
	add hl,de			;7054
	ld de,03860h		;7055   ; VRAM: el dibujo de sprite 0x0C
	ld bc,00020h		;7058   ; 32 bytes
	call sube_del_cartucho		;705b   ; BC bytes de HL
	ld a,(0c026h)		;705e   ; dibujo de la explosion
	inc a			;7061
	ld (0c026h),a		;7062   ; apunta dibujo de la explosion
	cp 003h		;7065   ; tres dibujos
	jr nz,L_7074		;7067
	ld a,(0c025h)		;7069   ; como va el arma: 0 vuela, 1 choca, 5 ha dado
	inc a			;706c
	ld (0c025h),a		;706d   ; apunta como va el arma: 0 vuela, 1 choca, 5 ha dado
	xor a			;7070
	ld (0c026h),a		;7071   ; apunta dibujo de la explosion
L_7074:
	ld a,(0c025h)		;7074   ; como va el arma: 0 vuela, 1 choca, 5 ha dado
	cp 004h		;7077
	jp z,arma_quieta		;7079   ; como va el arma = 4
	cp 009h		;707c
	jp z,arma_quieta		;707e   ; quita el arma del aire
	ret			;7081
L_7082:
	push af			;7082
	ld a,(0c026h)		;7083   ; dibujo de la explosion
	or a			;7086
	jr nz,L_708E		;7087   ; si no es 0
	ld a,001h		;7089   ; el arma estalla
	call ruido		;708b   ; el efecto A
L_708E:
	ld a,(0db54h)		;708e   ; centrada
	sub 007h		;7091
	ld (0db54h),a		;7093   ; apunta Y del arma
	ld a,(0db55h)		;7096   ; X del arma
	sub 007h		;7099
	ld (0db55h),a		;709b   ; apunta X del arma
	pop af			;709e
	push af			;709f
	add a,006h		;70a0
	ld (0db57h),a		;70a2   ; apunta color del arma
	pop af			;70a5
	jp L_7048		;70a6   ; otra vuelta
arma_quieta:		; Quita el arma del aire
	xor a			;70a9
	ld (0c022h),a		;70aa   ; apunta pasos que lleva volando
	ld (0c025h),a		;70ad   ; apunta como va el arma: 0 vuela, 1 choca, 5 ha dado
	ld (0c02bh),a		;70b0   ; apunta hay un arma en el aire
	ld a,0d1h		;70b3   ; Y = 0xD1: fuera de la pantalla
	ld (0db54h),a		;70b5   ; apunta Y del arma
	ld a,001h		;70b8
	ld (0db57h),a		;70ba   ; apunta color del arma
	jp cambia_arma		;70bd   ; GRAPH o el boton 2: el arma siguiente que se tenga
dispara:		; Boton recien apretado: sale el arma, si se puede
	ld a,(0c009h)		;70c0   ; en la telarana no se dispara
	or a			;70c3
	jp nz,cambia_arma		;70c4   ; si no es 0
	call lee_disparo		;70c7   ; espacio o boton 1
	or a			;70ca
	jp nz,L_70D5		;70cb   ; apretado
	xor a			;70ce
	ld (0c030h),a		;70cf   ; apunta el boton sigue apretado
	jp cambia_arma		;70d2   ; GRAPH o el boton 2: el arma siguiente que se tenga
L_70D5:
	ld a,(0c030h)		;70d5   ; con el boton apretado no sale otra
	or a			;70d8
	jp nz,cambia_arma		;70d9   ; si no es 0
	ld a,(0c01eh)		;70dc   ; sin arma
	or a			;70df
	jp z,cambia_arma		;70e0   ; si es 0
	ld a,(0c006h)		;70e3   ; en el jardin no hay bombas
	or a			;70e6
	jr nz,L_70F1		;70e7   ; si no es 0
	ld a,(0c01eh)		;70e9   ; arma elegida (0 = ninguna)
	cp 005h		;70ec
	jp z,cambia_arma		;70ee   ; arma elegida = 5
L_70F1:
	ld a,001h		;70f1
	ld (0c02bh),a		;70f3   ; apunta hay un arma en el aire
	ld (0c030h),a		;70f6   ; apunta el boton sigue apretado
	ld a,(0c01eh)		;70f9   ; arma elegida (0 = ninguna)
	cp 001h		;70fc
	jr z,L_7109		;70fe   ; arma elegida = 1
	cp 008h		;7100
	jp z,enciende_lampara		;7102   ; arma 8: gasta una lampara y se hace la luz
	cp 007h		;7105
	jr nz,L_710F		;7107
L_7109:
	ld hl,00004h		;7109
	ld (0c02eh),hl		;710c   ; apunta lo que le queda al golpe
L_710F:
	ld a,(0c01eh)		;710f   ; la ficha del arma
	dec a			;7112
	ld l,a			;7113
	ld h,000h		;7114
	push hl			;7116
	add hl,hl			;7117   ; tres bytes
	pop de			;7118
	add hl,de			;7119
	ld de,0737eh		;711a
	add hl,de			;711d
	ex de,hl			;711e
	inc a			;711f
	cp 001h		;7120
	jp z,L_715D		;7122
	cp 007h		;7125
	jp z,L_715D		;7127
	cp 005h		;712a
	jp z,L_7191		;712c
	push de			;712f
	ld a,(0db0bh)		;7130   ; a donde mira el chico
	ld l,a			;7133
	ld h,000h		;7134
	ld de,0734ah		;7136
	add hl,hl			;7139
	add hl,hl			;713a
	add hl,de			;713b
	ld a,(0dafbh)		;713c   ; Y del chico
	add a,(hl)			;713f
	ld (0db54h),a		;7140   ; apunta Y del arma
	inc hl			;7143
	ld a,(0dafch)		;7144   ; X del chico
	add a,(hl)			;7147
	ld (0db55h),a		;7148   ; apunta X del arma
	inc hl			;714b
	ld a,(hl)			;714c
	ld (0c020h),a		;714d   ; apunta velocidad del disparo, Y
	inc hl			;7150
	ld a,(hl)			;7151
	ld (0c021h),a		;7152   ; apunta velocidad del disparo, X
	xor a			;7155
	ld (0c022h),a		;7156   ; apunta pasos que lleva volando
	pop de			;7159
	jp L_71A3		;715a
L_715D:
	push de			;715d
	ld a,(0db0bh)		;715e   ; a donde mira el chico
	ld de,0736ch		;7161
	ld l,a			;7164
	ld h,000h		;7165
	add hl,hl			;7167   ; por la direccion
	add hl,de			;7168
	ld a,(0dafbh)		;7169   ; Y del chico
	add a,(hl)			;716c
	ld (0db54h),a		;716d   ; apunta Y del arma
	inc hl			;7170
	ld a,(0dafch)		;7171   ; X del chico
	add a,(hl)			;7174
	ld (0db55h),a		;7175   ; apunta X del arma
	pop de			;7178
	ex de,hl			;7179
	ld e,(hl)			;717a
	inc hl			;717b
	ld d,(hl)			;717c
	inc hl			;717d
	ld a,(hl)			;717e
	push af			;717f
	ld a,(0db0bh)		;7180   ; a donde mira el chico
	dec a			;7183
	ld l,a			;7184
	ld h,000h		;7185
	add hl,hl			;7187
	add hl,hl			;7188
	add hl,hl			;7189   ; un dibujo por direccion
	add hl,hl			;718a
	add hl,hl			;718b
	add hl,de			;718c
	pop af			;718d
	jp L_71AA		;718e
L_7191:
	ld hl,00096h		;7191   ; 150 vueltas
	ld (0c02eh),hl		;7194   ; apunta lo que le queda al golpe
	ld a,(0dafbh)		;7197   ; Y del chico
	ld (0db54h),a		;719a   ; apunta Y del arma
	ld a,(0dafch)		;719d   ; X del chico
	ld (0db55h),a		;71a0   ; apunta X del arma
L_71A3:
	ex de,hl			;71a3
	ld e,(hl)			;71a4
	inc hl			;71a5
	ld d,(hl)			;71a6
	inc hl			;71a7
	ld a,(hl)			;71a8
	ex de,hl			;71a9
L_71AA:
	ld (0db57h),a		;71aa   ; apunta color del arma
	ld de,03860h		;71ad   ; VRAM: el dibujo de sprite 0x0C
	ld bc,00020h		;71b0   ; 32 bytes
	call sube_del_cartucho		;71b3   ; BC bytes de HL
	xor a			;71b6
	call ruido		;71b7   ; el efecto A
cambia_arma:		; GRAPH o el boton 2: el arma siguiente que se tenga
	ld a,003h		;71ba   ; boton 2 del mando 1
	call 000d8h		;71bc   ; BIOS GTTRIG - Returns current trigger status | el boton
	push af			;71bf
	ld a,006h		;71c0   ; la fila de GRAPH
	call 00141h		;71c2   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | una fila del teclado
	and 004h		;71c5   ; su bit
	xor 004h		;71c7
	pop bc			;71c9
	or b			;71ca
	jp nz,L_71D2		;71cb
	ld (0c031h),a		;71ce   ; apunta la tecla de cambiar sigue apretada
	ret			;71d1
L_71D2:
	ld a,(0c031h)		;71d2   ; la tecla de cambiar sigue apretada
	or a			;71d5
	ret nz			;71d6   ; si no es 0
	ld a,001h		;71d7
	ld (0c031h),a		;71d9   ; apunta la tecla de cambiar sigue apretada
	ld a,(0c02bh)		;71dc   ; hay un arma en el aire
	or a			;71df
	ret nz			;71e0   ; si no es 0
L_71E1:
	ld b,009h		;71e1   ; nueve a probar
L_71E3:
	push bc			;71e3
	ld a,(0c01eh)		;71e4   ; arma elegida (0 = ninguna)
	inc a			;71e7
	cp 009h		;71e8   ; pasada la 8, a la 0
	jr nz,L_71ED		;71ea
	xor a			;71ec
L_71ED:
	ld (0c01eh),a		;71ed   ; apunta arma elegida (0 = ninguna)
	call tiene_arma		;71f0   ; acarreo si el arma 0xC01E la tiene el chico
	pop bc			;71f3
	jr c,panel_arma		;71f4
	djnz L_71E3		;71f6   ; 9 veces
	ret			;71f8
panel_arma:		; El dibujo del arma elegida, iluminado en el panel
	ld a,(0c01eh)		;71f9   ; arma elegida (0 = ninguna)
	or a			;71fc
	ret z			;71fd   ; si es 0
	dec a			;71fe
	ld l,a			;71ff
	ld h,000h		;7200
	add hl,hl			;7202   ; donde esta su dibujo
	ld de,0725fh		;7203
	add hl,de			;7206
	ld e,(hl)			;7207
	inc hl			;7208
	ld d,(hl)			;7209
	ex de,hl			;720a
	push hl			;720b
	call quita_gancho		;720c   ; quita la interrupcion del juego
	ld hl,0c310h		;720f   ; todos los dibujos, como estaban
	ld de,03310h		;7212   ; VRAM: el color de la letra 0x62, tercio 3
	ld bc,00070h		;7215   ; 112 bytes
	call sube_del_cartucho		;7218   ; BC bytes de HL
	ld a,(0c023h)		;721b   ; nivel del arma principal (1 a 4)
	dec a			;721e
	ld l,a			;721f
	ld h,000h		;7220
	add hl,hl			;7222
	add hl,hl			;7223
	ld de,0726fh		;7224
	add hl,de			;7227
	push hl			;7228
	pop ix		;7229
	ld l,(ix+000h)		;722b   ; dibujo del panel
	ld h,(ix+001h)		;722e   ; dibujo del panel
	ld (0c0d3h),hl		;7231   ; apunta casilla de trabajo
	ld l,(ix+002h)		;7234   ; dibujo del siguiente
	ld h,(ix+003h)		;7237   ; dibujo del siguiente
	ld (0c0d5h),hl		;723a   ; apunta casilla de trabajo
	call dibujo_del_nivel		;723d   ; los dibujos del arma arrojadiza de este nivel
	pop hl			;7240
	call quita_gancho		;7241   ; quita la interrupcion del juego
	ld b,010h		;7244
L_7246:
	call 0004ah		;7246   ; BIOS RDVRM - Reads the content of VRAM | el papel blanco, a verde: esa es la elegida
	ld c,a			;7249
	and 00fh		;724a
	cp 00fh		;724c
	jr nz,L_7258		;724e
	ld a,c			;7250
	and 0f0h		;7251
	or 003h		;7253
	call 0004dh		;7255   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
L_7258:
	inc hl			;7258
	djnz L_7246		;7259   ; 16 veces
	call pon_gancho		;725b   ; engancha la interrupcion del juego
	ret			;725e

; ----------------------------------------------------------------------
; DATOS vram_arma: donde estan en la VRAM los colores del dibujo del panel de
;   cada arma
;   0x725f..0x726f  (16 bytes)
DATA_vram_arma:
	defw 03310h	; 725f
	defw 03310h	; 7261
	defw 03310h	; 7263
	defw 03310h	; 7265
	defw 03340h	; 7267
	defw 03360h	; 7269
	defw 03370h	; 726b
	defw 03320h	; 726d

; ----------------------------------------------------------------------
; DATOS dibujo_arma: por nivel del arma principal: de donde sale el dibujo del
;   panel (mas 0x0600 el color y 0x0A80 el dibujo) y el del siguiente que se
;   encuentre
;   0x726f..0x727f  (16 bytes)
DATA_dibujo_arma:
	defw 00000h,00450h	; 726f  -> DATA_ret_de_la_bios 0x0450
	defw 00420h,00460h	; 7273
	defw 00430h,00470h	; 7277
	defw 00440h,00000h	; 727b  -> 0x0440 DATA_ret_de_la_bios

; ======================================================================
; CODIGO 0x727f..0x734e  (207 bytes)
; ======================================================================


tiene_arma:		; Acarreo si el arma 0xC01E la tiene el chico
	ld a,(0c01eh)		;727f   ; arma elegida (0 = ninguna)
	or a			;7282
	ret z			;7283   ; si es 0
	cp 005h		;7284   ; de la 1 a la 4: el nivel
	jr c,L_72A0		;7286
	jr z,L_72AC		;7288
	cp 006h		;728a
	jr z,L_72B3		;728c
	cp 007h		;728e
	jr z,L_7299		;7290
	ld a,(0c0b2h)		;7292   ; las lamparas
	or a			;7295
	ret z			;7296   ; si es 0
	jr L_72B8		;7297
L_7299:
	ld a,(0c02dh)		;7299   ; tiene el cuchillo
	or a			;729c
	ret z			;729d   ; si es 0
	jr L_72B8		;729e
L_72A0:
	ld a,(0c023h)		;72a0   ; nivel del arma principal (1 a 4)
	ld b,a			;72a3
	ld a,(0c01eh)		;72a4   ; arma elegida (0 = ninguna)
	cp b			;72a7
	jr z,L_72B8		;72a8
	or a			;72aa
	ret			;72ab
L_72AC:
	ld a,(0c02ah)		;72ac   ; tiene la bomba
	or a			;72af
	ret z			;72b0   ; si es 0
	jr L_72B8		;72b1
L_72B3:
	ld a,(0c02ch)		;72b3   ; tiene las bengalas
	or a			;72b6
	ret z			;72b7   ; si es 0
L_72B8:
	scf			;72b8
	ret			;72b9
dibujo_del_nivel:		; Los dibujos del arma arrojadiza de este nivel, en el panel y en el suelo
	ld hl,(0c0d3h)		;72ba   ; casilla de trabajo
	ld a,h			;72bd
	or l			;72be
	jr z,L_72DE		;72bf
	ld de,00600h		;72c1   ; VRAM: el dibujo de la letra 0xC0, tercio 1
	add hl,de			;72c4
	ld de,03310h		;72c5   ; VRAM: el color de la letra 0x62, tercio 3
	ld bc,00010h		;72c8   ; 16 bytes
	call sube_de_pagina_0		;72cb   ; BC bytes de la pagina 0 a la VRAM
	ld hl,(0c0d3h)		;72ce   ; casilla de trabajo
	ld de,00a80h		;72d1   ; VRAM: el dibujo de la letra 0x50, tercio 2
	add hl,de			;72d4
	ld de,01310h		;72d5   ; VRAM: el dibujo de la letra 0x62, tercio 3
	ld bc,00010h		;72d8   ; 16 bytes
	call sube_de_pagina_0		;72db   ; BC bytes de la pagina 0 a la VRAM
L_72DE:
	ld hl,(0c0d5h)		;72de   ; casilla de trabajo
	ld a,h			;72e1
	or l			;72e2
	ret z			;72e3
	ld de,00a80h		;72e4
	add hl,de			;72e7
	ld de,006b0h		;72e8   ; VRAM: el dibujo de la letra 0xD6, tercio 1
	ld b,003h		;72eb
L_72ED:
	push bc			;72ed   ; los tres tercios
	push hl			;72ee
	push de			;72ef
	ld bc,00010h		;72f0   ; 16 bytes
	call sube_de_pagina_0		;72f3   ; BC bytes de la pagina 0 a la VRAM
	pop hl			;72f6
	ld bc,00800h		;72f7
	add hl,bc			;72fa
	ex de,hl			;72fb
	pop hl			;72fc
	pop bc			;72fd
	djnz L_72ED		;72fe   ; 3 veces
	ld hl,(0c0d5h)		;7300   ; casilla de trabajo
	ld de,00600h		;7303
	add hl,de			;7306
	ld de,026b0h		;7307
	ld b,003h		;730a
L_730C:
	push bc			;730c
	push hl			;730d
	push de			;730e
	ld b,010h		;730f
L_7311:
	push bc			;7311
	call lee_pagina_0		;7312   ; el byte de
	ld b,a			;7315
	and 00fh		;7316   ; papel transparente: el del suelo
	or a			;7318
	jr nz,L_7324		;7319
	ld a,b			;731b
	and 0f0h		;731c
	ld b,a			;731e
	ld a,(0c006h)		;731f   ; color del suelo; 0 = jardin
	or b			;7322
	ld b,a			;7323
L_7324:
	ld a,b			;7324
	ex de,hl			;7325
	call 0004dh		;7326   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	ex de,hl			;7329
	inc hl			;732a
	inc de			;732b
	pop bc			;732c
	djnz L_7311		;732d   ; 16 veces
	pop hl			;732f
	ld bc,00800h		;7330
	add hl,bc			;7333
	ex de,hl			;7334
	pop hl			;7335
	pop bc			;7336
	djnz L_730C		;7337   ; 3 veces
	ret			;7339
sube_de_pagina_0:		; BC bytes de la pagina 0 a la VRAM
	call un_byte_a_vram		;733a   ; un byte de la pagina 0 a la VRAM
	inc hl			;733d
	inc de			;733e
	dec bc			;733f
	ld a,b			;7340
	or c			;7341
	jr nz,sube_de_pagina_0		;7342
	ret			;7344
un_byte_a_vram:		; Un byte de la pagina 0 a la VRAM
	call lee_pagina_0		;7345   ; el byte de
	ex de,hl			;7348
	call 0004dh		;7349   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	ex de,hl			;734c
	ret			;734d

; ----------------------------------------------------------------------
; DATOS salida_disparo: por direccion: desde donde sale (Y, X) y a que
;   velocidad (Y, X)
;   0x734e..0x736e  (32 bytes)
DATA_salida_disparo:
	defb 0f8h,008h,0f9h,000h	; 734e
	defb 000h,010h,0fbh,005h	; 7352
	defb 008h,010h,000h,007h	; 7356
	defb 010h,008h,005h,005h	; 735a
	defb 010h,000h,007h,000h	; 735e
	defb 008h,0f8h,005h,0fbh	; 7362
	defb 000h,0f8h,000h,0f9h	; 7366
	defb 0f8h,000h,0fbh,0fbh	; 736a

; ----------------------------------------------------------------------
; DATOS salida_golpe: por direccion: donde se pone el hacha o el cuchillo
;   0x736e..0x737e  (16 bytes)
DATA_salida_golpe:
	defb 0f0h,004h	; 736e
	defb 0f4h,010h	; 7370
	defb 004h,010h	; 7372
	defb 010h,00ch	; 7374
	defb 010h,0fbh	; 7376
	defb 00ch,0f0h	; 7378
	defb 0fch,0f0h	; 737a
	defb 0f0h,0f4h	; 737c

; ----------------------------------------------------------------------
; DATOS sprite_arma: por arma: direccion del dibujo y color
;   0x737e..0x7393  (21 bytes)
DATA_sprite_arma:
	defb 0c0h,0f2h,001h	; 737e
	defb 000h,0e8h,001h	; 7381
	defb 000h,0e8h,001h	; 7384
	defb 020h,0e8h,001h	; 7387
	defb 020h,0e8h,001h	; 738a
	defb 0e0h,0f9h,008h	; 738d
	defb 060h,0feh,00eh	; 7390

; ======================================================================
; CODIGO 0x7393..0x7a68  (1749 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  GOLPES: QUIEN DA A QUIEN  =====
; ----------------------------------------------------------------------
golpes:		; Parpadeo del chico y los golpes de cada grupo
	ld de,(0c0b8h)		;7393   ; vueltas que le quedan sin recibir dano
	ld hl,0db06h		;7397   ; (color del chico)
	ld a,d			;739a
	or e			;739b
	jp z,L_73B3		;739c
	dec de			;739f   ; una menos
	ld (0c0b8h),de		;73a0   ; apunta vueltas que le quedan sin recibir dano
	ld a,d			;73a4
	or e			;73a5
	jp nz,L_73A9		;73a6
L_73A9:
	bit 0,e		;73a9   ; una vuelta de cada dos, otro color
	jp z,L_73B3		;73ab
	ld (hl),009h		;73ae
	jp L_73B7		;73b0
L_73B3:
	ld a,(0db4eh)		;73b3   ; color de la ropa
	ld (hl),a			;73b6
L_73B7:
	call pinta_chico		;73b7   ; el chico
	ld hl,0c034h		;73ba   ; una pareja de banderas por clase
	ld a,(hl)			;73bd
	or a			;73be
	push hl			;73bf
	call nz,golpes_murcielagos		;73c0   ; 10 de dano
	pop hl			;73c3
	inc hl			;73c4
	inc hl			;73c5
	ld a,(hl)			;73c6
	or a			;73c7
	push hl			;73c8
	call nz,golpes_ratones		;73c9   ; 10 de dano
	pop hl			;73cc
	inc hl			;73cd
	inc hl			;73ce
	ld a,(hl)			;73cf
	or a			;73d0
	push hl			;73d1
	call nz,golpes_calavera		;73d2   ; 20 de dano
	pop hl			;73d5
	inc hl			;73d6
	inc hl			;73d7
	ld a,(hl)			;73d8
	or a			;73d9
	push hl			;73da
	call nz,golpes_esqueleto		;73db   ; crias
	pop hl			;73de
	inc hl			;73df
	inc hl			;73e0
	ld a,(hl)			;73e1
	or a			;73e2
	push hl			;73e3
	call nz,golpes_tijeras		;73e4   ; tijera
	pop hl			;73e7
	inc hl			;73e8
	inc hl			;73e9
	ld a,(hl)			;73ea
	or a			;73eb
	push hl			;73ec
	call nz,golpes_hacha		;73ed   ; hacha
	pop hl			;73f0
	inc hl			;73f1
	inc hl			;73f2
	ld a,(hl)			;73f3
	or a			;73f4
	push hl			;73f5
	call nz,golpes_marlin		;73f6   ; no hace dano
	pop hl			;73f9
	inc hl			;73fa
	inc hl			;73fb
	ld a,(hl)			;73fc
	or a			;73fd
	push hl			;73fe
	call nz,golpes_escorpiones		;73ff   ; 20 de dano
	pop hl			;7402
	inc hl			;7403
	inc hl			;7404
	ld a,(hl)			;7405
	or a			;7406
	push hl			;7407
	call nz,golpes_arana		;7408   ; 20 de dano
	pop hl			;740b
	inc hl			;740c
	inc hl			;740d
	ld a,(hl)			;740e
	or a			;740f
	push hl			;7410
	call nz,golpes_mano		;7411   ; no quita de golpe
	pop hl			;7414
	inc hl			;7415
	inc hl			;7416
	ld a,(hl)			;7417
	or a			;7418
	push hl			;7419
	call nz,golpes_soldados		;741a   ; 25 de dano
	pop hl			;741d
	inc hl			;741e
	inc hl			;741f
	ld a,(hl)			;7420
	or a			;7421
	push hl			;7422
	call nz,golpes_duende		;7423   ; 20 de dano
	pop hl			;7426
	inc hl			;7427
	inc hl			;7428
	ld a,(hl)			;7429
	or a			;742a
	push hl			;742b
	call nz,golpes_calvos		;742c   ; 30 de dano
	pop hl			;742f
	inc hl			;7430
	inc hl			;7431
	ld a,(hl)			;7432
	or a			;7433
	push hl			;7434
	call nz,golpes_peludos		;7435   ; 50 de dano
	pop hl			;7438
	inc hl			;7439
	inc hl			;743a
	ld a,(hl)			;743b
	or a			;743c
	push hl			;743d
	call nz,golpes_bigben		;743e   ; 100 de dano
	pop hl			;7441
	inc hl			;7442
	inc hl			;7443
	inc hl			;7444
	inc hl			;7445
	inc hl			;7446
	inc hl			;7447
	inc hl			;7448
	ld a,(hl)			;7449
	push hl			;744a
	or a			;744b
	call nz,golpes_jimmy		;744c   ; tocarle es el final
	pop hl			;744f
	inc hl			;7450
	ld a,(hl)			;7451
	or a			;7452
	push hl			;7453
	call nz,golpes_tanque_verde		;7454   ; 100 de dano y otros 100; 500 puntos
	pop hl			;7457
	inc hl			;7458
	ld a,(hl)			;7459
	or a			;745a
	call nz,golpes_tanque_gris		;745b   ; 100 de dano
	ret			;745e
golpes_murcielagos:		; 10 de dano; caen al primer golpe; 5 puntos
	ld hl,(0c063h)		;745f   ; sprites de los murcielagos
	inc hl			;7462
	ld b,00ah		;7463
L_7465:
	push bc			;7465
	ld d,(hl)			;7466
	inc hl			;7467
	ld e,(hl)			;7468
	dec hl			;7469
	push de			;746a
	pop bc			;746b
	ld a,b			;746c
	add a,008h		;746d   ; el recuadro: 8 de alto
	ld b,a			;746f
	ld a,c			;7470
	add a,00ch		;7471   ; y 12 de ancho
	ld c,a			;7473
	call arma_toca		;7474   ; el arma en el aire contra el recuadro DE-BC
	jp nc,L_748A		;7477   ; fuera
	ld a,0d1h		;747a   ; Y = 0xD1: fuera de la pantalla
	ld (hl),a			;747c
	ld a,005h		;747d
	ld (0c025h),a		;747f   ; apunta como va el arma: 0 vuela, 1 choca, 5 ha dado
	push hl			;7482
	ld hl,00005h		;7483   ; 5 puntos
	call suma_puntos		;7486   ; suma HL puntos
	pop hl			;7489
L_748A:
	call chico_toca		;748a   ; el chico contra el recuadro DE-BC
	ld a,0f6h		;748d   ; -10 de fuerza
	call c,recibe		;748f   ; golpe
	ld de,00005h		;7492   ; el sprite siguiente
	add hl,de			;7495
	pop bc			;7496
	djnz L_7465		;7497   ; 10 veces
	ld hl,(0c063h)		;7499   ; sprites de los murcielagos
	inc hl			;749c
	ld b,00ah		;749d
	ld de,00005h		;749f   ; el sprite siguiente
	ld a,0d1h		;74a2   ; Y = 0xD1: fuera de la pantalla
L_74A4:
	cp (hl)			;74a4   ; queda alguno?
	ret nz			;74a5
	add hl,de			;74a6
	djnz L_74A4		;74a7   ; 10 veces
	xor a			;74a9
	ld (0c034h),a		;74aa   ; apunta banderas de los grupos
	ld a,002h		;74ad   ; un enemigo cae
	call ruido		;74af   ; el efecto A
	xor a			;74b2
	jp grupo_acabado		;74b3   ; se ha acabado un grupo
golpes_ratones:		; 10 de dano; caen al primer golpe; 5 puntos
	ld hl,(0c067h)		;74b6   ; sprites de los ratones
	inc hl			;74b9
	ld b,004h		;74ba
L_74BC:
	push bc			;74bc
	ld d,(hl)			;74bd
	inc hl			;74be
	ld e,(hl)			;74bf
	dec hl			;74c0
	push de			;74c1
	pop bc			;74c2
	push hl			;74c3
	pop ix		;74c4
	bit 4,(ix+003h)		;74c6   ; de pie o de lado
	push af			;74ca
	ld a,b			;74cb
	add a,007h		;74cc
	ld b,a			;74ce
	ld a,c			;74cf
	add a,00dh		;74d0
	ld c,a			;74d2
	pop af			;74d3
	jp z,L_74DF		;74d4
	ld a,b			;74d7
	add a,006h		;74d8
	ld b,a			;74da
	ld a,c			;74db
	sub 006h		;74dc
	ld c,a			;74de
L_74DF:
	call arma_toca		;74df   ; el arma en el aire contra el recuadro DE-BC
	jp nc,L_74F5		;74e2   ; no le ha dado
	ld a,0d1h		;74e5   ; Y = 0xD1: fuera de la pantalla
	ld (hl),a			;74e7
	ld a,005h		;74e8
	ld (0c025h),a		;74ea   ; apunta como va el arma: 0 vuela, 1 choca, 5 ha dado
	push hl			;74ed
	ld hl,00005h		;74ee   ; 5 puntos
	call suma_puntos		;74f1   ; suma HL puntos
	pop hl			;74f4
L_74F5:
	call chico_toca		;74f5   ; el chico contra el recuadro DE-BC
	ld a,0f6h		;74f8   ; -10 de fuerza
	call c,recibe		;74fa   ; golpe
	ld de,00005h		;74fd   ; el sprite siguiente
	add hl,de			;7500
	pop bc			;7501
	djnz L_74BC		;7502   ; 4 veces
	ld hl,(0c067h)		;7504   ; sprites de los ratones
	inc hl			;7507
	ld b,004h		;7508
	ld de,00005h		;750a   ; el sprite siguiente
	ld a,0d1h		;750d   ; Y = 0xD1: fuera de la pantalla
L_750F:
	cp (hl)			;750f
	ret nz			;7510
	add hl,de			;7511
	djnz L_750F		;7512   ; 4 veces
	xor a			;7514
	ld (0c036h),a		;7515   ; apunta ratones
	ld a,002h		;7518   ; un enemigo cae
	call ruido		;751a   ; el efecto A
	ld a,002h		;751d   ; suceso 2: los ratones
	jp grupo_acabado		;751f   ; se ha acabado un grupo
golpes_calavera:		; 20 de dano; 15 de aguante; 40 puntos
	ld ix,(0c06bh)		;7522   ; sprites de la calavera
	ld d,(ix+001h)		;7526   ; Y
	ld e,(ix+002h)		;7529   ; X
	push de			;752c
	pop bc			;752d
	ld a,b			;752e
	add a,00fh		;752f
	ld b,a			;7531
	ld a,c			;7532
	add a,00ch		;7533
	ld c,a			;7535
	call arma_toca		;7536   ; el arma en el aire contra el recuadro DE-BC
	jp nc,L_754C		;7539   ; no le ha dado
	ld hl,0c025h		;753c   ; (como va el arma: 0 vuela, 1 choca, 5 ha dado)
	ld (hl),005h		;753f   ; el arma estalla ahi
	ld h,a			;7541
	ld a,(0e33ah)		;7542   ; aguante de la calavera
	sub h			;7545
	ld (0e33ah),a		;7546   ; apunta aguante de la calavera
	jp c,L_7555		;7549
L_754C:
	call chico_toca		;754c   ; el chico contra el recuadro DE-BC
	ld a,0ech		;754f   ; -20 de fuerza
	call c,recibe		;7551   ; golpe
	ret			;7554
L_7555:
	ld ix,(0c06bh)		;7555   ; sprites de la calavera
	ld a,(ix+001h)		;7559   ; Y
	add a,008h		;755c
	ld h,a			;755e
	ld a,(ix+002h)		;755f   ; X
	add a,008h		;7562
	ld l,a			;7564
	call revienta		;7565   ; diez trozos en los sprites y doce estallidos alrededor
	ld ix,(0c06bh)		;7568   ; sprites de la calavera
	ld (ix+001h),0d1h		;756c   ; fuera de la pantalla
	ld (ix+006h),0d1h		;7570   ; fuera de la pantalla
	xor a			;7574
	ld (0c038h),a		;7575   ; apunta calavera
	ld hl,00028h		;7578   ; 40 puntos
	call suma_puntos		;757b   ; suma HL puntos
	ld a,002h		;757e   ; un enemigo cae
	call ruido		;7580   ; el efecto A
	ld a,004h		;7583   ; suceso 4: la calavera
	jp grupo_acabado		;7585   ; se ha acabado un grupo
golpes_esqueleto:		; Crias: 5 de dano y 5 puntos. El: 15 de dano, 50 de aguante, 30 puntos
	ld hl,(0c09fh)		;7588   ; sprites de los murcielagos del esqueleto
	inc hl			;758b
	ld b,004h		;758c
L_758E:
	push bc			;758e
	ld d,(hl)			;758f
	inc hl			;7590
	ld e,(hl)			;7591
	dec hl			;7592
	push de			;7593
	pop bc			;7594
	ld a,b			;7595
	add a,008h		;7596
	ld b,a			;7598
	ld a,c			;7599
	add a,00ch		;759a
	ld c,a			;759c
	call arma_toca		;759d   ; el arma en el aire contra el recuadro DE-BC
	jp nc,L_75B3		;75a0   ; no le ha dado
	ld a,0d1h		;75a3   ; Y = 0xD1: fuera de la pantalla
	ld (hl),a			;75a5
	ld a,005h		;75a6
	ld (0c025h),a		;75a8   ; apunta como va el arma: 0 vuela, 1 choca, 5 ha dado
	push hl			;75ab
	ld hl,00005h		;75ac   ; 5 puntos
	call suma_puntos		;75af   ; suma HL puntos
	pop hl			;75b2
L_75B3:
	call chico_toca		;75b3   ; el chico contra el recuadro DE-BC
	ld a,0fbh		;75b6   ; -5 de fuerza
	call c,recibe		;75b8   ; golpe
	ld de,00005h		;75bb   ; el sprite siguiente
	add hl,de			;75be
	pop bc			;75bf
	djnz L_758E		;75c0   ; 4 veces
	ld ix,(0c06fh)		;75c2   ; sprites del esqueleto
	ld d,(ix+001h)		;75c6   ; Y
	ld e,(ix+002h)		;75c9   ; X
	push de			;75cc
	pop bc			;75cd
	ld a,b			;75ce
	add a,00fh		;75cf
	ld b,a			;75d1
	ld a,c			;75d2
	add a,00fh		;75d3
	ld c,a			;75d5
	call arma_toca		;75d6   ; el arma en el aire contra el recuadro DE-BC
	jp nc,L_75EC		;75d9   ; no le ha dado
	ld hl,0c025h		;75dc   ; (como va el arma: 0 vuela, 1 choca, 5 ha dado)
	ld (hl),005h		;75df   ; el arma estalla ahi
	ld h,a			;75e1
	ld a,(0e338h)		;75e2   ; aguante del esqueleto
	sub h			;75e5
	ld (0e338h),a		;75e6   ; apunta aguante del esqueleto
	jp c,L_75F5		;75e9
L_75EC:
	call chico_toca		;75ec   ; el chico contra el recuadro DE-BC
	ld a,0f1h		;75ef   ; -15 de fuerza
	call c,recibe		;75f1   ; golpe
	ret			;75f4
L_75F5:
	ld ix,(0c06fh)		;75f5   ; sprites del esqueleto
	ld a,(ix+001h)		;75f9   ; Y
	add a,008h		;75fc
	ld h,a			;75fe
	ld a,(ix+002h)		;75ff   ; X
	add a,008h		;7602
	ld l,a			;7604
	call revienta		;7605   ; diez trozos en los sprites y doce estallidos alrededor
	ld ix,(0c06fh)		;7608   ; sprites del esqueleto
	ld (ix+001h),0d1h		;760c   ; fuera de la pantalla
	ld (ix+006h),0d1h		;7610   ; fuera de la pantalla
	ld ix,(0c09fh)		;7614   ; sprites de los murcielagos del esqueleto
	ld (ix+001h),0d1h		;7618   ; fuera de la pantalla
	ld (ix+006h),0d1h		;761c   ; fuera de la pantalla
	ld (ix+00bh),0d1h		;7620   ; fuera de la pantalla
	ld (ix+010h),0d1h		;7624   ; fuera de la pantalla
	xor a			;7628
	ld (0c03ah),a		;7629   ; apunta esqueleto
	ld hl,0001eh		;762c   ; 30 puntos
	call suma_puntos		;762f   ; suma HL puntos
	ld a,002h		;7632   ; un enemigo cae
	call ruido		;7634   ; el efecto A
	ld a,006h		;7637   ; suceso 6: el esqueleto
	jp grupo_acabado		;7639   ; se ha acabado un grupo
golpes_tijeras:		; Tijera: 4 de dano, 5 puntos. El: 20 de dano, 15 de aguante, 50 puntos
	ld ix,(0c0a3h)		;763c   ; sprites de las tijeras
	ld b,003h		;7640
L_7642:
	push bc			;7642
	ld d,(ix+001h)		;7643   ; Y
	ld e,(ix+002h)		;7646   ; X
	push de			;7649
	pop bc			;764a
	ld a,b			;764b
	add a,00ah		;764c
	ld b,a			;764e
	ld a,c			;764f
	add a,00ah		;7650
	ld c,a			;7652
	call arma_toca		;7653   ; el arma en el aire contra el recuadro DE-BC
	jp nc,L_7669		;7656   ; no le ha dado
	ld a,0d1h		;7659   ; Y = 0xD1: fuera de la pantalla
	ld (ix+001h),a		;765b   ; Y
	ld a,005h		;765e
	ld (0c025h),a		;7660   ; apunta como va el arma: 0 vuela, 1 choca, 5 ha dado
	ld hl,00005h		;7663   ; 5 puntos
	call suma_puntos		;7666   ; suma HL puntos
L_7669:
	call chico_toca		;7669   ; el chico contra el recuadro DE-BC
	ld a,0fch		;766c   ; -4 de fuerza
	call c,recibe		;766e   ; golpe
	ld de,00005h		;7671   ; el sprite siguiente
	add ix,de		;7674
	pop bc			;7676
	djnz L_7642		;7677   ; 3 veces
	ld ix,(0c073h)		;7679   ; sprites del de las tijeras
	ld d,(ix+001h)		;767d   ; Y
	ld e,(ix+002h)		;7680   ; X
	push de			;7683
	pop bc			;7684
	ld a,b			;7685
	add a,00fh		;7686
	ld b,a			;7688
	ld a,c			;7689
	add a,00fh		;768a
	ld c,a			;768c
	call arma_toca		;768d   ; el arma en el aire contra el recuadro DE-BC
	jp nc,L_76A3		;7690   ; no le ha dado
	ld hl,0c025h		;7693   ; (como va el arma: 0 vuela, 1 choca, 5 ha dado)
	ld (hl),005h		;7696   ; el arma estalla ahi
	ld h,a			;7698
	ld a,(0e346h)		;7699   ; aguante del de las tijeras
	sub h			;769c
	ld (0e346h),a		;769d   ; apunta aguante del de las tijeras
	jp c,L_76AC		;76a0
L_76A3:
	call chico_toca		;76a3   ; el chico contra el recuadro DE-BC
	ld a,0ech		;76a6   ; -20 de fuerza
	call c,recibe		;76a8   ; golpe
	ret			;76ab
L_76AC:
	ld ix,(0c073h)		;76ac   ; sprites del de las tijeras
	ld a,(ix+001h)		;76b0   ; Y
	add a,008h		;76b3
	ld h,a			;76b5
	ld a,(ix+002h)		;76b6   ; X
	add a,008h		;76b9
	ld l,a			;76bb
	call revienta		;76bc   ; diez trozos en los sprites y doce estallidos alrededor
	ld ix,(0c0a3h)		;76bf   ; sprites de las tijeras
	ld (ix+001h),0d1h		;76c3   ; fuera de la pantalla
	ld (ix+006h),0d1h		;76c7   ; fuera de la pantalla
	ld (ix+00bh),0d1h		;76cb   ; fuera de la pantalla
	ld ix,(0c073h)		;76cf   ; sprites del de las tijeras
	ld (ix+001h),0d1h		;76d3   ; fuera de la pantalla
	ld (ix+006h),0d1h		;76d7   ; fuera de la pantalla
	xor a			;76db
	ld (0c03ch),a		;76dc   ; apunta el de las tijeras
	ld hl,00032h		;76df   ; 50 puntos
	call suma_puntos		;76e2   ; suma HL puntos
	ld a,002h		;76e5   ; un enemigo cae
	call ruido		;76e7   ; el efecto A
	ld a,008h		;76ea   ; suceso 8: el de las tijeras
	jp grupo_acabado		;76ec   ; se ha acabado un grupo
golpes_hacha:		; Hacha: 8 de dano, 5 puntos. El: 20 de dano, 15 de aguante, 50 puntos
	ld ix,(0c0a1h)		;76ef   ; sprite del hacha
	ld d,(ix+001h)		;76f3   ; Y
	ld e,(ix+002h)		;76f6   ; X
	push de			;76f9
	pop bc			;76fa
	ld a,b			;76fb
	add a,00fh		;76fc
	ld b,a			;76fe
	ld a,c			;76ff
	add a,00fh		;7700
	ld c,a			;7702
	call arma_toca		;7703   ; el arma en el aire contra el recuadro DE-BC
	jp nc,L_7719		;7706   ; no le ha dado
	ld a,0d1h		;7709   ; Y = 0xD1: fuera de la pantalla
	ld (ix+001h),a		;770b   ; Y
	ld a,005h		;770e
	ld (0c025h),a		;7710   ; apunta como va el arma: 0 vuela, 1 choca, 5 ha dado
	ld hl,00005h		;7713   ; 5 puntos
	call suma_puntos		;7716   ; suma HL puntos
L_7719:
	call chico_toca		;7719   ; el chico contra el recuadro DE-BC
	ld a,0f8h		;771c   ; -8 de fuerza
	call c,recibe		;771e   ; golpe
	ld ix,(0c077h)		;7721   ; sprites del del hacha
	ld d,(ix+001h)		;7725   ; Y
	ld e,(ix+002h)		;7728   ; X
	push de			;772b
	pop bc			;772c
	ld a,b			;772d
	add a,00fh		;772e
	ld b,a			;7730
	ld a,c			;7731
	add a,00fh		;7732
	ld c,a			;7734
	call arma_toca		;7735   ; el arma en el aire contra el recuadro DE-BC
	jp nc,L_774B		;7738   ; no le ha dado
	ld hl,0c025h		;773b   ; (como va el arma: 0 vuela, 1 choca, 5 ha dado)
	ld (hl),005h		;773e   ; el arma estalla ahi
	ld h,a			;7740
	ld a,(0e34fh)		;7741   ; aguante del del hacha
	sub h			;7744
	ld (0e34fh),a		;7745   ; apunta aguante del del hacha
	jp c,L_7754		;7748
L_774B:
	call chico_toca		;774b   ; el chico contra el recuadro DE-BC
	ld a,0ech		;774e   ; -20 de fuerza
	call c,recibe		;7750   ; golpe
	ret			;7753
L_7754:
	ld ix,(0c077h)		;7754   ; sprites del del hacha
	ld a,(ix+001h)		;7758   ; Y
	add a,008h		;775b
	ld h,a			;775d
	ld a,(ix+002h)		;775e   ; X
	add a,008h		;7761
	ld l,a			;7763
	call revienta		;7764   ; diez trozos en los sprites y doce estallidos alrededor
	ld ix,(0c0a1h)		;7767   ; sprite del hacha
	ld (ix+001h),0d1h		;776b   ; fuera de la pantalla
	ld ix,(0c077h)		;776f   ; sprites del del hacha
	ld (ix+001h),0d1h		;7773   ; fuera de la pantalla
	ld (ix+006h),0d1h		;7777   ; fuera de la pantalla
	xor a			;777b
	ld (0c03eh),a		;777c   ; apunta el del hacha
	ld hl,00032h		;777f   ; 50 puntos
	call suma_puntos		;7782   ; suma HL puntos
	ld a,002h		;7785   ; un enemigo cae
	call ruido		;7787   ; el efecto A
	ld a,00ah		;778a   ; suceso 10: el del hacha
	jp grupo_acabado		;778c   ; se ha acabado un grupo
golpes_marlin:		; No hace dano; 40 de aguante; 50 puntos. El rojo, ademas, para a los demas 2000 vueltas
	ld ix,(0c07bh)		;778f   ; sprites del pez espada
	ld d,(ix+001h)		;7793   ; Y
	ld e,(ix+002h)		;7796   ; X
	push de			;7799
	pop bc			;779a
	ld a,b			;779b
	add a,00fh		;779c
	ld b,a			;779e
	ld a,c			;779f
	add a,01eh		;77a0
	ld c,a			;77a2
	call arma_toca		;77a3   ; el arma en el aire contra el recuadro DE-BC
	ret nc			;77a6   ; no le ha dado
	ld hl,0c025h		;77a7   ; (como va el arma: 0 vuela, 1 choca, 5 ha dado)
	ld (hl),005h		;77aa   ; el arma estalla ahi
	ld h,a			;77ac
	ld a,(0e328h)		;77ad   ; aguante del pez espada
	sub h			;77b0
	ld (0e328h),a		;77b1   ; apunta aguante del pez espada
	ret nc			;77b4
	ld ix,(0c07bh)		;77b5   ; sprites del pez espada
	ld a,(ix+001h)		;77b9   ; Y
	add a,008h		;77bc
	ld h,a			;77be
	ld a,(ix+002h)		;77bf   ; X
	add a,010h		;77c2
	ld l,a			;77c4
	call revienta		;77c5   ; diez trozos en los sprites y doce estallidos alrededor
	ld ix,(0c07bh)		;77c8   ; sprites del pez espada
	ld a,(ix+004h)		;77cc   ; color
	cp 008h		;77cf
	jr nz,L_77D9		;77d1
	ld hl,007d0h		;77d3
	ld (0c0bah),hl		;77d6   ; apunta vueltas que les quedan a los enemigos parados
L_77D9:
	ld (ix+001h),0d1h		;77d9   ; fuera de la pantalla
	ld (ix+006h),0d1h		;77dd   ; fuera de la pantalla
	ld (ix+00bh),0d1h		;77e1   ; fuera de la pantalla
	ld (ix+010h),0d1h		;77e5   ; fuera de la pantalla
	xor a			;77e9
	ld (0c040h),a		;77ea   ; apunta pez espada
	ld hl,00032h		;77ed   ; 50 puntos
	call suma_puntos		;77f0   ; suma HL puntos
	ld a,002h		;77f3   ; un enemigo cae
	call ruido		;77f5   ; el efecto A
	ld a,00ch		;77f8   ; suceso 12: el pez espada
	jp grupo_acabado		;77fa   ; se ha acabado un grupo
golpes_escorpiones:		; 20 de dano; 10 de aguante cada uno; 20 puntos
	ld ix,(0c07fh)		;77fd   ; sprites de los escorpiones
	ld iy,0e35ch		;7801   ; (aguante de los escorpiones)
	ld b,004h		;7805
L_7807:
	push bc			;7807
	ld d,(ix+001h)		;7808   ; Y
	ld e,(ix+002h)		;780b   ; X
	push de			;780e
	pop bc			;780f
	ld a,b			;7810
	add a,00fh		;7811
	ld b,a			;7813
	ld a,c			;7814
	add a,00fh		;7815
	ld c,a			;7817
	call arma_toca		;7818   ; el arma en el aire contra el recuadro DE-BC
	jp nc,L_782E		;781b   ; no le ha dado
	ld hl,0c025h		;781e   ; (como va el arma: 0 vuela, 1 choca, 5 ha dado)
	ld (hl),005h		;7821   ; el arma estalla ahi
	ld h,a			;7823
	ld a,(iy+000h)		;7824
	sub h			;7827
	ld (iy+000h),a		;7828
	call c,cae_escorpion		;782b   ; uno menos
L_782E:
	call chico_toca		;782e   ; el chico contra el recuadro DE-BC
	ld a,0ech		;7831   ; -20 de fuerza
	call c,recibe		;7833   ; golpe
	ld de,0000ah		;7836   ; el siguiente: dos sprites
	add ix,de		;7839
	inc iy		;783b
	pop bc			;783d
	djnz L_7807		;783e   ; 4 veces
	ld ix,(0c07fh)		;7840   ; sprites de los escorpiones
	ld de,0000ah		;7844   ; el siguiente: dos sprites
	ld b,004h		;7847
L_7849:
	ld a,(ix+001h)		;7849   ; Y
	cp 0d1h		;784c   ; esta fuera de la pantalla?
	ret nz			;784e   ; no: esta a la vista
	add ix,de		;784f
	djnz L_7849		;7851   ; 4 veces
	xor a			;7853
	ld (0c042h),a		;7854   ; apunta escorpiones
	ld a,00eh		;7857   ; suceso 14: los escorpiones
	jp grupo_acabado		;7859   ; se ha acabado un grupo
cae_escorpion:		; Uno menos
	ld (ix+001h),0d1h		;785c   ; fuera de la pantalla
	ld (ix+006h),0d1h		;7860   ; fuera de la pantalla
	ld hl,00014h		;7864   ; 20 puntos
	call suma_puntos		;7867   ; suma HL puntos
	ld a,002h		;786a   ; un enemigo cae
	call ruido		;786c   ; el efecto A
	ret			;786f
golpes_arana:		; 20 de dano; 8 de aguante; 40 puntos
	ld ix,(0c083h)		;7870   ; sprites de la arana
	ld d,(ix+001h)		;7874   ; Y
	ld e,(ix+002h)		;7877   ; X
	push de			;787a
	pop bc			;787b
	ld a,b			;787c
	add a,00fh		;787d
	ld b,a			;787f
	ld a,c			;7880
	add a,00fh		;7881
	ld c,a			;7883
	call arma_toca		;7884   ; el arma en el aire contra el recuadro DE-BC
	jp nc,L_789A		;7887   ; no le ha dado
	ld hl,0c025h		;788a   ; (como va el arma: 0 vuela, 1 choca, 5 ha dado)
	ld (hl),005h		;788d   ; el arma estalla ahi
	ld h,a			;788f
	ld a,(0e364h)		;7890   ; aguante de la arana
	sub h			;7893
	ld (0e364h),a		;7894   ; apunta aguante de la arana
	jp c,L_78A9		;7897
L_789A:
	call chico_toca		;789a   ; el chico contra el recuadro DE-BC
	ret nc			;789d   ; no se tocan
	ld a,0ffh		;789e
	ld (0e360h),a		;78a0   ; apunta la arana se retira
	ld a,0ech		;78a3   ; -20 de fuerza
	call recibe		;78a5   ; golpe
	ret			;78a8
L_78A9:
	ld ix,(0c083h)		;78a9   ; sprites de la arana
	ld a,(ix+001h)		;78ad   ; Y
	add a,008h		;78b0
	ld h,a			;78b2
	ld a,(ix+002h)		;78b3   ; X
	add a,008h		;78b6
	ld l,a			;78b8
	call revienta		;78b9   ; diez trozos en los sprites y doce estallidos alrededor
	ld ix,(0c083h)		;78bc   ; sprites de la arana
	ld (ix+001h),0d1h		;78c0   ; fuera de la pantalla
	ld (ix+006h),0d1h		;78c4   ; fuera de la pantalla
	xor a			;78c8
	ld (0c044h),a		;78c9   ; apunta arana
	ld hl,00028h		;78cc   ; 40 puntos
	call suma_puntos		;78cf   ; suma HL puntos
	ld a,002h		;78d2   ; un enemigo cae
	call ruido		;78d4   ; el efecto A
	ld a,010h		;78d7   ; suceso 16: la arana
	jp grupo_acabado		;78d9   ; se ha acabado un grupo
golpes_mano:		; No quita de golpe: agarrada, 1 cada 8 vueltas; se suelta cambiando 20 veces de direccion
	ld ix,(0c087h)		;78dc   ; sprite de la mano
	ld d,(ix+001h)		;78e0   ; Y
	ld e,(ix+002h)		;78e3   ; X
	push de			;78e6
	pop bc			;78e7
	ld a,b			;78e8
	add a,00eh		;78e9
	ld b,a			;78eb
	ld a,c			;78ec
	add a,008h		;78ed
	ld c,a			;78ef
	bit 2,(ix+003h)		;78f0   ; dibujo
	jp z,L_78FF		;78f4
	ld a,b			;78f7
	sub 006h		;78f8
	ld b,a			;78fa
	ld a,c			;78fb
	add a,006h		;78fc
	ld c,a			;78fe
L_78FF:
	call arma_toca		;78ff   ; el arma en el aire contra el recuadro DE-BC
	jp nc,L_7915		;7902   ; no le ha dado
	ld hl,0c025h		;7905   ; (como va el arma: 0 vuela, 1 choca, 5 ha dado)
	ld (hl),005h		;7908   ; el arma estalla ahi
	ld h,a			;790a
	ld a,(0e369h)		;790b   ; aguante de la mano
	sub h			;790e
	ld (0e369h),a		;790f   ; apunta aguante de la mano
	jp c,L_7958		;7912
L_7915:
	ld a,e			;7915
	sub 00fh		;7916
	ld e,a			;7918
	ld a,c			;7919
	sub 00fh		;791a
	ld c,a			;791c
	call chico_toca		;791d   ; el chico contra el recuadro DE-BC
	jp nc,L_7953		;7920   ; no se tocan
	ld a,(0e36ah)		;7923   ; cuanto lleva agarrada la mano
	or a			;7926
	jp nz,L_792F		;7927   ; si no es 0
	ld a,001h		;792a
	ld (0e36ah),a		;792c   ; apunta cuanto lleva agarrada la mano
L_792F:
	ld a,(0c005h)		;792f   ; contador de vueltas
	and 007h		;7932
	ld a,0ffh		;7934   ; -1 de fuerza
	call z,suma_fuerza		;7936   ; suma A
	ld a,(0db0bh)		;7939   ; a donde mira el chico
	ld b,a			;793c
	ld a,(0c046h)		;793d   ; la mano
	cp b			;7940
	ret z			;7941
	ld a,b			;7942
	ld (0c046h),a		;7943   ; apunta la mano
	ld a,(0e36ah)		;7946   ; cuanto lleva agarrada la mano
	inc a			;7949
	ld (0e36ah),a		;794a   ; apunta cuanto lleva agarrada la mano
	cp 014h		;794d
	jp nc,L_7958		;794f
	ret			;7952
L_7953:
	xor a			;7953
	ld (0e36ah),a		;7954   ; apunta cuanto lleva agarrada la mano
	ret			;7957
L_7958:
	xor a			;7958
	ld (0e36ah),a		;7959   ; apunta cuanto lleva agarrada la mano
	ld (ix+001h),0d1h		;795c   ; fuera de la pantalla
	ld a,001h		;7960
	ld (0c046h),a		;7962   ; apunta la mano
	ld hl,0000ah		;7965   ; 10 puntos
	call suma_puntos		;7968   ; suma HL puntos
	ret			;796b
golpes_soldados:		; 25 de dano; un golpe; 20 puntos. Sus balas, 10
	ld ix,(0c08bh)		;796c   ; sprites de los soldados
	ld b,004h		;7970
L_7972:
	push bc			;7972
	ld d,(ix+001h)		;7973   ; Y
	ld e,(ix+002h)		;7976   ; X
	push de			;7979
	pop bc			;797a
	ld a,b			;797b
	add a,00fh		;797c
	ld b,a			;797e
	ld a,c			;797f
	add a,00fh		;7980
	ld c,a			;7982
	call arma_toca		;7983   ; el arma en el aire contra el recuadro DE-BC
	jp nc,L_79A8		;7986   ; no le ha dado
	ld a,005h		;7989
	ld (0c025h),a		;798b   ; apunta como va el arma: 0 vuela, 1 choca, 5 ha dado
	ld a,0d1h		;798e   ; Y = 0xD1: fuera de la pantalla
	ld (ix+001h),a		;7990   ; Y
	ld (ix+006h),a		;7993   ; Y del segundo sprite
	ld (ix+00bh),a		;7996   ; Y del tercero
	ld hl,00014h		;7999   ; 20 puntos
	call suma_puntos		;799c   ; suma HL puntos
	push bc			;799f
	push de			;79a0
	ld a,002h		;79a1   ; un enemigo cae
	call ruido		;79a3   ; el efecto A
	pop de			;79a6
	pop bc			;79a7
L_79A8:
	call chico_toca		;79a8   ; el chico contra el recuadro DE-BC
	ld a,0e7h		;79ab   ; -25 de fuerza
	call c,recibe		;79ad   ; golpe
	ld de,0000fh		;79b0   ; el siguiente: tres sprites
	add ix,de		;79b3
	pop bc			;79b5
	djnz L_7972		;79b6   ; 4 veces
	ld ix,(0c0a5h)		;79b8   ; sprites de las balas
	ld b,004h		;79bc
L_79BE:
	push bc			;79be
	ld d,(ix+001h)		;79bf   ; Y
	ld e,(ix+002h)		;79c2   ; X
	push de			;79c5
	pop bc			;79c6
	ld a,b			;79c7
	add a,003h		;79c8
	ld b,a			;79ca
	ld a,c			;79cb
	add a,003h		;79cc
	ld c,a			;79ce
	call arma_toca		;79cf   ; el arma en el aire contra el recuadro DE-BC
	jp nc,L_79E5		;79d2   ; no le ha dado
	ld a,005h		;79d5
	ld (0c025h),a		;79d7   ; apunta como va el arma: 0 vuela, 1 choca, 5 ha dado
	ld a,0d1h		;79da   ; Y = 0xD1: fuera de la pantalla
	ld (ix+001h),a		;79dc   ; Y
	ld hl,00001h		;79df   ; 1 puntos
	call suma_puntos		;79e2   ; suma HL puntos
L_79E5:
	call chico_toca		;79e5   ; el chico contra el recuadro DE-BC
	ld a,0f6h		;79e8   ; -10 de fuerza
	call c,recibe		;79ea   ; golpe
	ld de,00005h		;79ed   ; el sprite siguiente
	add ix,de		;79f0
	pop bc			;79f2
	djnz L_79BE		;79f3   ; 4 veces
	ret			;79f5
golpes_duende:		; 20 de dano; 100 de aguante; 75 puntos
	ld ix,(0c08fh)		;79f6   ; sprites del duende
	ld d,(ix+001h)		;79fa   ; Y
	ld e,(ix+002h)		;79fd   ; X
	push de			;7a00
	pop bc			;7a01
	ld a,b			;7a02
	add a,00fh		;7a03
	ld b,a			;7a05
	ld a,c			;7a06
	add a,00fh		;7a07
	ld c,a			;7a09
	call arma_toca		;7a0a   ; el arma en el aire contra el recuadro DE-BC
	jp nc,L_7A23		;7a0d   ; no le ha dado
	ld h,a			;7a10
	ld a,005h		;7a11
	ld (0c025h),a		;7a13   ; apunta como va el arma: 0 vuela, 1 choca, 5 ha dado
	ld a,(0e370h)		;7a16   ; aguante del duende
	sub h			;7a19
	ld (0e370h),a		;7a1a   ; apunta aguante del duende
	call pinta_vida		;7a1d   ; la fuerza que le queda al jefe
	jp c,L_7A2C		;7a20   ; se acabo su aguante
L_7A23:
	call chico_toca		;7a23   ; el chico contra el recuadro DE-BC
	ld a,0ech		;7a26   ; -20 de fuerza
	call c,recibe		;7a28   ; golpe
	ret			;7a2b
L_7A2C:
	ld ix,(0c08fh)		;7a2c   ; sprites del duende
	ld a,(ix+001h)		;7a30   ; Y
	add a,008h		;7a33
	ld h,a			;7a35
	ld a,(ix+002h)		;7a36   ; X
	add a,008h		;7a39
	ld l,a			;7a3b
	call revienta		;7a3c   ; diez trozos en los sprites y doce estallidos alrededor
	ld a,0d1h		;7a3f   ; Y = 0xD1: fuera de la pantalla
	ld (ix+001h),a		;7a41   ; Y
	ld (ix+006h),a		;7a44   ; Y del segundo sprite
	ld (ix+00bh),a		;7a47   ; Y del tercero
	ld ix,(0c087h)		;7a4a   ; sprite de la mano
	ld (ix+001h),a		;7a4e   ; Y
	xor a			;7a51
	ld (0c046h),a		;7a52   ; apunta la mano
	ld (0c04ah),a		;7a55   ; apunta duende
	ld hl,0004bh		;7a58   ; 75 puntos
	call suma_puntos		;7a5b   ; suma HL puntos
	ld a,002h		;7a5e   ; un enemigo cae
	call ruido		;7a60   ; el efecto A
	ld a,016h		;7a63   ; suceso 22: el duende
	jp grupo_acabado		;7a65   ; se ha acabado un grupo

; ----------------------------------------------------------------------
; DATOS ret_suelto_3: un `ret` detras de otro salto: no llega nada
;   0x7a68..0x7a69  (1 bytes)
DATA_ret_suelto_3:
	defb 0c9h	; 7a68

; ======================================================================
; CODIGO 0x7a69..0x7df2  (905 bytes)
; ======================================================================


golpes_calvos:		; 30 de dano; solo el de verdad y solo con el cuchillo; 150 de aguante; 200 puntos
	call golpes_proyectiles		;7a69   ; los disparos de los jefes
	ld ix,(0c093h)		;7a6c   ; sprites de los calvos
	xor a			;7a70
L_7A71:
	push af			;7a71
	ld d,(ix+001h)		;7a72   ; Y
	ld e,(ix+002h)		;7a75   ; X
	ld a,006h		;7a78
	add a,d			;7a7a
	ld d,a			;7a7b
	push de			;7a7c
	pop bc			;7a7d
	ld a,b			;7a7e
	add a,010h		;7a7f
	ld b,a			;7a81
	ld a,c			;7a82
	add a,00fh		;7a83
	ld c,a			;7a85
	pop hl			;7a86
	push hl			;7a87
	ld a,(0e391h)		;7a88   ; cual es el de verdad
	cp h			;7a8b
	jp nz,L_7AB0		;7a8c
	ld a,(0c01eh)		;7a8f   ; arma elegida (0 = ninguna)
	cp 007h		;7a92
	jp nz,L_7AB0		;7a94   ; arma elegida distinto de 7
	call arma_toca		;7a97   ; el arma en el aire contra el recuadro DE-BC
	jp nc,L_7AB0		;7a9a   ; no le ha dado
	ld hl,0c025h		;7a9d   ; (como va el arma: 0 vuela, 1 choca, 5 ha dado)
	ld (hl),005h		;7aa0   ; el arma estalla ahi
	ld h,a			;7aa2
	ld a,(0e39bh)		;7aa3   ; aguante del calvo
	sub h			;7aa6
	ld (0e39bh),a		;7aa7   ; apunta aguante del calvo
	call pinta_vida		;7aaa   ; la fuerza que le queda al jefe
	jp c,L_7AC5		;7aad   ; se acabo su aguante
L_7AB0:
	call chico_toca		;7ab0   ; el chico contra el recuadro DE-BC
	ld a,0e2h		;7ab3   ; -30 de fuerza
	call c,recibe		;7ab5   ; golpe
	ld de,0000fh		;7ab8   ; el siguiente: tres sprites
	add ix,de		;7abb
	pop af			;7abd
	inc a			;7abe
	cp 004h		;7abf
	jp nz,L_7A71		;7ac1
	ret			;7ac4
L_7AC5:
	ld ix,(0c093h)		;7ac5   ; sprites de los calvos
	ld a,(0e391h)		;7ac9   ; cual es el de verdad
	ld l,a			;7acc
	ld h,000h		;7acd
	push hl			;7acf
	add hl,hl			;7ad0
	add hl,hl			;7ad1
	add hl,hl			;7ad2
	add hl,hl			;7ad3
	pop de			;7ad4
	or a			;7ad5
	sbc hl,de		;7ad6
	ex de,hl			;7ad8
	add ix,de		;7ad9
	ld a,(ix+001h)		;7adb   ; Y
	add a,00eh		;7ade
	ld h,a			;7ae0
	ld a,(ix+002h)		;7ae1   ; X
	add a,008h		;7ae4
	ld l,a			;7ae6
	call revienta		;7ae7   ; diez trozos en los sprites y doce estallidos alrededor
	pop af			;7aea
	ld ix,(0c093h)		;7aeb   ; sprites de los calvos
	ld b,00ch		;7aef
	ld de,00005h		;7af1   ; el sprite siguiente
	ld a,0d1h		;7af4   ; Y = 0xD1: fuera de la pantalla
L_7AF6:
	ld (ix+001h),a		;7af6   ; Y
	add ix,de		;7af9
	djnz L_7AF6		;7afb   ; 12 veces
	ld ix,(0c0a7h)		;7afd   ; sprites de los disparos
	ld b,004h		;7b01
L_7B03:
	ld (ix+001h),a		;7b03   ; Y
	add ix,de		;7b06
	djnz L_7B03		;7b08   ; 4 veces
	xor a			;7b0a
	ld (0c04ch),a		;7b0b   ; apunta los calvos
	ld (0c056h),a		;7b0e   ; apunta los disparos del jefe
	ld hl,000c8h		;7b11   ; 200 puntos
	call suma_puntos		;7b14   ; suma HL puntos
	ld a,002h		;7b17   ; un enemigo cae
	call ruido		;7b19   ; el efecto A
	ld a,018h		;7b1c   ; suceso 24: los calvos
	jp grupo_acabado		;7b1e   ; se ha acabado un grupo
golpes_peludos:		; 50 de dano; solo el de verdad y solo con la pistola de bengalas; 200 de aguante; 250 puntos
	ld ix,(0c097h)		;7b21   ; sprites de los peludos
	xor a			;7b25
L_7B26:
	push af			;7b26
	ld d,(ix+001h)		;7b27   ; Y
	ld e,(ix+002h)		;7b2a   ; X
	push de			;7b2d
	pop bc			;7b2e
	ld a,d			;7b2f
	add a,00ch		;7b30
	ld d,a			;7b32
	ld a,e			;7b33
	sub 008h		;7b34
	ld e,a			;7b36
	ld a,b			;7b37
	add a,01fh		;7b38
	ld b,a			;7b3a
	ld a,c			;7b3b
	add a,017h		;7b3c
	ld c,a			;7b3e
	pop hl			;7b3f
	push hl			;7b40
	ld a,(0e3b8h)		;7b41   ; cual es el de verdad
	cp h			;7b44
	jp nz,L_7B69		;7b45
	ld a,(0c01eh)		;7b48   ; arma elegida (0 = ninguna)
	cp 006h		;7b4b
	jp nz,L_7B69		;7b4d   ; arma elegida distinto de 6
	call arma_toca		;7b50   ; el arma en el aire contra el recuadro DE-BC
	jp nc,L_7B69		;7b53   ; no le ha dado
	ld hl,0c025h		;7b56   ; (como va el arma: 0 vuela, 1 choca, 5 ha dado)
	ld (hl),005h		;7b59   ; el arma estalla ahi
	ld h,a			;7b5b
	ld a,(0e3b9h)		;7b5c   ; aguante del peludo
	sub h			;7b5f
	ld (0e3b9h),a		;7b60   ; apunta aguante del peludo
	call pinta_vida		;7b63   ; la fuerza que le queda al jefe
	jp c,L_7B7E		;7b66   ; se acabo su aguante
L_7B69:
	call chico_toca		;7b69   ; el chico contra el recuadro DE-BC
	ld a,0ceh		;7b6c   ; -50 de fuerza
	call c,recibe		;7b6e   ; golpe
	ld de,00014h		;7b71   ; el siguiente: cuatro sprites
	add ix,de		;7b74
	pop af			;7b76
	inc a			;7b77
	cp 004h		;7b78
	jp nz,L_7B26		;7b7a
	ret			;7b7d
L_7B7E:
	ld a,(0e3b8h)		;7b7e   ; cual es el de verdad
	ld ix,(0c097h)		;7b81   ; sprites de los peludos
	ld l,a			;7b85
	ld h,000h		;7b86
	add hl,hl			;7b88
	add hl,hl			;7b89
	push hl			;7b8a
	add hl,hl			;7b8b
	add hl,hl			;7b8c
	pop de			;7b8d
	add hl,de			;7b8e
	ex de,hl			;7b8f
	add ix,de		;7b90
	ld a,(ix+001h)		;7b92   ; Y
	add a,016h		;7b95
	ld h,a			;7b97
	ld a,(ix+002h)		;7b98   ; X
	add a,008h		;7b9b
	ld l,a			;7b9d
	call revienta		;7b9e   ; diez trozos en los sprites y doce estallidos alrededor
	pop af			;7ba1
	ld ix,(0c097h)		;7ba2   ; sprites de los peludos
	ld b,010h		;7ba6
	ld de,00005h		;7ba8   ; el sprite siguiente
	ld a,0d1h		;7bab   ; Y = 0xD1: fuera de la pantalla
L_7BAD:
	ld (ix+001h),a		;7bad   ; Y
	add ix,de		;7bb0
	djnz L_7BAD		;7bb2   ; 16 veces
	xor a			;7bb4
	ld (0c04eh),a		;7bb5   ; apunta los peludos
	ld hl,000fah		;7bb8   ; 250 puntos
	call suma_puntos		;7bbb   ; suma HL puntos
	ld a,002h		;7bbe   ; un enemigo cae
	call ruido		;7bc0   ; el efecto A
	ld a,01ah		;7bc3   ; suceso 26: los peludos
	jp grupo_acabado		;7bc5   ; se ha acabado un grupo
golpes_bigben:		; 100 de dano; solo con la bomba; 250 de aguante; 1000 puntos
	call golpes_proyectiles		;7bc8   ; los disparos de los jefes
	ld ix,(0c09bh)		;7bcb   ; sprites de Big Ben
	ld d,(ix+001h)		;7bcf   ; Y
	ld e,(ix+002h)		;7bd2   ; X
	push de			;7bd5
	pop bc			;7bd6
	ld a,b			;7bd7
	add a,01fh		;7bd8
	ld b,a			;7bda
	ld a,c			;7bdb
	add a,01fh		;7bdc
	ld c,a			;7bde
	ld a,(0c01eh)		;7bdf   ; arma elegida (0 = ninguna)
	cp 005h		;7be2
	jp nz,L_7C00		;7be4   ; arma elegida distinto de 5
	call arma_toca		;7be7   ; el arma en el aire contra el recuadro DE-BC
	jp nc,L_7C00		;7bea   ; no le ha dado
	ld hl,0c025h		;7bed   ; (como va el arma: 0 vuela, 1 choca, 5 ha dado)
	ld (hl),005h		;7bf0   ; el arma estalla ahi
	ld h,a			;7bf2
	ld a,(0e3beh)		;7bf3   ; aguante de Big Ben
	sub h			;7bf6
	ld (0e3beh),a		;7bf7   ; apunta aguante de Big Ben
	call pinta_vida		;7bfa   ; la fuerza que le queda al jefe
	jp c,L_7C09		;7bfd   ; se acabo su aguante
L_7C00:
	call chico_toca		;7c00   ; el chico contra el recuadro DE-BC
	ld a,09ch		;7c03   ; -100 de fuerza
	call c,recibe		;7c05   ; golpe
	ret			;7c08
L_7C09:
	ld ix,(0c09bh)		;7c09   ; sprites de Big Ben
	ld a,(ix+001h)		;7c0d   ; Y
	add a,00fh		;7c10
	ld h,a			;7c12
	ld a,(ix+002h)		;7c13   ; X
	add a,00fh		;7c16
	ld l,a			;7c18
	call revienta		;7c19   ; diez trozos en los sprites y doce estallidos alrededor
	ld ix,(0c09bh)		;7c1c   ; sprites de Big Ben
	ld b,008h		;7c20
	ld de,00005h		;7c22   ; el sprite siguiente
	ld a,0d1h		;7c25   ; Y = 0xD1: fuera de la pantalla
L_7C27:
	ld (ix+001h),a		;7c27   ; Y
	add ix,de		;7c2a
	djnz L_7C27		;7c2c   ; 8 veces
	ld ix,(0c0a7h)		;7c2e   ; sprites de los disparos
	ld b,004h		;7c32
L_7C34:
	ld (ix+001h),a		;7c34   ; Y
	add ix,de		;7c37
	djnz L_7C34		;7c39   ; 4 veces
	xor a			;7c3b
	ld (0c050h),a		;7c3c   ; apunta Big Ben
	ld (0c056h),a		;7c3f   ; apunta los disparos del jefe
	ld hl,003e8h		;7c42   ; 1000 puntos
	call suma_puntos		;7c45   ; suma HL puntos
	ld a,002h		;7c48   ; un enemigo cae
	call ruido		;7c4a   ; el efecto A
	ld a,01ch		;7c4d   ; suceso 28: Big Ben
	jp grupo_acabado		;7c4f   ; se ha acabado un grupo
golpes_jimmy:		; Tocarle es el final; si le da un arma, desaparece
	ld ix,(0c0a9h)		;7c52   ; sprites de Jimmy
	ld d,(ix+001h)		;7c56   ; Y
	ld e,(ix+002h)		;7c59   ; X
	push de			;7c5c
	pop bc			;7c5d
	ld a,b			;7c5e
	add a,00fh		;7c5f
	ld b,a			;7c61
	ld a,c			;7c62
	add a,00fh		;7c63
	ld c,a			;7c65
	call arma_toca		;7c66   ; el arma en el aire contra el recuadro DE-BC
	jp nc,L_7C74		;7c69   ; no le ha dado
	ld hl,0c025h		;7c6c   ; (como va el arma: 0 vuela, 1 choca, 5 ha dado)
	ld (hl),005h		;7c6f   ; el arma estalla ahi
	jp L_7C7E		;7c71
L_7C74:
	call chico_toca		;7c74   ; el chico contra el recuadro DE-BC
	ret nc			;7c77   ; no se tocan
	ld a,001h		;7c78
	ld (0c033h),a		;7c7a   ; apunta fin de la escena, o ha tocado a Jimmy
	ret			;7c7d
L_7C7E:
	ld (ix+001h),0d1h		;7c7e   ; fuera de la pantalla
	ld (ix+006h),0d1h		;7c82   ; fuera de la pantalla
	ld (ix+00bh),0d1h		;7c86   ; fuera de la pantalla
	ld a,002h		;7c8a   ; un enemigo cae
	call ruido		;7c8c   ; el efecto A
	ret			;7c8f
golpes_tanque_verde:		; 100 de dano y otros 100; 500 puntos
	ld a,(hl)			;7c90
	cp 034h		;7c91
	ret c			;7c93
	call golpes_proyectiles		;7c94   ; los disparos de los jefes
	ld ix,(0c0abh)		;7c97   ; sprites del tanque verde
	ld d,(ix+001h)		;7c9b   ; Y
	ld e,(ix+002h)		;7c9e   ; X
	push de			;7ca1
	pop bc			;7ca2
	ld a,b			;7ca3
	add a,01fh		;7ca4
	ld b,a			;7ca6
	ld a,c			;7ca7
	add a,01fh		;7ca8
	ld c,a			;7caa
	call arma_toca		;7cab   ; el arma en el aire contra el recuadro DE-BC
	jp nc,L_7CC1		;7cae   ; no le ha dado
	ld hl,0c025h		;7cb1   ; (como va el arma: 0 vuela, 1 choca, 5 ha dado)
	ld (hl),005h		;7cb4   ; el arma estalla ahi
	ld h,a			;7cb6
	ld a,(0e3c9h)		;7cb7   ; aguante del tanque
	sub h			;7cba
	ld (0e3c9h),a		;7cbb   ; apunta aguante del tanque
	jp c,L_7CD0		;7cbe
L_7CC1:
	call chico_toca		;7cc1   ; el chico contra el recuadro DE-BC
	ret nc			;7cc4   ; no se tocan
	ld a,09ch		;7cc5   ; -100 de fuerza
	call recibe		;7cc7   ; golpe
	ld a,09ch		;7cca   ; -100 de fuerza
	call suma_fuerza		;7ccc   ; suma A
	ret			;7ccf
L_7CD0:
	ld ix,(0c0abh)		;7cd0   ; sprites del tanque verde
	ld a,(ix+001h)		;7cd4   ; Y
	add a,00fh		;7cd7
	ld h,a			;7cd9
	ld a,(ix+002h)		;7cda   ; X
	add a,00fh		;7cdd
	ld l,a			;7cdf
	call revienta		;7ce0   ; diez trozos en los sprites y doce estallidos alrededor
	ld ix,(0c0abh)		;7ce3   ; sprites del tanque verde
	ld b,006h		;7ce7
	ld de,00005h		;7ce9   ; el sprite siguiente
	ld a,0d1h		;7cec   ; Y = 0xD1: fuera de la pantalla
L_7CEE:
	ld (ix+001h),a		;7cee   ; Y
	add ix,de		;7cf1
	djnz L_7CEE		;7cf3   ; 6 veces
	ld ix,(0c0a7h)		;7cf5   ; sprites de los disparos
	ld b,004h		;7cf9
L_7CFB:
	ld (ix+001h),a		;7cfb   ; Y
	add ix,de		;7cfe
	djnz L_7CFB		;7d00   ; 4 veces
	xor a			;7d02
	ld (0c058h),a		;7d03   ; apunta tanque verde
	ld (0c056h),a		;7d06   ; apunta los disparos del jefe
	ld hl,001f4h		;7d09   ; 500 puntos
	call suma_puntos		;7d0c   ; suma HL puntos
	ld a,002h		;7d0f   ; un enemigo cae
	jp ruido		;7d11   ; el efecto A
golpes_tanque_gris:		; 100 de dano; 500 puntos
	ld a,(hl)			;7d14
	cp 034h		;7d15
	ret c			;7d17
	call golpes_proyectiles		;7d18   ; los disparos de los jefes
	ld ix,(0c0adh)		;7d1b   ; sprites del tanque gris
	ld d,(ix+001h)		;7d1f   ; Y
	ld e,(ix+002h)		;7d22   ; X
	push de			;7d25
	pop bc			;7d26
	ld a,e			;7d27
	add a,008h		;7d28
	ld e,a			;7d2a
	ld a,b			;7d2b
	add a,01bh		;7d2c
	ld b,a			;7d2e
	ld a,c			;7d2f
	add a,018h		;7d30
	ld c,a			;7d32
	call arma_toca		;7d33   ; el arma en el aire contra el recuadro DE-BC
	jp nc,L_7D49		;7d36   ; no le ha dado
	ld hl,0c025h		;7d39   ; (como va el arma: 0 vuela, 1 choca, 5 ha dado)
	ld (hl),005h		;7d3c   ; el arma estalla ahi
	ld h,a			;7d3e
	ld a,(0e3c9h)		;7d3f   ; aguante del tanque
	sub h			;7d42
	ld (0e3c9h),a		;7d43   ; apunta aguante del tanque
	jp c,L_7D53		;7d46
L_7D49:
	call chico_toca		;7d49   ; el chico contra el recuadro DE-BC
	ret nc			;7d4c   ; no se tocan
	ld a,09ch		;7d4d   ; -100 de fuerza
	call recibe		;7d4f   ; golpe
	ret			;7d52
L_7D53:
	ld ix,(0c0adh)		;7d53   ; sprites del tanque gris
	ld a,(ix+001h)		;7d57   ; Y
	add a,00fh		;7d5a
	ld h,a			;7d5c
	ld a,(ix+002h)		;7d5d   ; X
	add a,00fh		;7d60
	ld l,a			;7d62
	call revienta		;7d63   ; diez trozos en los sprites y doce estallidos alrededor
	ld ix,(0c0adh)		;7d66   ; sprites del tanque gris
	ld b,006h		;7d6a
	ld de,00005h		;7d6c   ; el sprite siguiente
	ld a,0d1h		;7d6f   ; Y = 0xD1: fuera de la pantalla
L_7D71:
	ld (ix+001h),a		;7d71   ; Y
	add ix,de		;7d74
	djnz L_7D71		;7d76   ; 6 veces
	ld ix,(0c0a7h)		;7d78   ; sprites de los disparos
	ld b,004h		;7d7c
L_7D7E:
	ld (ix+001h),a		;7d7e   ; Y
	add ix,de		;7d81
	djnz L_7D7E		;7d83   ; 4 veces
	xor a			;7d85
	ld (0c059h),a		;7d86   ; apunta tanque gris
	ld (0c056h),a		;7d89   ; apunta los disparos del jefe
	ld hl,001f4h		;7d8c   ; 500 puntos
	call suma_puntos		;7d8f   ; suma HL puntos
	ld a,002h		;7d92   ; un enemigo cae
	jp ruido		;7d94   ; el efecto A
golpes_proyectiles:		; Los disparos de los jefes: 20 de dano
	ld ix,(0c0a7h)		;7d97   ; sprites de los disparos
	ld b,004h		;7d9b
L_7D9D:
	push bc			;7d9d
	ld d,(ix+001h)		;7d9e   ; Y
	ld e,(ix+002h)		;7da1   ; X
	push de			;7da4
	pop bc			;7da5
	ld a,b			;7da6
	add a,007h		;7da7
	ld b,a			;7da9
	ld a,c			;7daa
	add a,007h		;7dab
	ld c,a			;7dad
	call arma_toca		;7dae   ; el arma en el aire contra el recuadro DE-BC
	jp nc,L_7DB9		;7db1   ; no le ha dado
	ld a,005h		;7db4
	ld (0c025h),a		;7db6   ; apunta como va el arma: 0 vuela, 1 choca, 5 ha dado
L_7DB9:
	call chico_toca		;7db9   ; el chico contra el recuadro DE-BC
	ld a,0ech		;7dbc   ; -20 de fuerza
	call c,recibe		;7dbe   ; golpe
	pop bc			;7dc1
	ld de,0000ah		;7dc2   ; el siguiente: dos sprites
	add ix,de		;7dc5
	djnz L_7D9D		;7dc7   ; 4 veces
	ret			;7dc9
recibe:		; Golpe: rebota lejos del enemigo, pierde A de fuerza, grita y parpadea 32 vueltas
	push bc			;7dca
	push de			;7dcb
	push hl			;7dcc
	push ix		;7dcd
	push iy		;7dcf
	push af			;7dd1
	ld hl,(0dafbh)		;7dd2   ; Y del chico
	ld a,h			;7dd5
	sub e			;7dd6   ; el doble de lejos del golpe
	add a,h			;7dd7
	ld h,a			;7dd8
	ld a,l			;7dd9
	sub d			;7dda
	add a,l			;7ddb
	ld l,a			;7ddc
L_7DDD:
	push hl			;7ddd
	ld a,002h		;7dde
	add a,h			;7de0
	ld h,a			;7de1
	ld a,002h		;7de2
	add a,l			;7de4
	ld l,a			;7de5
	call a_letras		;7de6   ; HL en puntos -> en letras
	call letra_en		;7de9   ; la letra de la copia de la pantalla en la fila L y la columna H
	pop hl			;7dec
	cp 0e6h		;7ded
	jp L_7DF7		;7def

; ----------------------------------------------------------------------
; DATOS comparacion_saltada: `cp 0F0h` y `jp c`: la primera de las cuatro
;   esquinas del rebote, anulada por el `jp 7DF7h` de delante (el `cp 0E6h` de
;   0x7DED se queda sin uso)
;   0x7df2..0x7df7  (5 bytes)
DATA_comparacion_saltada:
	defb 0feh,0f0h,0dah,068h,07eh	; 7df2

; ======================================================================
; CODIGO 0x7df7..0x7e86  (143 bytes)
; ======================================================================


L_7DF7:
	push hl			;7df7   ; la esquina de la izquierda abajo
	ld a,00dh		;7df8
	add a,h			;7dfa
	ld h,a			;7dfb
	ld a,002h		;7dfc
	add a,l			;7dfe
	ld l,a			;7dff
	call a_letras		;7e00   ; HL en puntos -> en letras
	call letra_en		;7e03   ; la letra de la copia de la pantalla en la fila L y la columna H
	pop hl			;7e06
	cp 0e6h		;7e07
	jp z,L_7E11		;7e09
	cp 0f0h		;7e0c
	jp c,L_7E68		;7e0e
L_7E11:
	push hl			;7e11
	ld a,00dh		;7e12
	add a,l			;7e14   ; la de la derecha arriba
	ld l,a			;7e15
	ld a,002h		;7e16
	add a,h			;7e18
	ld h,a			;7e19
	call a_letras		;7e1a   ; HL en puntos -> en letras
	call letra_en		;7e1d   ; la letra de la copia de la pantalla en la fila L y la columna H
	pop hl			;7e20
	cp 0e6h		;7e21
	jp z,L_7E2B		;7e23
	cp 0f0h		;7e26
	jp c,L_7E68		;7e28
L_7E2B:
	push hl			;7e2b   ; la de la derecha abajo
	ld a,00dh		;7e2c
	add a,l			;7e2e
	ld l,a			;7e2f
	ld a,00dh		;7e30
	add a,h			;7e32
	ld h,a			;7e33
	call a_letras		;7e34   ; HL en puntos -> en letras
	call letra_en		;7e37   ; la letra de la copia de la pantalla en la fila L y la columna H
	pop hl			;7e3a
	cp 0e6h		;7e3b
	jp z,L_7E45		;7e3d
	cp 0f0h		;7e40
	jp c,L_7E68		;7e42
L_7E45:
	ld (0dafbh),hl		;7e45   ; ahi se queda
	ld (0daffh),hl		;7e48   ; apunta segundo sprite del chico
	ld (0db03h),hl		;7e4b   ; apunta tercer sprite del chico
	call pinta_chico		;7e4e   ; los tres sprites del chico y sus dibujos
	pop af			;7e51
	call suma_fuerza		;7e52   ; suma A
	ld hl,00020h		;7e55   ; 32 vueltas sin dano
	ld (0c0b8h),hl		;7e58   ; apunta vueltas que le quedan sin recibir dano
	ld a,000h		;7e5b
	call grita		;7e5d   ; la voz
	pop iy		;7e60
	pop ix		;7e62
	pop hl			;7e64
	pop de			;7e65
	pop bc			;7e66
	ret			;7e67
L_7E68:
	ld de,(0dafbh)		;7e68   ; no cabe: ocho puntos mas alla, en una direccion al azar
	call azar		;7e6c   ; numero al azar en HL
	ld a,l			;7e6f
	and 007h		;7e70   ; un numero al azar
	sla a		;7e72
	ld c,a			;7e74
	ld b,000h		;7e75
	ld hl,07e86h		;7e77
	add hl,bc			;7e7a
	ld a,(hl)			;7e7b
	add a,d			;7e7c
	ld d,a			;7e7d
	inc hl			;7e7e
	ld a,(hl)			;7e7f
	add a,e			;7e80
	ld e,a			;7e81
	ex de,hl			;7e82
	jp L_7DDD		;7e83   ; otra vuelta

; ----------------------------------------------------------------------
; DATOS rebotes: las ocho direcciones en que se busca sitio al rebotar
;   0x7e86..0x7e96  (16 bytes)
DATA_rebotes:
	defb 008h,008h	; 7e86
	defb 008h,000h	; 7e88
	defb 008h,0f8h	; 7e8a
	defb 000h,008h	; 7e8c
	defb 000h,0f8h	; 7e8e
	defb 0f8h,008h	; 7e90
	defb 0f8h,000h	; 7e92
	defb 0f8h,0f8h	; 7e94

; ======================================================================
; CODIGO 0x7e96..0x7f12  (124 bytes)
; ======================================================================


arma_toca:		; El arma en el aire contra el recuadro DE-BC: acarreo y, en A, lo que quita
	push hl			;7e96
	push de			;7e97
	push bc			;7e98
	ld a,(0c025h)		;7e99   ; ya ha estallado
	or a			;7e9c
	jp nz,L_7EFE		;7e9d   ; si no es 0
	ld a,(0c02bh)		;7ea0   ; no hay arma
	or a			;7ea3
	jp z,L_7EFE		;7ea4   ; si es 0
	ld (0c0d3h),de		;7ea7   ; apunta casilla de trabajo
	ld (0c0d5h),bc		;7eab   ; apunta casilla de trabajo
	ld a,(0db54h)		;7eaf   ; Y del arma
	ld d,a			;7eb2
	ld a,(0db55h)		;7eb3   ; X del arma
	ld e,a			;7eb6
	push de			;7eb7
	pop bc			;7eb8
	ld a,(0c01eh)		;7eb9   ; arma elegida (0 = ninguna)
	dec a			;7ebc
	ld l,a			;7ebd
	ld h,000h		;7ebe
	add hl,hl			;7ec0
	add hl,hl			;7ec1   ; arriba
	push de			;7ec2
	ld de,07f19h		;7ec3   ; cuatro bytes por arma
	add hl,de			;7ec6
	pop de			;7ec7
	ld a,d			;7ec8
	add a,(hl)			;7ec9   ; izquierda
	ld d,a			;7eca
	inc hl			;7ecb
	ld a,e			;7ecc
	add a,(hl)			;7ecd   ; abajo
	ld e,a			;7ece
	inc hl			;7ecf
	ld a,b			;7ed0
	add a,(hl)			;7ed1   ; derecha
	ld b,a			;7ed2
	inc hl			;7ed3
	ld a,c			;7ed4
	add a,(hl)			;7ed5
	ld c,a			;7ed6
se_cruzan:		; Si dos recuadros se tocan
	ld hl,(0c0d3h)		;7ed7   ; casilla de trabajo
	ld a,h			;7eda
	ld hl,(0c0d5h)		;7edb   ; casilla de trabajo
	ld l,a			;7ede
	ld a,b			;7edf
	cp l			;7ee0
	jp c,L_7EFE		;7ee1
	ld a,h			;7ee4
	cp d			;7ee5
	jp c,L_7EFE		;7ee6
	ld hl,(0c0d3h)		;7ee9   ; casilla de trabajo
	ld a,l			;7eec
	ld hl,(0c0d5h)		;7eed   ; casilla de trabajo
	ld h,a			;7ef0
	ld a,c			;7ef1
	cp h			;7ef2
	jp c,L_7EFE		;7ef3
	ld a,l			;7ef6
	cp e			;7ef7
	jp c,L_7EFE		;7ef8
	scf			;7efb
	jr L_7EFF		;7efc
L_7EFE:
	or a			;7efe
L_7EFF:
	push af			;7eff
	ld a,(0c01eh)		;7f00   ; arma elegida (0 = ninguna)
	dec a			;7f03
	ld l,a			;7f04
	ld h,000h		;7f05
	ld de,07f12h		;7f07
	add hl,de			;7f0a
	ld b,(hl)			;7f0b   ; lo que quita esa arma
	pop af			;7f0c
	ld a,b			;7f0d
	pop bc			;7f0e
	pop de			;7f0f
	pop hl			;7f10
	ret			;7f11

; ----------------------------------------------------------------------
; DATOS dano_arma: cuanto quita cada arma, de la 1 a la 7: 1, 2, 5, 8, 45, 10,
;   10
;   0x7f12..0x7f19  (7 bytes)
DATA_dano_arma:
	defb 001h,002h,005h,008h,02dh,00ah,00ah	; 7f12

; ----------------------------------------------------------------------
; DATOS caja_arma: por arma, el recuadro que golpea (Y, X, alto, ancho)
;   0x7f19..0x7f35  (28 bytes)
DATA_caja_arma:
	defb 005h,005h,00bh,00bh	; 7f19
	defb 000h,000h,003h,003h	; 7f1d
	defb 000h,000h,003h,003h	; 7f21
	defb 000h,000h,006h,006h	; 7f25
	defb 000h,000h,00fh,00fh	; 7f29
	defb 000h,000h,006h,006h	; 7f2d
	defb 005h,005h,00bh,00bh	; 7f31

; ======================================================================
; CODIGO 0x7f35..0x82af  (890 bytes)
; ======================================================================


chico_toca:		; El chico contra el recuadro DE-BC: acarreo si se tocan y no es invulnerable
	push hl			;7f35
	push de			;7f36
	push bc			;7f37
	ld hl,(0c0b8h)		;7f38   ; invulnerable
	ld a,h			;7f3b
	or l			;7f3c
	jp nz,L_7EFE		;7f3d
	ld a,(0fffeh)		;7f40   ; la trampa: siempre invulnerable
	or a			;7f43
	jp z,L_7F4F		;7f44   ; si es 0
	ld a,0ffh		;7f47
	ld (0c0b8h),a		;7f49   ; apunta vueltas que le quedan sin recibir dano
	jp L_7EFE		;7f4c   ; otra vuelta
L_7F4F:
	ld (0c0d3h),de		;7f4f   ; apunta casilla de trabajo
	ld (0c0d5h),bc		;7f53   ; apunta casilla de trabajo
	ld a,(0dafbh)		;7f57   ; Y del chico
	add a,003h		;7f5a   ; el recuadro del chico, tres puntos por dentro
	ld d,a			;7f5c
	ld a,(0dafch)		;7f5d   ; X del chico
	add a,003h		;7f60
	ld e,a			;7f62
	push de			;7f63
	pop bc			;7f64
	ld a,b			;7f65
	add a,009h		;7f66   ; y nueve de lado
	ld b,a			;7f68
	ld a,c			;7f69
	add a,009h		;7f6a
	ld c,a			;7f6c
	jp se_cruzan		;7f6d   ; si dos recuadros se tocan
revienta:		; Diez trozos en los sprites y doce estallidos alrededor
	ld iy,0db53h		;7f70   ; (lista de sprites de los enemigos)
	ld b,00ah		;7f74   ; diez trozos
L_7F76:
	push bc			;7f76
	push iy		;7f77
	push hl			;7f79
	call azar		;7f7a   ; repartidos al azar alrededor
	ld a,h			;7f7d
	and 01fh		;7f7e   ; un numero al azar
	sub 00fh		;7f80
	ld d,a			;7f82
	ld a,l			;7f83
	and 01fh		;7f84
	sub 00fh		;7f86
	ld e,a			;7f88
	pop hl			;7f89
	push hl			;7f8a
	ld a,d			;7f8b
	add a,h			;7f8c
	ld (iy+001h),a		;7f8d
	ld a,e			;7f90
	add a,l			;7f91
	ld (iy+002h),a		;7f92
	ld b,00ch		;7f95   ; doce estallidos
	ld a,005h		;7f97
	ld (0c025h),a		;7f99   ; apunta como va el arma: 0 vuela, 1 choca, 5 ha dado
L_7F9C:
	push bc			;7f9c
	call estalla		;7f9d   ; la explosion
	ld a,(0c0d2h)		;7fa0   ; contador de cuadros
	ld e,a			;7fa3
L_7FA4:
	ld a,(0c0d2h)		;7fa4   ; contador de cuadros
	cp e			;7fa7
	jr z,L_7FA4		;7fa8
	pop bc			;7faa
	djnz L_7F9C		;7fab   ; 12 veces
	pop hl			;7fad
	pop iy		;7fae
	pop bc			;7fb0
	djnz L_7F76		;7fb1   ; 10 veces
	ret			;7fb3
pinta_vida:		; La fuerza que le queda al jefe, arriba en el panel
	push af			;7fb4
	push de			;7fb5
	ld hl,03030h		;7fb6   ; en ASCII
	ld (0c0d3h),hl		;7fb9   ; apunta casilla de trabajo
	ld (0c0d5h),hl		;7fbc   ; apunta casilla de trabajo
	jp c,L_7FDC		;7fbf
	ld hl,0c0d4h		;7fc2   ; (casilla de trabajo)
	inc a			;7fc5
L_7FC6:
	cp 064h		;7fc6   ; las centenas
	jr c,L_7FCF		;7fc8
	sub 064h		;7fca
	inc (hl)			;7fcc
	jr L_7FC6		;7fcd   ; otra vuelta
L_7FCF:
	inc hl			;7fcf
L_7FD0:
	cp 00ah		;7fd0   ; las decenas
	jr c,L_7FD9		;7fd2
	sub 00ah		;7fd4
	inc (hl)			;7fd6
	jr L_7FD0		;7fd7   ; otra vuelta
L_7FD9:
	inc hl			;7fd9
	add a,(hl)			;7fda
	ld (hl),a			;7fdb
L_7FDC:
	ld hl,01999h		;7fdc   ; donde va el rotulo, arriba en el panel
	ld a,03bh		;7fdf
	call 0004dh		;7fe1   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	inc hl			;7fe4
	ld a,03bh		;7fe5
	call 0004dh		;7fe7   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	ld de,0c0d4h		;7fea   ; (casilla de trabajo)
	inc hl			;7fed
	ld a,(de)			;7fee
	call 0004dh		;7fef   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	inc hl			;7ff2
	inc de			;7ff3
	ld a,(de)			;7ff4
	call 0004dh		;7ff5   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	inc hl			;7ff8
	inc de			;7ff9
	ld a,(de)			;7ffa
	call 0004dh		;7ffb   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	inc hl			;7ffe
	ld a,03bh		;7fff
	call 0004dh		;8001   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	inc hl			;8004
	ld a,03bh		;8005
	call 0004dh		;8007   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	pop de			;800a
	pop af			;800b
	ret			;800c
suma_fuerza:		; Suma A (o resta, si es negativo) a la fuerza, en BCD; 999 de tope
	push bc			;800d
	push de			;800e
	push hl			;800f
	push ix		;8010
	push iy		;8012
	ld c,000h		;8014
	bit 7,a		;8016
	jp z,L_802A		;8018
	neg		;801b   ; es un golpe?
	ld c,001h		;801d
	ld b,a			;801f
	ld a,(0c0b3h)		;8020   ; lleva la cruz
	or a			;8023
	ld a,b			;8024
	jp z,L_802A		;8025
	srl a		;8028   ; con la cruz, la mitad
L_802A:
	ld b,000h		;802a
L_802C:
	sub 064h		;802c   ; las centenas
	inc b			;802e
	jp nc,L_802C		;802f
	add a,064h		;8032
	dec b			;8034
	ld d,b			;8035
	ld b,000h		;8036
L_8038:
	sub 00ah		;8038   ; las decenas
	inc b			;803a
	jp nc,L_8038		;803b
	add a,00ah		;803e
	dec b			;8040
	sla b		;8041
	sla b		;8043
	sla b		;8045
	sla b		;8047
	or b			;8049
	ld e,a			;804a
	ld hl,0db08h		;804b   ; (la fuerza, decenas y unidades)
	bit 0,c		;804e
	jp z,L_8069		;8050
	ld a,(hl)			;8053
	sub e			;8054
	daa			;8055   ; en BCD
	ld (hl),a			;8056
	dec hl			;8057
	ld a,(hl)			;8058
	sbc a,d			;8059
	jp c,L_8062		;805a
	daa			;805d   ; en BCD
	ld (hl),a			;805e
	jp L_807C		;805f
L_8062:
	xor a			;8062   ; no baja de 0
	ld (hl),a			;8063
	inc hl			;8064
	ld (hl),a			;8065
	jp L_807C		;8066
L_8069:
	ld a,(hl)			;8069
	add a,e			;806a
	daa			;806b   ; en BCD
	ld (hl),a			;806c
	dec hl			;806d
	ld a,(hl)			;806e
	adc a,d			;806f
	daa			;8070   ; en BCD
	ld (hl),a			;8071
	and 0f0h		;8072   ; de 1000 para arriba, 999
	jp z,L_807C		;8074
	ld (hl),009h		;8077
	inc hl			;8079
	ld (hl),099h		;807a
L_807C:
	ld hl,0db07h		;807c   ; (la fuerza, centenas)
	ld a,(hl)			;807f
	and 00fh		;8080
	add a,030h		;8082   ; a letra
	ld (0d940h),a		;8084   ; apunta las cifras de la fuerza
	inc hl			;8087
	ld a,(hl)			;8088
	and 0f0h		;8089
	srl a		;808b
	srl a		;808d
	srl a		;808f
	srl a		;8091
	add a,030h		;8093   ; a cifra
	ld (0d941h),a		;8095   ; apunta las cifras de la fuerza
	ld a,(hl)			;8098
	and 00fh		;8099
	add a,030h		;809b   ; a cifra
	ld (0d942h),a		;809d   ; apunta las cifras de la fuerza
	ld de,0197bh		;80a0
	ld hl,0d940h		;80a3   ; (las cifras de la fuerza)
	ld bc,00003h		;80a6
	call quita_gancho		;80a9   ; quita la interrupcion del juego
	call 0005ch		;80ac   ; BIOS LDIRVM - Block transfers to VRAM from memory | copia a la VRAM
	call pon_gancho		;80af   ; engancha la interrupcion del juego
	ld ix,0db07h		;80b2   ; (la fuerza, centenas)
	ld a,(ix+000h)		;80b6
	or (ix+001h)		;80b9
	jp nz,L_80C4		;80bc
	ld a,0ffh		;80bf   ; a 0: se acabo
	ld (0c032h),a		;80c1   ; apunta se ha quedado sin fuerza
L_80C4:
	pop iy		;80c4
	pop ix		;80c6
	pop hl			;80c8
	pop de			;80c9
	pop bc			;80ca
	ret			;80cb
suma_puntos:		; Suma HL puntos, y al TOP si lo pasa
	push bc			;80cc
	push de			;80cd
	push ix		;80ce
	push iy		;80d0
	ld ix,0c0d3h		;80d2   ; (casilla de trabajo)
	xor a			;80d6
	ld de,02710h		;80d7
L_80DA:
	or a			;80da   ; las decenas de millar
	sbc hl,de		;80db
	jp c,L_80E4		;80dd
	inc a			;80e0
	jp L_80DA		;80e1   ; otra vuelta
L_80E4:
	ld (ix+000h),a		;80e4   ; cifras altas
	add hl,de			;80e7
	xor a			;80e8
	ld de,003e8h		;80e9
L_80EC:
	or a			;80ec   ; los millares
	sbc hl,de		;80ed
	jp c,L_80F7		;80ef
	add a,010h		;80f2
	jp L_80EC		;80f4   ; otra vuelta
L_80F7:
	add hl,de			;80f7
	ld de,00064h		;80f8
L_80FB:
	or a			;80fb   ; las centenas
	sbc hl,de		;80fc
	jp c,L_8105		;80fe
	inc a			;8101
	jp L_80FB		;8102   ; otra vuelta
L_8105:
	ld (ix+001h),a		;8105   ; cifras de en medio
	add hl,de			;8108
	xor a			;8109
	ld de,0000ah		;810a
L_810D:
	or a			;810d   ; las decenas
	sbc hl,de		;810e
	jp c,L_8118		;8110
	add a,010h		;8113
	jp L_810D		;8115   ; otra vuelta
L_8118:
	add hl,de			;8118
	add a,l			;8119
	ld (ix+002h),a		;811a   ; cifras bajas
	ld a,(0c0b7h)		;811d   ; los puntos, cifras bajas
	add a,(ix+002h)		;8120   ; cifras bajas
	daa			;8123   ; en BCD
	ld (0c0b7h),a		;8124   ; apunta los puntos, cifras bajas
	ld a,(0c0b6h)		;8127   ; los puntos, cifras de en medio
	adc a,(ix+001h)		;812a   ; cifras de en medio
	daa			;812d   ; en BCD
	ld (0c0b6h),a		;812e   ; apunta los puntos, cifras de en medio
	ld a,(0c0b5h)		;8131   ; los puntos, cifras altas
	adc a,(ix+000h)		;8134   ; cifras altas
	daa			;8137   ; en BCD
	ld (0c0b5h),a		;8138   ; apunta los puntos, cifras altas
	ld ix,0daf2h		;813b   ; (el TOP, cifras altas)
	ld a,(0c0b5h)		;813f   ; los puntos, cifras altas
	cp (ix+000h)		;8142   ; cifras altas
	jp c,L_8178		;8145
	jp z,L_814E		;8148
	jp L_8166		;814b
L_814E:
	ld a,(0c0b6h)		;814e   ; los puntos, cifras de en medio
	cp (ix+001h)		;8151   ; cifras de en medio
	jp c,L_8178		;8154
	jp z,L_815D		;8157
	jp L_8166		;815a
L_815D:
	ld a,(0c0b7h)		;815d   ; los puntos, cifras bajas
	cp (ix+002h)		;8160   ; cifras bajas
	jp c,L_8178		;8163
L_8166:
	ld a,(0c0b5h)		;8166   ; nuevo TOP
	ld (ix+000h),a		;8169   ; cifras altas
	ld a,(0c0b6h)		;816c   ; los puntos, cifras de en medio
	ld (ix+001h),a		;816f   ; cifras de en medio
	ld a,(0c0b7h)		;8172   ; los puntos, cifras bajas
	ld (ix+002h),a		;8175   ; cifras bajas
L_8178:
	ld hl,0daf2h		;8178   ; (el TOP, cifras altas)
	ld de,0d81fh		;817b   ; (las cifras del TOP)
	call cinco_cifras		;817e   ; tres bytes en BCD -> cinco cifras
	ld hl,0c0b5h		;8181   ; (los puntos, cifras altas)
	ld de,0d85fh		;8184   ; (las cifras de los puntos)
	call cinco_cifras		;8187   ; tres bytes en BCD -> cinco cifras
	call quita_gancho		;818a   ; quita la interrupcion del juego
	ld hl,0d81fh		;818d   ; (las cifras del TOP)
	ld de,0185ah		;8190   ; VRAM: fila 2, columna 26
	ld bc,00005h		;8193   ; 5 bytes
	call 0005ch		;8196   ; BIOS LDIRVM - Block transfers to VRAM from memory | copia a la VRAM
	ld hl,0d85fh		;8199   ; (las cifras de los puntos)
	ld de,0189ah		;819c   ; VRAM: fila 4, columna 26
	ld bc,00005h		;819f   ; 5 bytes
	call 0005ch		;81a2   ; BIOS LDIRVM - Block transfers to VRAM from memory | copia a la VRAM
	call pon_gancho		;81a5   ; engancha la interrupcion del juego
	pop iy		;81a8
	pop ix		;81aa
	pop de			;81ac
	pop bc			;81ad
	ret			;81ae
cinco_cifras:		; Tres bytes en BCD -> cinco cifras
	ld a,(hl)			;81af
	and 00fh		;81b0
	add a,030h		;81b2   ; a cifra
	ld (de),a			;81b4
	inc hl			;81b5
	inc de			;81b6
	ld b,002h		;81b7
L_81B9:
	ld a,(hl)			;81b9   ; dos cifras por byte
	and 0f0h		;81ba
	srl a		;81bc
	srl a		;81be
	srl a		;81c0
	srl a		;81c2
	add a,030h		;81c4   ; a cifra
	ld (de),a			;81c6
	inc de			;81c7
	ld a,(hl)			;81c8
	and 00fh		;81c9
	add a,030h		;81cb   ; a cifra
	ld (de),a			;81cd
	inc hl			;81ce
	inc de			;81cf
	djnz L_81B9		;81d0   ; 2 veces
	ret			;81d2
un_minuto:		; Pasa un minuto en el reloj de la casa
	ld ix,0db09h		;81d3   ; (la hora de la casa)
	ld a,(ix+001h)		;81d7   ; los minutos
	inc a			;81da
	daa			;81db   ; en BCD
	cp 060h		;81dc   ; 60 minutos, una hora
	jp z,L_81E7		;81de
	ld (ix+001h),a		;81e1   ; los minutos
	jp L_8202		;81e4
L_81E7:
	ld (ix+001h),000h		;81e7   ; los minutos
	ld a,(ix+000h)		;81eb   ; la hora
	inc a			;81ee
	daa			;81ef   ; en BCD
	cp 024h		;81f0   ; 24 horas, otro dia
	jp z,L_81FB		;81f2
	ld (ix+000h),a		;81f5   ; la hora
	jp L_8202		;81f8
L_81FB:
	ld (ix+000h),000h		;81fb   ; la hora
	jp L_8202		;81ff
L_8202:
	ld hl,0da9fh		;8202   ; (las cifras del reloj)
	ld ix,0db09h		;8205   ; (la hora de la casa)
	ld a,(ix+000h)		;8209   ; la hora
	and 0f0h		;820c
	rrca			;820e
	rrca			;820f
	rrca			;8210
	rrca			;8211
	add a,030h		;8212   ; a cifra
	ld (hl),a			;8214
	inc hl			;8215
	ld a,(ix+000h)		;8216   ; la hora
	and 00fh		;8219
	add a,030h		;821b   ; a cifra
	ld (hl),a			;821d
	inc hl			;821e
	ld (hl),05eh		;821f
	inc hl			;8221
	ld a,(ix+001h)		;8222   ; los minutos
	and 0f0h		;8225
	rrca			;8227
	rrca			;8228
	rrca			;8229
	rrca			;822a
	add a,030h		;822b   ; a cifra
	ld (hl),a			;822d
	inc hl			;822e
	ld a,(ix+001h)		;822f   ; los minutos
	and 00fh		;8232
	add a,030h		;8234   ; a cifra
	ld (hl),a			;8236
	ld hl,0da9fh		;8237   ; (las cifras del reloj)
	ld de,01adah		;823a   ; VRAM: fila 22, columna 26
	ld bc,00005h		;823d   ; 5 bytes
	call 0005ch		;8240   ; BIOS LDIRVM - Block transfers to VRAM from memory | copia a la VRAM
	ret			;8243
ruido:		; El efecto A (0 a 7): diez registros del PSG
	ld l,a			;8244   ; por diez
	ld h,000h		;8245
	add hl,hl			;8247
	push hl			;8248
	add hl,hl			;8249
	add hl,hl			;824a
	pop de			;824b
	add hl,de			;824c
	ld de,082afh		;824d
	add hl,de			;8250
	ld b,00ah		;8251   ; diez registros
L_8253:
	ld e,(hl)			;8253
	ld a,00eh		;8254   ; R4 el primero
	sub b			;8256
	cp 008h		;8257   ; los volumenes los lleva la musica
	jp z,L_8264		;8259
	cp 009h		;825c
	jp z,L_8264		;825e
	call 00093h		;8261   ; BIOS WRTPSG - Writes data to PSG-register | lo escribe en el PSG
L_8264:
	inc hl			;8264
	djnz L_8253		;8265   ; 10 veces
	ret			;8267
grita:		; La voz, bit a bit por el altavoz del teclado
	ld ix,082ffh		;8268   ; principio y final
	ld l,(ix+000h)		;826c
	ld h,(ix+001h)		;826f
	ld e,(ix+002h)		;8272
	ld d,(ix+003h)		;8275
	di			;8278
L_8279:
	ld b,008h		;8279   ; ocho bits por byte
	inc hl			;827b
	ld a,l			;827c
	cp e			;827d
	jp nz,L_8284		;827e
	ld a,h			;8281
	cp d			;8282
	ret z			;8283
L_8284:
	call lee_pagina_0		;8284   ; el byte de
L_8287:
	ld c,a			;8287
	and 080h		;8288   ; el bit de arriba
	call 00135h		;828a   ; BIOS CHGSND - Alternates the 1-bit sound port status | al altavoz
	ld a,c			;828d
	rlca			;828e   ; el siguiente
	djnz L_8294		;828f
	jp L_8279		;8291   ; otra vuelta
L_8294:
	ld (00000h),de		;8294   ; seis veces nada: el ritmo de la voz
	ld (00000h),de		;8298
	ld (00000h),de		;829c
	ld (00000h),de		;82a0
	ld (00000h),de		;82a4
	ld (00000h),de		;82a8
	jp L_8287		;82ac   ; otra vuelta

; ----------------------------------------------------------------------
; DATOS efectos: los ocho ruidos: diez registros del PSG cada uno (R4 a R13;
;   los R8 y R9 van en su sitio pero no se escriben: el volumen queda a cargo
;   de 0x4E76)
;   0x82af..0x82ff  (80 bytes)
DATA_efectos:
	defb 001h,000h,01fh,098h,000h,000h,010h,002h,00fh,001h	; 82af  ..........
	defb 0ffh,07fh,01fh,098h,000h,000h,010h,064h,032h,002h	; 82b9  .......d2.
	defb 031h,000h,000h,098h,000h,000h,010h,053h,00ch,004h	; 82c3  1......S..
	defb 040h,00ch,018h,098h,000h,000h,010h,000h,058h,002h	; 82cd  @.......X.
	defb 040h,000h,000h,098h,000h,000h,010h,000h,002h,001h	; 82d7  @.........
	defb 000h,00fh,01fh,098h,000h,000h,010h,0ffh,03fh,003h	; 82e1  ........?.
	defb 040h,000h,000h,098h,000h,000h,010h,0ffh,000h,001h	; 82eb  @.........
	defb 078h,000h,011h,098h,000h,000h,010h,0ffh,002h,007h	; 82f5  x.........

; ----------------------------------------------------------------------
; DATOS limites_voz: principio y final de la voz
;   0x82ff..0x8303  (4 bytes)
DATA_limites_voz:
	defw 01ed0h,01fffh	; 82ff  -> DATA_voz 0x1fff

; ======================================================================
; CODIGO 0x8303..0x8509  (518 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  EL DIA Y LA NOCHE  =====
; ----------------------------------------------------------------------
anochece:		; A las 22 h, a oscuras
	ld a,(0c0b1h)		;8303   ; 1 de noche, 3 acaba de encender la lampara
	or a			;8306
	ret nz			;8307   ; si no es 0
	ld a,(0db09h)		;8308   ; la hora de la casa
	cp 022h		;830b   ; las 22
	ret nz			;830d   ; la hora de la casa distinto de 34
	ld a,001h		;830e   ; de noche
	ld (0c0b1h),a		;8310   ; apunta 1 de noche, 3 acaba de encender la lampara
	ld a,(0c0b4h)		;8313   ; los enemigos de la habitacion ya estan puestos
	push af			;8316
	xor a			;8317   ; los sprites, quietos mientras tanto
	ld (0c0b4h),a		;8318   ; apunta los enemigos de la habitacion ya estan puestos
	call parpadea		;831b   ; sesenta apagones de pantalla
	call a_oscuras		;831e   ; pinta de negro las letras de la casa
	pop af			;8321
	ld (0c0b4h),a		;8322   ; apunta los enemigos de la habitacion ya estan puestos
	ret			;8325
parpadea:		; Sesenta apagones de pantalla, uno por cuadro
	ld d,03ch		;8326   ; 60 veces
	ld a,(0c004h)		;8328   ; interrupciones, hasta 60: un minuto de la casa
L_832B:
	ld e,a			;832b
	call 00041h		;832c   ; BIOS DISSCR - Inhibits the screen display | apaga la pantalla
L_832F:
	ld a,(0c004h)		;832f   ; interrupciones, hasta 60: un minuto de la casa
	cp e			;8332
	jr z,L_832F		;8333
	ld e,a			;8335
	call 00044h		;8336   ; BIOS ENASCR - Displays the screen | enciende la pantalla
L_8339:
	ld a,(0c004h)		;8339   ; interrupciones, hasta 60: un minuto de la casa
	cp e			;833c
	jr z,L_8339		;833d
	dec d			;833f
	jr nz,L_832B		;8340
	ret			;8342
a_oscuras:		; Pinta de negro las letras de la casa; las de los objetos quedan en amarillo
	call quita_gancho		;8343   ; quita la interrupcion del juego
	ld hl,02000h		;8346   ; VRAM: el color de la letra 0x00, tercio 1
	ld bc,00180h		;8349   ; 384 bytes
	ld a,011h		;834c   ; negro sobre negro
	call 00056h		;834e   ; BIOS FILVRM - Fills VRAM with value | rellena la VRAM
	ld hl,02380h		;8351   ; VRAM: el color de la letra 0x70, tercio 1
	ld bc,002f0h		;8354   ; 752 bytes
	ld a,011h		;8357
	call 00056h		;8359   ; BIOS FILVRM - Fills VRAM with value | rellena la VRAM
	ld hl,02730h		;835c   ; VRAM: el color de la letra 0xE6, tercio 1
	ld bc,000d0h		;835f   ; 208 bytes
	ld a,011h		;8362
	call 00056h		;8364   ; BIOS FILVRM - Fills VRAM with value | rellena la VRAM
	ld b,0c0h		;8367
	ld hl,02670h		;8369   ; VRAM: el color de la letra 0xCE, tercio 1
L_836C:
	call 0004ah		;836c   ; BIOS RDVRM - Reads the content of VRAM | lee la VRAM
	and 0f0h		;836f   ; la tinta
	cp 010h		;8371   ; si era negra
	jp nz,L_8378		;8373
	ld a,0e0h		;8376   ; amarillo oscuro
L_8378:
	or 001h		;8378
	call 0004dh		;837a   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	inc hl			;837d
	djnz L_836C		;837e   ; 192 veces
	ld hl,02800h		;8380   ; VRAM: el color de la letra 0x00, tercio 2
	ld bc,00180h		;8383   ; 384 bytes
	ld a,011h		;8386
	call 00056h		;8388   ; BIOS FILVRM - Fills VRAM with value | rellena la VRAM
	ld hl,02b80h		;838b   ; VRAM: el color de la letra 0x70, tercio 2
	ld bc,002f0h		;838e   ; 752 bytes
	ld a,011h		;8391
	call 00056h		;8393   ; BIOS FILVRM - Fills VRAM with value | rellena la VRAM
	ld hl,02f30h		;8396   ; VRAM: el color de la letra 0xE6, tercio 2
	ld bc,000d0h		;8399   ; 208 bytes
	ld a,011h		;839c
	call 00056h		;839e   ; BIOS FILVRM - Fills VRAM with value | rellena la VRAM
	ld b,0c0h		;83a1
	ld hl,02e70h		;83a3   ; VRAM: el color de la letra 0xCE, tercio 2
L_83A6:
	call 0004ah		;83a6   ; BIOS RDVRM - Reads the content of VRAM | lee la VRAM
	and 0f0h		;83a9
	cp 010h		;83ab
	jp nz,L_83B2		;83ad
	ld a,0e0h		;83b0
L_83B2:
	or 001h		;83b2
	call 0004dh		;83b4   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	inc hl			;83b7
	djnz L_83A6		;83b8   ; 192 veces
	ld hl,03000h		;83ba   ; VRAM: el color de la letra 0x00, tercio 3
	ld bc,00180h		;83bd   ; 384 bytes
	ld a,011h		;83c0
	call 00056h		;83c2   ; BIOS FILVRM - Fills VRAM with value | rellena la VRAM
	ld hl,03380h		;83c5   ; VRAM: el color de la letra 0x70, tercio 3
	ld bc,002f0h		;83c8   ; 752 bytes
	ld a,011h		;83cb
	call 00056h		;83cd   ; BIOS FILVRM - Fills VRAM with value | rellena la VRAM
	ld hl,03730h		;83d0   ; VRAM: el color de la letra 0xE6, tercio 3
	ld bc,000d0h		;83d3   ; 208 bytes
	ld a,011h		;83d6
	call 00056h		;83d8   ; BIOS FILVRM - Fills VRAM with value | rellena la VRAM
	ld b,0c0h		;83db
	ld hl,03670h		;83dd   ; VRAM: el color de la letra 0xCE, tercio 3
L_83E0:
	call 0004ah		;83e0   ; BIOS RDVRM - Reads the content of VRAM | lee la VRAM
	and 0f0h		;83e3
	cp 010h		;83e5
	jp nz,L_83EC		;83e7
	ld a,0e0h		;83ea
L_83EC:
	or 001h		;83ec
	call 0004dh		;83ee   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	inc hl			;83f1
	djnz L_83E0		;83f2   ; 192 veces
	call pon_gancho		;83f4   ; engancha la interrupcion del juego
	ret			;83f7
amanece:		; A las 4, o con la lampara, vuelve la luz
	ld a,(0c0b1h)		;83f8   ; 1 de noche, 3 acaba de encender la lampara
	or a			;83fb
	ret z			;83fc   ; si es 0
	cp 003h		;83fd   ; la lampara la ha pedido
	jr nz,L_8408		;83ff
	ld a,002h		;8401
	ld (0c0b1h),a		;8403   ; apunta 1 de noche, 3 acaba de encender la lampara
	jr L_841A		;8406
L_8408:
	ld a,(0db09h)		;8408   ; las 4
	cp 004h		;840b
	ret nz			;840d   ; la hora de la casa distinto de 4
	ld a,(0c0b1h)		;840e   ; 1 de noche, 3 acaba de encender la lampara
	ld b,a			;8411
	xor a			;8412
	ld (0c0b1h),a		;8413   ; apunta 1 de noche, 3 acaba de encender la lampara
	ld a,b			;8416
	cp 001h		;8417
	ret nz			;8419
L_841A:
	ld a,(0c0b4h)		;841a   ; los enemigos de la habitacion ya estan puestos
	push af			;841d
	xor a			;841e
	ld (0c0b4h),a		;841f   ; apunta los enemigos de la habitacion ya estan puestos
	call sube_letras		;8422   ; sube los juegos de letras a los tres tercios de la pantalla y les pone el color de la fase
	call panel_arma		;8425   ; el dibujo del arma elegida
	call parpadea		;8428   ; sesenta apagones de pantalla
	pop af			;842b
	ld (0c0b4h),a		;842c   ; apunta los enemigos de la habitacion ya estan puestos
	ret			;842f
sin_fuerza:		; Sin fuerza: el chico cae y la pantalla se deshace. Disparo y arriba-izquierda, se continua
	ld a,(0c032h)		;8430   ; se ha quedado sin fuerza
	or a			;8433
	ret z			;8434   ; si es 0
	xor a			;8435
	call musica		;8436   ; pide una melodia
	call quita_enemigos		;8439   ; vacia la lista de sprites y las banderas de los grupos
	ld a,(0db4eh)		;843c   ; color de la ropa
	ld (0db06h),a		;843f   ; apunta color del chico
	call pinta_chico		;8442   ; los tres sprites del chico y sus dibujos
	call pinta_chico		;8445   ; los tres sprites del chico y sus dibujos
	ld ix,08509h		;8448
	ld b,003h		;844c   ; tres pasos de la caida
L_844E:
	push bc			;844e
	ld b,003h		;844f
L_8451:
	push ix		;8451
	push bc			;8453
	ld l,(ix+000h)		;8454   ; de donde
	ld h,(ix+001h)		;8457   ; de donde
	ld e,(ix+002h)		;845a   ; a donde
	ld d,(ix+003h)		;845d   ; a donde
	ld bc,00020h		;8460   ; 32 bytes
	call sube_del_cartucho		;8463   ; BC bytes de HL
	pop bc			;8466
	pop ix		;8467
	ld de,00004h		;8469
	add ix,de		;846c
	djnz L_8451		;846e   ; 3 veces
	ld b,002h		;8470
L_8472:
	ld hl,00000h		;8472   ; 549.3 ms
	call pausa		;8475   ; cuenta HL hacia atras
	djnz L_8472		;8478   ; 2 veces
	pop bc			;847a
	djnz L_844E		;847b   ; 3 veces
	call quita_gancho		;847d   ; quita la interrupcion del juego
L_8480:
	call azar		;8480   ; una columna al azar
	ld a,h			;8483
	or a			;8484
	jr z,L_8480		;8485
	cp 019h		;8487   ; de 1 a 24
	jr nc,L_8480		;8489
	ld hl,01800h		;848b   ; VRAM: fila 0, columna 0
	ld d,000h		;848e
	ld e,a			;8490
	add hl,de			;8491
	ld de,00020h		;8492   ; VRAM: el dibujo de la letra 0x04, tercio 1
	ld b,018h		;8495
L_8497:
	call 0004ah		;8497   ; BIOS RDVRM - Reads the content of VRAM | lee la VRAM
	or a			;849a
	jr nz,L_84A2		;849b
	add hl,de			;849d   ; baja por ella
	djnz L_8497		;849e   ; 24 veces
	jr L_8480		;84a0   ; otra vuelta
L_84A2:
	xor a			;84a2   ; borra una letra mas
	call 0004dh		;84a3   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	ld b,018h		;84a6
	ld hl,01ae1h		;84a8   ; la ultima fila
L_84AB:
	call 0004ah		;84ab   ; BIOS RDVRM - Reads the content of VRAM | queda algo?
	or a			;84ae
	jr nz,L_8480		;84af
	inc hl			;84b1
	djnz L_84AB		;84b2   ; 24 veces
	ld b,000h		;84b4   ; 256 intentos
L_84B6:
	push bc			;84b6
	ld hl,001f4h		;84b7   ; 4.2 ms
	call pausa		;84ba   ; cuenta HL hacia atras
	call lee_disparo		;84bd   ; espacio o boton 1
	or a			;84c0   ; hay que tener el disparo
	jr z,L_84CA		;84c1   ; suelto
	call lee_mando		;84c3   ; cursores o mando 1: la direccion mas alta de las dos
	cp 008h		;84c6   ; y arriba a la izquierda
	jr z,L_84CF		;84c8
L_84CA:
	pop bc			;84ca   ; no: GAME OVER
	djnz L_84B6		;84cb   ; 256 veces
	ei			;84cd
	ret			;84ce
L_84CF:
	pop af			;84cf   ; continua
	xor a			;84d0
	ld (0c032h),a		;84d1   ; apunta se ha quedado sin fuerza
	ld a,032h		;84d4   ; con 50 de fuerza
	call suma_fuerza		;84d6   ; suma A
	ld a,005h		;84d9   ; melodia 5: la casa
	call musica		;84db   ; pide una melodia
	xor a			;84de   ; los puntos, a cero
	ld (0c0b5h),a		;84df   ; apunta los puntos, cifras altas
	ld (0c0b6h),a		;84e2   ; apunta los puntos, cifras de en medio
	ld (0c0b7h),a		;84e5   ; apunta los puntos, cifras bajas
	ld hl,00000h		;84e8   ; 0 puntos
	call suma_puntos		;84eb   ; suma HL puntos
	ld hl,0852dh		;84ee
	ld de,01829h		;84f1   ; VRAM: fila 1, columna 9
	ld bc,00008h		;84f4   ; 8 bytes
	call sube_del_cartucho		;84f7   ; BC bytes de HL
	ld b,005h		;84fa
L_84FC:
	ld hl,00000h		;84fc   ; 549.3 ms
	call pausa		;84ff   ; cuenta HL hacia atras
	djnz L_84FC		;8502   ; 5 veces
	call sube_pantalla		;8504   ; la copia de la pantalla
	ei			;8507
	ret			;8508

; ----------------------------------------------------------------------
; DATOS dibujos_caida: los tres pasos de la caida, tres sprites cada uno: de
;   donde y a que VRAM
;   0x8509..0x852d  (36 bytes)
DATA_dibujos_caida:
	defw 0fc00h,03800h	; 8509  -> 0xfc00 DATA_dibujo_titulo
	defw 0fc20h,03820h	; 850d
	defw 0fc40h,03840h	; 8511
	defw 0fc60h,03800h	; 8515  -> 0xfc60 DATA_dibujo_titulo
	defw 0fc80h,03820h	; 8519
	defw 0fca0h,03840h	; 851d
	defw 0fcc0h,03800h	; 8521  -> 0xfcc0 DATA_dibujo_titulo
	defw 0fce0h,03820h	; 8525
	defw 0fd00h,03840h	; 8529

; ----------------------------------------------------------------------
; DATOS txt_continue: "CONTINUE"
;   0x852d..0x8535  (8 bytes)
DATA_txt_continue:
	defb 043h,04fh,04eh,054h,049h,04eh,055h,045h	; 852d  CONTINUE

; ----------------------------------------------------------------------
; DATOS tabla_puertas: los agujeros y las trampillas: habitacion, a donde va,
;   ventana, X, Y, color del suelo, texto del panel y fases ("0-1")
;   0x8535..0x887d  (840 bytes)
DATA_tabla_puertas:
	defw 0c27ah,0a252h,0c8bbh	; 8535
	defb 060h,098h	; 853b
	defb 007h	; 853d
	defw 08885h	; 853e  -> DATA_panel_vacio
	defb 030h,02dh,031h	; 8540
	defb 0e0h,09eh,096h	; 8543
	defb 0a3h,055h,0c9h	; 8546
	defb 090h,090h,000h	; 8549
	defb 085h,088h,030h	; 854c
	defb 02dh,031h,0feh	; 854f
	defb 09eh,000h,0a0h	; 8552
	defb 0bbh,0c8h,090h	; 8555
	defb 098h,007h,085h	; 8558
	defb 088h,030h,02dh	; 855b
	defb 031h,02ch,0a1h	; 855e
	defb 058h,0a2h,0bbh	; 8561
	defb 0c8h,060h,098h	; 8564
	defb 003h,085h,088h	; 8567
	defb 031h,02dh,032h	; 856a
	defb 09eh,0a4h,0e6h	; 856d
	defb 0adh,025h,0c8h	; 8570
	defb 060h,090h,000h	; 8573
	defb 085h,088h,030h	; 8576
	defb 02dh,032h,04eh	; 8579
	defb 0a9h,09eh,0a4h	; 857c
	defb 0bbh,0c8h,090h	; 857f
	defb 098h,003h,085h	; 8582
	defb 088h,030h,02dh	; 8585
	defb 032h,074h,0aah	; 8588
	defb 09eh,0a4h,0bbh	; 858b
	defb 0c8h,090h,098h	; 858e
	defb 003h,085h,088h	; 8591
	defb 030h,02dh,032h	; 8594
	defb 08ah,0a3h,05eh	; 8597
	defb 0a2h,0bbh,0c8h	; 859a
	defb 060h,098h,009h	; 859d
	defb 085h,088h,032h	; 85a0
	defb 02dh,033h,012h	; 85a3
	defb 0a0h,0d4h,0bch	; 85a6
	defb 055h,0c9h,070h	; 85a9
	defb 090h,000h,085h	; 85ac
	defb 088h,030h,02dh	; 85af
	defb 033h,03ch,0b8h	; 85b2
	defb 012h,0a0h,0bbh	; 85b5
	defb 0c8h,090h,098h	; 85b8
	defb 009h,085h,088h	; 85bb
	defb 030h,02dh,033h	; 85be
	defb 064h,0a2h,036h	; 85c1
	defb 0a9h,0bbh,0c8h	; 85c4
	defb 060h,098h,00ah	; 85c7
	defb 085h,088h,033h	; 85ca
	defb 02dh,034h,0b8h	; 85cd
	defb 0a5h,07ah,0aah	; 85d0
	defb 055h,0c9h,060h	; 85d3
	defb 090h,000h,085h	; 85d6
	defb 088h,030h,02dh	; 85d9
	defb 034h,0bch,0a4h	; 85dc
	defb 02ah,0a9h,0bbh	; 85df
	defb 0c8h,060h,065h	; 85e2
	defb 00ah,085h,088h	; 85e5
	defb 030h,02dh,034h	; 85e8
	defb 082h,0abh,042h	; 85eb
	defb 0a9h,0bbh,0c8h	; 85ee
	defb 060h,098h,00eh	; 85f1
	defb 085h,088h,034h	; 85f4
	defb 02dh,035h,0c4h	; 85f7
	defb 0a5h,0b0h,0bch	; 85fa
	defb 051h,0c9h,076h	; 85fd
	defb 090h,000h,085h	; 8600
	defb 088h,030h,02dh	; 8603
	defb 035h,0f2h,0b6h	; 8606
	defb 094h,0abh,0bbh	; 8609
	defb 0c8h,090h,090h	; 860c
	defb 00eh,085h,088h	; 860f
	defb 030h,02dh,035h	; 8612
	defb 08eh,0abh,020h	; 8615
	defb 0b0h,0bbh,0c8h	; 8618
	defb 060h,098h,005h	; 861b
	defb 085h,088h,035h	; 861e
	defb 02dh,036h,0a2h	; 8621
	defb 0ach,084h,0b2h	; 8624
	defb 055h,0c9h,070h	; 8627
	defb 090h,000h,085h	; 862a
	defb 088h,030h,02dh	; 862d
	defb 036h,0a0h,0abh	; 8630
	defb 0a2h,0ach,0bbh	; 8633
	defb 0c8h,020h,020h	; 8636
	defb 005h,085h,088h	; 8639
	defb 030h,02dh,036h	; 863c
	defb 0bah,0ach,004h	; 863f
	defb 0b7h,0bbh,0c8h	; 8642
	defb 060h,098h,00bh	; 8645
	defb 085h,088h,036h	; 8648
	defb 02dh,037h,06ch	; 864b
	defb 0a3h,0c8h,0bch	; 864e
	defb 0bbh,0c8h,060h	; 8651
	defb 098h,00dh,085h	; 8654
	defb 088h,030h,02dh	; 8657
	defb 038h,096h,0bbh	; 865a
	defb 0dah,0bch,055h	; 865d
	defb 0c9h,064h,090h	; 8660
	defb 000h,085h,088h	; 8663
	defb 030h,02dh,038h	; 8666
	defb 0aah,0b3h,0ceh	; 8669
	defb 0bch,0bbh,0c8h	; 866c
	defb 060h,098h,00dh	; 866f
	defb 097h,088h,030h	; 8672
	defb 02dh,038h,0cch	; 8675
	defb 0b5h,000h,0afh	; 8678
	defb 0bbh,0c8h,060h	; 867b
	defb 098h,005h,085h	; 867e
	defb 088h,037h,02dh	; 8681
	defb 036h,000h,0afh	; 8684
	defb 048h,0a9h,0bbh	; 8687
	defb 0c8h,060h,098h	; 868a
	defb 00eh,085h,088h	; 868d
	defb 030h,02dh,035h	; 8690
	defb 048h,0a9h,010h	; 8693
	defb 0a8h,0bbh,0c8h	; 8696
	defb 060h,098h,00ah	; 8699
	defb 085h,088h,030h	; 869c
	defb 02dh,034h,010h	; 869f
	defb 0a8h,006h,0a0h	; 86a2
	defb 0bbh,0c8h,060h	; 86a5
	defb 098h,009h,085h	; 86a8
	defb 088h,030h,02dh	; 86ab
	defb 033h,006h,0a0h	; 86ae
	defb 084h,0a3h,0bbh	; 86b1
	defb 0c8h,060h,098h	; 86b4
	defb 003h,085h,088h	; 86b7
	defb 030h,02dh,032h	; 86ba
	defb 084h,0a3h,04ch	; 86bd
	defb 0a2h,0bbh,0c8h	; 86c0
	defb 060h,098h,007h	; 86c3
	defb 085h,088h,030h	; 86c6
	defb 02dh,031h,026h	; 86c9
	defb 0a1h,0dah,09eh	; 86cc
	defb 0bbh,0c8h,060h	; 86cf
	defb 098h,007h,085h	; 86d2
	defb 088h,030h,02dh	; 86d5
	defb 031h,0b0h,0a4h	; 86d8
	defb 084h,0a3h,0bbh	; 86db
	defb 0c8h,060h,098h	; 86de
	defb 003h,085h,088h	; 86e1
	defb 030h,02dh,032h	; 86e4
	defb 06ah,0a2h,006h	; 86e7
	defb 0a0h,0bbh,0c8h	; 86ea
	defb 060h,098h,009h	; 86ed
	defb 085h,088h,030h	; 86f0
	defb 02dh,033h,07ch	; 86f3
	defb 0abh,010h,0a8h	; 86f6
	defb 0bbh,0c8h,060h	; 86f9
	defb 098h,00ah,085h	; 86fc
	defb 088h,030h,02dh	; 86ff
	defb 034h,068h,0aah	; 8702
	defb 048h,0a9h,0bbh	; 8705
	defb 0c8h,060h,098h	; 8708
	defb 00eh,085h,088h	; 870b
	defb 030h,02dh,035h	; 870e
	defb 0f4h,0aeh,000h	; 8711
	defb 0afh,0bbh,0c8h	; 8714
	defb 060h,098h,005h	; 8717
	defb 085h,088h,030h	; 871a
	defb 02dh,036h,0fah	; 871d
	defb 09fh,0e6h,09eh	; 8720
	defb 0bbh,0c8h,060h	; 8723
	defb 098h,007h,085h	; 8726
	defb 088h,030h,02dh	; 8729
	defb 030h,0e6h,09eh	; 872c
	defb 0fah,09fh,0bbh	; 872f
	defb 0c8h,060h,098h	; 8732
	defb 007h,085h,088h	; 8735
	defb 030h,02dh,031h	; 8738
	defb 0f8h,09eh,0ech	; 873b
	defb 09eh,0bbh,0c8h	; 873e
	defb 060h,098h,009h	; 8741
	defb 085h,088h,030h	; 8744
	defb 02dh,030h,0ech	; 8747
	defb 09eh,0f8h,09eh	; 874a
	defb 0bbh,0c8h,060h	; 874d
	defb 098h,009h,085h	; 8750
	defb 088h,030h,02dh	; 8753
	defb 033h,03eh,0a1h	; 8756
	defb 0cah,0a5h,0bbh	; 8759
	defb 0c8h,060h,098h	; 875c
	defb 009h,085h,088h	; 875f
	defb 030h,02dh,030h	; 8762
	defb 0cah,0a5h,03eh	; 8765
	defb 0a1h,0bbh,0c8h	; 8768
	defb 060h,098h,009h	; 876b
	defb 085h,088h,030h	; 876e
	defb 02dh,033h,0beh	; 8771
	defb 0a5h,0d0h,0a5h	; 8774
	defb 0bbh,0c8h,060h	; 8777
	defb 098h,00ah,085h	; 877a
	defb 088h,030h,02dh	; 877d
	defb 030h,0d0h,0a5h	; 8780
	defb 0beh,0a5h,0bbh	; 8783
	defb 0c8h,060h,098h	; 8786
	defb 00ah,085h,088h	; 8789
	defb 030h,02dh,034h	; 878c
	defb 00eh,0b0h,03ch	; 878f
	defb 0a9h,0bbh,0c8h	; 8792
	defb 060h,098h,005h	; 8795
	defb 085h,088h,030h	; 8798
	defb 02dh,030h,03ch	; 879b
	defb 0a9h,00eh,0b0h	; 879e
	defb 0bbh,0c8h,060h	; 87a1
	defb 098h,005h,085h	; 87a4
	defb 088h,030h,02dh	; 87a7
	defb 036h,0b4h,0ach	; 87aa
	defb 0aeh,0ach,0bbh	; 87ad
	defb 0c8h,060h,098h	; 87b0
	defb 005h,085h,088h	; 87b3
	defb 030h,02dh,030h	; 87b6
	defb 0aeh,0ach,0b4h	; 87b9
	defb 0ach,0bbh,0c8h	; 87bc
	defb 060h,098h,005h	; 87bf
	defb 085h,088h,030h	; 87c2
	defb 02dh,036h,01ch	; 87c5
	defb 0a8h,01ah,0b0h	; 87c8
	defb 0bbh,0c8h,060h	; 87cb
	defb 098h,00eh,085h	; 87ce
	defb 088h,030h,02dh	; 87d1
	defb 030h,01ah,0b0h	; 87d4
	defb 01ch,0a8h,0bbh	; 87d7
	defb 0c8h,060h,098h	; 87da
	defb 00eh,085h,088h	; 87dd
	defb 030h,02dh,035h	; 87e0
	defb 0beh,0b4h,026h	; 87e3
	defb 0b0h,0bbh,0c8h	; 87e6
	defb 060h,098h,00bh	; 87e9
	defb 085h,088h,030h	; 87ec
	defb 02dh,030h,026h	; 87ef
	defb 0b0h,0beh,0b4h	; 87f2
	defb 0bbh,0c8h,060h	; 87f5
	defb 098h,00bh,085h	; 87f8
	defb 088h,030h,02dh	; 87fb
	defb 037h,0feh,0b6h	; 87fe
	defb 0b6h,0a4h,0bbh	; 8801
	defb 0c8h,060h,098h	; 8804
	defb 00bh,085h,088h	; 8807
	defb 030h,02dh,030h	; 880a
	defb 0b6h,0a4h,0feh	; 880d
	defb 0b6h,0bbh,0c8h	; 8810
	defb 060h,098h,00bh	; 8813
	defb 085h,088h,030h	; 8816
	defb 02dh,037h,090h	; 8819
	defb 0a3h,0feh,0b6h	; 881c
	defb 0bbh,0c8h,060h	; 881f
	defb 098h,00bh,085h	; 8822
	defb 088h,030h,02dh	; 8825
	defb 037h,06ah,0bah	; 8828
	defb 0a4h,0b3h,0bbh	; 882b
	defb 0c8h,060h,098h	; 882e
	defb 00dh,085h,088h	; 8831
	defb 030h,02dh,030h	; 8834
	defb 07eh,0b2h,06ah	; 8837
	defb 0bah,0bbh,0c8h	; 883a
	defb 060h,098h,00dh	; 883d
	defb 085h,088h,030h	; 8840
	defb 02dh,038h,0a4h	; 8843
	defb 0b3h,06ah,0bah	; 8846
	defb 0bbh,0c8h,060h	; 8849
	defb 098h,00dh,085h	; 884c
	defb 088h,030h,02dh	; 884f
	defb 038h,0b6h,0bch	; 8852
	defb 05ah,0b2h,0bbh	; 8855
	defb 0c8h,060h,098h	; 8858
	defb 00dh,085h,088h	; 885b
	defb 030h,02dh,030h	; 885e
	defb 05ah,0b2h,0b6h	; 8861
	defb 0bch,0bbh,0c8h	; 8864
	defb 060h,098h,00dh	; 8867
	defb 085h,088h,030h	; 886a
	defb 02dh,038h,034h	; 886d
	defb 0b1h,0b6h,0bch	; 8870
	defb 0bbh,0c8h,060h	; 8873
	defb 098h,00dh,085h	; 8876
	defb 088h,030h,02dh	; 8879
	defb 038h	; 887c

; ----------------------------------------------------------------------
; DATOS fin_puertas: la ficha a cero que la cierra
;   0x887d..0x8885  (8 bytes)
DATA_fin_puertas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 887d  ........

; ----------------------------------------------------------------------
; DATOS panel_vacio: dieciocho letras en blanco para la columna del panel
;   0x8885..0x8897  (18 bytes)
DATA_panel_vacio:
	defb 05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,047h,04fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh	; 8885  ________GO________

; ----------------------------------------------------------------------
; DATOS panel_fight: las mismas con "FIGHT!"
;   0x8897..0x88a9  (18 bytes)
DATA_panel_fight:
	defb 05fh,05fh,05fh,05fh,05fh,05fh,05fh,046h,049h,047h,048h,054h,05ch,05fh,05fh,05fh,05fh,05fh	; 8897  _______FIGHT\_____

; ======================================================================
; CODIGO 0x88a9..0x8953  (170 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  PRESENTACION, FINAL Y CARTELES  =====
; ----------------------------------------------------------------------
presentacion:		; El titulo y el que se lleva a Jimmy, hasta que se pulsa el disparo
	call sin_gancho		;88a9   ; quita los ganchos
	ld a,000h		;88ac
	ld (0c033h),a		;88ae   ; apunta fin de la escena, o ha tocado a Jimmy
	call musica_1		;88b1   ; la melodia de la presentacion
	call 00041h		;88b4   ; BIOS DISSCR - Inhibits the screen display | apaga la pantalla
	call sube_titulo		;88b7   ; los dibujos y los colores del titulo
	call sprites_del_titulo		;88ba   ; tres sprites de la presentacion
L_88BD:
	call pone_sprites_titulo		;88bd   ; coloca los tres sprites
	call nombres_del_titulo		;88c0   ; la pantalla del titulo
	call 00044h		;88c3   ; BIOS ENASCR - Displays the screen | enciende la pantalla
	call escena_monstruo		;88c6   ; el que cruza la pantalla andando y se lleva a Jimmy
	ld a,(0c033h)		;88c9   ; fin de la escena, o ha tocado a Jimmy
	or a			;88cc
	jr z,L_88BD		;88cd   ; si es 0
	ld a,000h		;88cf
	ld (0c033h),a		;88d1   ; apunta fin de la escena, o ha tocado a Jimmy
	call musica_0		;88d4   ; silencio
	ret			;88d7
final:		; Los rotulos del final sobre el titulo
	call sin_gancho		;88d8   ; quita los ganchos
	ld a,000h		;88db
	ld (0c033h),a		;88dd   ; apunta fin de la escena, o ha tocado a Jimmy
	ld (0e3e4h),a		;88e0   ; apunta pausa del rotulo
	ld (0e3e3h),a		;88e3   ; apunta letras que faltan del rotulo
	ld hl,02895h		;88e6   ; el primer rotulo
	ld (0e3e1h),hl		;88e9   ; apunta por donde van los rotulos
	call musica_4		;88ec   ; la del final
	call 00041h		;88ef   ; BIOS DISSCR - Inhibits the screen display | apaga la pantalla
	call esconde_sprites		;88f2   ; 0xD0 en toda la tabla
	call sube_titulo		;88f5   ; los dibujos y los colores del titulo
	call suelo_del_final		;88f8   ; limpia la pantalla del final
	call 00044h		;88fb   ; BIOS ENASCR - Displays the screen | enciende la pantalla
L_88FE:
	call gancho_final		;88fe   ; la interrupcion hace el resto
	ei			;8901
	ld a,(0c033h)		;8902   ; fin de la escena, o ha tocado a Jimmy
	or a			;8905
	jr z,L_88FE		;8906   ; si es 0
	call sin_gancho		;8908   ; quita los ganchos
	ei			;890b
	ld b,00ah		;890c
L_890E:
	ld hl,00000h		;890e   ; 549.3 ms
	call pausa		;8911   ; cuenta HL hacia atras
	djnz L_890E		;8914   ; 10 veces
	call musica_0		;8916   ; silencio
	ret			;8919
game_over:		; GAME OVER, y espera
	call sin_gancho		;891a   ; quita los ganchos
	call 00041h		;891d   ; BIOS DISSCR - Inhibits the screen display | apaga la pantalla
	call esconde_sprites		;8920   ; 0xD0 en toda la tabla
	ld a,05fh		;8923
	ld hl,01800h		;8925   ; VRAM: fila 0, columna 0
	ld bc,00300h		;8928   ; 768 bytes
	call 00056h		;892b   ; BIOS FILVRM - Fills VRAM with value | rellena la VRAM
	ld de,08953h		;892e
	ld hl,0196bh		;8931   ; VRAM: fila 11, columna 11
	ld b,009h		;8934
L_8936:
	ld a,(de)			;8936
	call 0004dh		;8937   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	inc de			;893a
	inc hl			;893b
	djnz L_8936		;893c   ; 9 veces
	call 00044h		;893e   ; BIOS ENASCR - Displays the screen | enciende la pantalla
	ld b,064h		;8941
L_8943:
	call espera_disparo		;8943   ; un rato mirando el disparo
	ld a,(0c033h)		;8946   ; fin de la escena, o ha tocado a Jimmy
	or a			;8949
	jp nz,L_894F		;894a   ; si no es 0
	djnz L_8943		;894d   ; 100 veces
L_894F:
	call musica_0		;894f   ; silencio
	ret			;8952

; ----------------------------------------------------------------------
; DATOS txt_game_over: "GAME_OVER": el guion bajo es el blanco de este juego
;   de letras
;   0x8953..0x895c  (9 bytes)
DATA_txt_game_over:
	defb 047h,041h,04dh,045h,05fh,04fh,056h,045h,052h	; 8953  GAME_OVER

; ======================================================================
; CODIGO 0x895c..0x8e79  (1309 bytes)
; ======================================================================


interrupcion_final:		; Gancho H.KEYI del final: rotulos y musica
	di			;895c
	call sin_gancho		;895d   ; quita los ganchos
	call saludo_final		;8960   ; el saludo
	call rotulo_siguiente		;8963   ; una letra mas
	ld hl,0e3cch		;8966   ; (contador del saludo del final)
	inc (hl)			;8969
	pop af			;896a
	pop ix		;896b   ; y suelta la interrupcion entera
	pop iy		;896d
	pop af			;896f
	pop bc			;8970
	pop de			;8971
	pop hl			;8972
	ex af,af'			;8973
	exx			;8974
	pop af			;8975
	pop bc			;8976
	pop de			;8977
	pop hl			;8978
	call gancho_final		;8979   ; engancha la interrupcion del final
	ret			;897c
espera_disparo:		; Un rato mirando el disparo
	push bc			;897d
	push hl			;897e
	ld hl,00800h		;897f
L_8982:
	call lee_disparo		;8982   ; espacio o boton 1
	cp 0ffh		;8985
	jr z,L_8990		;8987
	dec hl			;8989
	ld a,h			;898a
	or l			;898b
	jr nz,L_8982		;898c
	jr L_8995		;898e
L_8990:
	ld a,001h		;8990
	ld (0c033h),a		;8992   ; apunta fin de la escena, o ha tocado a Jimmy
L_8995:
	pop hl			;8995
	pop bc			;8996
	ret			;8997
musica_1:		; La melodia de la presentacion
	ld a,001h		;8998   ; melodia 1: la presentacion
	call musica		;899a   ; pide una melodia
	ret			;899d
musica_4:		; La del final
	ld a,004h		;899e   ; melodia 4: el final
	call musica		;89a0   ; pide una melodia
	ret			;89a3
musica_0:		; Silencio
	ld a,000h		;89a4   ; calla
	call musica		;89a6   ; pide una melodia
	ret			;89a9
sube_titulo:		; Los dibujos y los colores del titulo, a los tres tercios
	ld hl,00000h		;89aa
	ld b,003h		;89ad   ; tres tercios
L_89AF:
	push bc			;89af
	ld de,03800h		;89b0
	ld bc,00800h		;89b3
L_89B6:
	ex de,hl			;89b6
	call lee_pagina_0		;89b7   ; el byte de
	ex de,hl			;89ba
	call 0004dh		;89bb   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	dec bc			;89be
	inc de			;89bf
	inc hl			;89c0
	ld a,b			;89c1
	or c			;89c2
	jr nz,L_89B6		;89c3
	pop bc			;89c5
	djnz L_89AF		;89c6   ; 3 veces
	ld hl,02000h		;89c8
	ld b,003h		;89cb
L_89CD:
	push bc			;89cd
	ld de,03000h		;89ce
	ld bc,00800h		;89d1
L_89D4:
	ex de,hl			;89d4
	call lee_pagina_0		;89d5   ; el byte de
	ex de,hl			;89d8
	call 0004dh		;89d9   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	dec bc			;89dc
	inc de			;89dd
	inc hl			;89de
	ld a,b			;89df
	or c			;89e0
	jr nz,L_89D4		;89e1
	pop bc			;89e3
	djnz L_89CD		;89e4   ; 3 veces
	ret			;89e6
nombres_del_titulo:		; La pantalla del titulo
	ld hl,01800h		;89e7
	ld de,02d00h		;89ea
	ld bc,00300h		;89ed
L_89F0:
	ex de,hl			;89f0
	call lee_pagina_0		;89f1   ; el byte de
	ex de,hl			;89f4
	call 0004dh		;89f5   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	dec bc			;89f8
	inc de			;89f9
	inc hl			;89fa
	ld a,b			;89fb
	or c			;89fc
	jr nz,L_89F0		;89fd
	ret			;89ff
sprites_del_titulo:		; Tres sprites de la presentacion
	ld hl,0f8c0h		;8a00
	ld de,03800h		;8a03   ; VRAM: el dibujo de sprite 0x00
	ld bc,00060h		;8a06   ; 96 bytes
	call sube_del_cartucho		;8a09   ; BC bytes de HL
	call sin_gancho		;8a0c   ; quita los ganchos
	ret			;8a0f
rotulo_siguiente:		; Una letra mas de los rotulos cada cuadro
	ld a,(0c033h)		;8a10   ; fin de la escena, o ha tocado a Jimmy
	or a			;8a13
	ret nz			;8a14   ; si no es 0
	ld a,(0e3e4h)		;8a15   ; en pausa?
	or a			;8a18
	jr z,L_8A24		;8a19   ; si es 0
	dec a			;8a1b
	ld (0e3e4h),a		;8a1c   ; apunta pausa del rotulo
	ret nz			;8a1f
	call borra_rotulos		;8a20   ; al acabar la pausa, borra
	ret			;8a23
L_8A24:
	ld hl,(0e3e1h)		;8a24   ; por donde van los rotulos
	push hl			;8a27
	pop ix		;8a28
	ld a,(0e3e3h)		;8a2a   ; letras que faltan del rotulo
	or a			;8a2d
	jp m,L_8A33		;8a2e
	jr L_8A36		;8a31
L_8A33:
	call rotulo_nuevo		;8a33   ; pasa a la linea siguiente
L_8A36:
	call donde_rotulo		;8a36   ; donde va la letra
	jp L_8A3C		;8a39
L_8A3C:
	ld a,(0e3e3h)		;8a3c   ; letras que faltan del rotulo
	dec a			;8a3f
	ld (0e3e3h),a		;8a40   ; apunta letras que faltan del rotulo
	push af			;8a43
	push hl			;8a44
	push ix		;8a45
	pop hl			;8a47
	inc hl			;8a48
	call lee_pagina_0		;8a49   ; el byte de
	ld b,a			;8a4c
	pop hl			;8a4d
	pop af			;8a4e
	push ix		;8a4f
	pop de			;8a51
	inc de			;8a52
	inc de			;8a53
L_8A54:
	ex de,hl			;8a54
	call lee_pagina_0		;8a55   ; el byte de
	ex de,hl			;8a58
	call 0004dh		;8a59   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	ld a,l			;8a5c
	and 01fh		;8a5d
	cp 01fh		;8a5f
	ret z			;8a61
	inc de			;8a62
	inc hl			;8a63
	djnz L_8A54		;8a64
	ret			;8a66
suelo_del_final:		; Limpia la pantalla del final
	ld a,001h		;8a67
	ld hl,01800h		;8a69   ; VRAM: fila 0, columna 0
	ld bc,00140h		;8a6c   ; 320 bytes
	call 00056h		;8a6f   ; BIOS FILVRM - Fills VRAM with value | rellena la VRAM
borra_rotulos:		; Borra la mitad de abajo
	ld a,000h		;8a72
	ld hl,01940h		;8a74   ; VRAM: fila 10, columna 0
	ld bc,001c0h		;8a77   ; 448 bytes
	call 00056h		;8a7a   ; BIOS FILVRM - Fills VRAM with value | rellena la VRAM
	ret			;8a7d
esconde_sprites:		; 0xD0 en toda la tabla
	ld hl,01b00h		;8a7e   ; VRAM: el sprite 0
	ld bc,00500h		;8a81   ; 1280 bytes
L_8A84:
	ld a,0d0h		;8a84
	call 0004dh		;8a86   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	inc hl			;8a89
	dec bc			;8a8a
	ld a,b			;8a8b
	or c			;8a8c
	jr nz,L_8A84		;8a8d
	ret			;8a8f
rotulo_nuevo:		; Pasa a la linea siguiente, a la pausa o al fin
	push ix		;8a90
	pop hl			;8a92
	push af			;8a93
	push hl			;8a94
	push ix		;8a95
	pop hl			;8a97
	inc hl			;8a98
	call lee_pagina_0		;8a99   ; el byte de
	ld e,a			;8a9c
	pop hl			;8a9d
	pop af			;8a9e
	inc e			;8a9f
	inc e			;8aa0
	ld d,000h		;8aa1
	add hl,de			;8aa3
	ld (0e3e1h),hl		;8aa4   ; apunta por donde van los rotulos
	push hl			;8aa7
	pop ix		;8aa8
	call lee_pagina_0		;8aaa   ; el byte de
	cp 0feh		;8aad   ; una pausa?
	jr nz,L_8AB7		;8aaf
	ld a,0f0h		;8ab1   ; 240 cuadros
	ld (0e3e4h),a		;8ab3   ; apunta pausa del rotulo
	ret			;8ab6
L_8AB7:
	cp 0ffh		;8ab7   ; el final?
	jr nz,L_8AC1		;8ab9
	ld a,001h		;8abb
	ld (0c033h),a		;8abd   ; apunta fin de la escena, o ha tocado a Jimmy
	ret			;8ac0
L_8AC1:
	push hl			;8ac1
	push ix		;8ac2
	pop hl			;8ac4
	call lee_pagina_0		;8ac5   ; el byte de
	pop hl			;8ac8
	ld (0e3e3h),a		;8ac9   ; apunta letras que faltan del rotulo
	ret			;8acc
donde_rotulo:		; Donde va la letra: centrado
	ld hl,01800h		;8acd
	ld de,00020h		;8ad0
	push hl			;8ad3
	push ix		;8ad4
	pop hl			;8ad6
	call lee_pagina_0		;8ad7   ; el byte de
	ld b,a			;8ada
	pop hl			;8adb
L_8ADC:
	add hl,de			;8adc   ; 32 letras por linea
	djnz L_8ADC		;8add
	ld a,020h		;8adf
	push hl			;8ae1
	push bc			;8ae2
	push af			;8ae3
	push ix		;8ae4
	pop hl			;8ae6
	inc hl			;8ae7
	call lee_pagina_0		;8ae8   ; el byte de
	ld b,a			;8aeb
	pop af			;8aec
	sub b			;8aed
	pop bc			;8aee
	pop hl			;8aef
	srl a		;8af0
	ld e,a			;8af2
	ld d,000h		;8af3
	add hl,de			;8af5
	ld a,(0e3e3h)		;8af6   ; letras que faltan del rotulo
	ld e,a			;8af9
	ld d,000h		;8afa
	add hl,de			;8afc
	ret			;8afd
escena_monstruo:		; El que cruza la pantalla andando y se lleva a Jimmy
	ld hl,00405h		;8afe   ; cuatro filas y cinco columnas
	ld (0e3cah),hl		;8b01   ; apunta filas del recorte
	ld hl,01a5ch		;8b04   ; empieza en la fila 18, columna 28
	ld (0e3e5h),hl		;8b07   ; apunta por donde va el monstruo
	ld a,000h		;8b0a
	ld (0e3e7h),a		;8b0c   ; apunta su paso
	ld de,0e3cdh		;8b0f   ; (lo que hay debajo del monstruo)
	call guarda_recorte		;8b12   ; guarda lo que hay debajo
	ld b,01ch		;8b15   ; 28 pasos
L_8B17:
	push bc			;8b17
	call espera_disparo		;8b18   ; con el disparo se corta
	pop bc			;8b1b
	ld a,(0c033h)		;8b1c   ; fin de la escena, o ha tocado a Jimmy
	or a			;8b1f
	ret nz			;8b20   ; si no es 0
	push bc			;8b21
	ld hl,(0e3e5h)		;8b22   ; por donde va el monstruo
	ld de,0e3cdh		;8b25   ; (lo que hay debajo del monstruo)
	call pinta_recorte		;8b28   ; deja lo que habia
	ld hl,0e3e5h		;8b2b   ; (por donde va el monstruo)
	dec (hl)			;8b2e   ; una columna a la izquierda
	ld a,(0e3e5h)		;8b2f   ; por donde va el monstruo
	cp 050h		;8b32   ; ya ha llegado a donde Jimmy?
	jr nz,L_8B39		;8b34   ; por donde va el monstruo distinto de 80
	call quita_jimmy		;8b36   ; borra a Jimmy del suelo cuando lo cogen
L_8B39:
	ld hl,(0e3e5h)		;8b39   ; por donde va el monstruo
	ld de,0e3cdh		;8b3c   ; (lo que hay debajo del monstruo)
	call guarda_recorte		;8b3f   ; guarda lo que hay debajo
	ld hl,(0e3e5h)		;8b42   ; por donde va el monstruo
	call paso_monstruo		;8b45   ; uno de sus tres dibujos
	call sprites_con_monstruo		;8b48   ; los lleva con el monstruo
	ld a,(0e3e7h)		;8b4b   ; su paso
	inc a			;8b4e
	and 003h		;8b4f
	ld (0e3e7h),a		;8b51   ; apunta su paso
	pop bc			;8b54
	djnz L_8B17		;8b55   ; 28 veces
	ret			;8b57
saludo_final:		; El padre saluda con el brazo mientras pasan los rotulos
	ld de,02cdch		;8b58
	ld a,(0e3cch)		;8b5b   ; contador del saludo del final
	and 020h		;8b5e   ; una vez cada 32 cuadros
	jr z,L_8B65		;8b60
	ld de,02ceeh		;8b62
L_8B65:
	ld hl,00603h		;8b65
	ld (0e3cah),hl		;8b68   ; apunta filas del recorte
	ld hl,0188dh		;8b6b
	call pinta_recorte		;8b6e   ; un recorte de letras en la pantalla
	ret			;8b71
paso_monstruo:		; Uno de sus tres dibujos
	ld a,(0e3e7h)		;8b72   ; su paso
	or a			;8b75
	jr z,L_8B8A		;8b76   ; si es 0
	cp 001h		;8b78
	jr z,L_8B85		;8b7a
	cp 002h		;8b7c
	jr z,L_8B8A		;8b7e
	ld de,02cc8h		;8b80
	jr pinta_recorte		;8b83
L_8B85:
	ld de,02cb4h		;8b85
	jr pinta_recorte		;8b88
L_8B8A:
	ld de,02ca0h		;8b8a
pinta_recorte:		; Un recorte de letras en la pantalla
	ld a,(0e3cah)		;8b8d   ; filas del recorte
	ld b,a			;8b90
L_8B91:
	push bc			;8b91
	ld a,(0e3cbh)		;8b92   ; columnas del recorte
	ld b,a			;8b95
L_8B96:
	ld a,d			;8b96
	or a			;8b97
	jp p,L_8B9E		;8b98
	ld a,(de)			;8b9b
	jr L_8BA3		;8b9c
L_8B9E:
	ex de,hl			;8b9e
	call lee_pagina_0		;8b9f   ; el byte de
	ex de,hl			;8ba2
L_8BA3:
	call 0004dh		;8ba3   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	inc de			;8ba6
	inc hl			;8ba7
	djnz L_8B96		;8ba8
	ld a,(0e3cbh)		;8baa   ; columnas del recorte
	neg		;8bad
	add a,l			;8baf
	add a,020h		;8bb0
	ld l,a			;8bb2
	pop bc			;8bb3
	djnz L_8B91		;8bb4
	ret			;8bb6
guarda_recorte:		; Guarda lo que hay debajo
	ld a,(0e3cah)		;8bb7   ; filas del recorte
	ld b,a			;8bba
L_8BBB:
	push bc			;8bbb
	ld a,(0e3cbh)		;8bbc   ; columnas del recorte
	ld b,a			;8bbf
L_8BC0:
	call 0004ah		;8bc0   ; BIOS RDVRM - Reads the content of VRAM | lee la VRAM
	ld (de),a			;8bc3
	inc de			;8bc4
	inc hl			;8bc5
	djnz L_8BC0		;8bc6
	ld a,(0e3cbh)		;8bc8   ; columnas del recorte
	neg		;8bcb
	add a,l			;8bcd
	add a,020h		;8bce
	ld l,a			;8bd0
	pop bc			;8bd1
	djnz L_8BBB		;8bd2
	ret			;8bd4
quita_jimmy:		; Borra a Jimmy del suelo cuando lo cogen
	ld a,001h		;8bd5
	ld hl,01ab0h		;8bd7   ; VRAM: fila 21, columna 16
	ld b,003h		;8bda
L_8BDC:
	call 0004dh		;8bdc   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	inc hl			;8bdf
	djnz L_8BDC		;8be0   ; 3 veces
	ld hl,01ad0h		;8be2   ; VRAM: fila 22, columna 16
	ld b,003h		;8be5
L_8BE7:
	call 0004dh		;8be7   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	inc hl			;8bea
	djnz L_8BE7		;8beb   ; 3 veces
	ret			;8bed
pone_sprites_titulo:		; Dibujo y color de los tres sprites
	ld a,0d0h		;8bee
	ld hl,01b00h		;8bf0   ; VRAM: el sprite 0
	ld b,003h		;8bf3
L_8BF5:
	call 0004dh		;8bf5   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	inc hl			;8bf8
	inc hl			;8bf9
	inc hl			;8bfa
	inc hl			;8bfb
	djnz L_8BF5		;8bfc   ; 3 veces
	ld a,000h		;8bfe
	ld hl,01b02h		;8c00   ; VRAM: el sprite 0
	ld b,003h		;8c03
L_8C05:
	call 0004dh		;8c05   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	add a,004h		;8c08
	inc hl			;8c0a
	inc hl			;8c0b
	inc hl			;8c0c
	inc hl			;8c0d
	djnz L_8C05		;8c0e   ; 3 veces
	ld a,001h		;8c10
	ld hl,01b03h		;8c12   ; VRAM: el sprite 0
	call 0004dh		;8c15   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	ld a,00bh		;8c18
	ld hl,01b07h		;8c1a   ; VRAM: el sprite 1
	call 0004dh		;8c1d   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	ld a,004h		;8c20
	ld hl,01b0bh		;8c22   ; VRAM: el sprite 2
	call 0004dh		;8c25   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	ret			;8c28
sprites_con_monstruo:		; Los lleva con el monstruo
	ld a,(0e3e5h)		;8c29   ; por donde va el monstruo
	cp 050h		;8c2c
	ret nc			;8c2e   ; por donde va el monstruo, 80 o mas
	ld a,(0e3e7h)		;8c2f   ; su paso
	cp 001h		;8c32
	jr z,L_8C3E		;8c34   ; su paso = 1
	cp 003h		;8c36
	jr z,L_8C3E		;8c38
	ld a,09dh		;8c3a
	jr L_8C40		;8c3c
L_8C3E:
	ld a,09fh		;8c3e
L_8C40:
	ld hl,01b00h		;8c40   ; VRAM: el sprite 0
	ld b,003h		;8c43
L_8C45:
	call 0004dh		;8c45   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	inc hl			;8c48
	inc hl			;8c49
	inc hl			;8c4a
	inc hl			;8c4b
	djnz L_8C45		;8c4c   ; 3 veces
	ld a,(0e3e5h)		;8c4e   ; por donde va el monstruo
	and 01fh		;8c51
	add a,a			;8c53
	add a,a			;8c54
	add a,a			;8c55
	ld hl,01b01h		;8c56   ; VRAM: el sprite 0
	ld b,003h		;8c59
L_8C5B:
	call 0004dh		;8c5b   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	inc hl			;8c5e
	inc hl			;8c5f
	inc hl			;8c60
	inc hl			;8c61
	djnz L_8C5B		;8c62   ; 3 veces
	ret			;8c64
gancho_final:		; Engancha la interrupcion del final
	di			;8c65
	push af			;8c66
	push hl			;8c67
	ld a,0c3h		;8c68
	ld (0fd9ah),a		;8c6a   ; apunta gancho H.KEYI
	ld hl,interrupcion_final		;8c6d
	ld (0fd9bh),hl		;8c70   ; apunta a donde salta el gancho
	pop hl			;8c73
	pop af			;8c74
	ret			;8c75
sin_gancho:		; Quita los ganchos
	di			;8c76
	push af			;8c77
	ld a,0c9h		;8c78
	ld (0fd9ah),a		;8c7a   ; apunta gancho H.KEYI
	pop af			;8c7d
	ret			;8c7e
cartel:		; El cartel de la habitacion, si lo tiene
	xor a			;8c7f
	call musica		;8c80   ; pide una melodia
	call quita_gancho		;8c83   ; quita la interrupcion del juego
	ld hl,00f00h		;8c86   ; la tabla de carteles
	ld b,010h		;8c89   ; dieciseis
L_8C8B:
	call lee_pagina_0		;8c8b   ; el byte de
	push af			;8c8e
	inc hl			;8c8f
	call lee_pagina_0		;8c90   ; el byte de
	inc hl			;8c93
	ld d,a			;8c94
	pop af			;8c95
	ld e,a			;8c96
	ld a,(0daf7h)		;8c97   ; la habitacion
	cp e			;8c9a
	jr z,L_8CA2		;8c9b
L_8C9D:
	djnz L_8C8B		;8c9d   ; 16 veces
	jp L_8D42		;8c9f
L_8CA2:
	ld a,(0daf8h)		;8ca2   ; la habitacion, byte alto
	cp d			;8ca5
	jr nz,L_8C9D		;8ca6
	ld de,0001eh		;8ca8   ; treinta y dos detras de la habitacion, su cartel
	add hl,de			;8cab
	push hl			;8cac
	call marco_cartel		;8cad   ; el marco y el fondo negro
	call letras_cartel		;8cb0   ; las 144 letras del cartel
	pop hl			;8cb3
	call lee_pagina_0		;8cb4   ; el byte de
	ld c,a			;8cb7
	inc hl			;8cb8
	call lee_pagina_0		;8cb9   ; el byte de
	ld b,a			;8cbc
	push bc			;8cbd
	pop de			;8cbe
	ex de,hl			;8cbf
	call lee_pagina_0		;8cc0   ; el byte de
	or a			;8cc3
	push af			;8cc4
	call z,pinta_bolas		;8cc5   ; las bolas de cristal recogidas
	pop af			;8cc8
	cp 002h		;8cc9
	call z,pinta_martillo		;8ccb   ; el martillo
	inc hl			;8cce
	call lee_pagina_0		;8ccf   ; el byte de
	ld e,a			;8cd2
	inc hl			;8cd3
	call lee_pagina_0		;8cd4   ; el byte de
	ld d,a			;8cd7
	inc hl			;8cd8
	call lee_pagina_0		;8cd9   ; el byte de
	ld b,a			;8cdc
	inc hl			;8cdd
	call lee_pagina_0		;8cde   ; el byte de
	ld c,a			;8ce1
	inc hl			;8ce2
L_8CE3:
	push bc			;8ce3
	push de			;8ce4
L_8CE5:
	push de			;8ce5
	call lee_pagina_0		;8ce6   ; el byte de
	pop de			;8ce9
	ex de,hl			;8cea
	push hl			;8ceb
	cp 09dh		;8cec   ; el dakuten y el circulo van en la fila de arriba
	jr c,L_8D00		;8cee
	cp 09fh		;8cf0
	jr nc,L_8D00		;8cf2
	pop hl			;8cf4
	dec hl			;8cf5
	push hl			;8cf6
	push de			;8cf7
	ld de,00020h		;8cf8   ; VRAM: el dibujo de la letra 0x04, tercio 1
	or a			;8cfb
	sbc hl,de		;8cfc
	pop de			;8cfe
	inc c			;8cff
L_8D00:
	call 0004dh		;8d00   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	push bc			;8d03
	call lee_disparo		;8d04   ; con el disparo se salta
	pop bc			;8d07
	or a			;8d08
	jr nz,L_8D49		;8d09
	ld a,004h		;8d0b   ; ruido de maquina de escribir
	push de			;8d0d
	push bc			;8d0e
	call ruido		;8d0f   ; el efecto A
	pop bc			;8d12
	pop de			;8d13
	ld hl,01f40h		;8d14   ; 67.0 ms
	call pausa		;8d17   ; cuenta HL hacia atras
	pop hl			;8d1a
	ex de,hl			;8d1b
	inc hl			;8d1c
	inc de			;8d1d
	dec c			;8d1e
	jr nz,L_8CE5		;8d1f
	pop de			;8d21
	ex de,hl			;8d22
	ld bc,00040h		;8d23
	add hl,bc			;8d26
	ex de,hl			;8d27
	pop bc			;8d28
	djnz L_8CE3		;8d29
L_8D2B:
	call lee_disparo		;8d2b   ; espera el disparo
	or a			;8d2e
	jr z,L_8D2B		;8d2f   ; suelto
L_8D31:
	call marco_cartel		;8d31   ; el marco y el fondo negro
	call letras_de_vuelta		;8d34   ; vuelve a poner las de la habitacion
	ld a,(0c0b1h)		;8d37   ; 1 de noche, 3 acaba de encender la lampara
	cp 001h		;8d3a   ; sigue siendo de noche?
	call z,a_oscuras		;8d3c   ; 1 de noche, 3 acaba de encender la lampara = 1
	call sube_pantalla		;8d3f   ; la copia de la pantalla
L_8D42:
	call panel_arma		;8d42   ; el dibujo del arma elegida
	call pon_gancho		;8d45   ; engancha la interrupcion del juego
	ret			;8d48
L_8D49:
	pop af			;8d49
	pop af			;8d4a
	pop af			;8d4b
	jr L_8D31		;8d4c   ; otra vuelta
pinta_bolas:		; Las bolas de cristal recogidas, en el cartel
	push hl			;8d4e
	ld hl,01876h		;8d4f   ; encima del texto
	ld a,(0c0c7h)		;8d52   ; bolas de cristal
	ld c,a			;8d55
	ld b,006h		;8d56   ; seis sitios
L_8D58:
	push bc			;8d58
	push hl			;8d59
	ld de,00040h		;8d5a   ; VRAM: el dibujo de la letra 0x08, tercio 1
	add hl,de			;8d5d
	ld a,c			;8d5e
	cp b			;8d5f   ; todavia no la tiene
	jr c,L_8D7F		;8d60
	sbc hl,de		;8d62
	ld a,0d0h		;8d64
	call 0004dh		;8d66   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	inc hl			;8d69
	ld a,0d2h		;8d6a
	call 0004dh		;8d6c   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	ld de,0001fh		;8d6f   ; VRAM: el dibujo de la letra 0x03, tercio 1
	add hl,de			;8d72
	ld a,0d1h		;8d73   ; Y = 0xD1: fuera de la pantalla
	call 0004dh		;8d75   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	inc hl			;8d78
	ld a,0d3h		;8d79
	call 0004dh		;8d7b   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	add hl,de			;8d7e
L_8D7F:
	ld a,0d4h		;8d7f   ; su peana
	call 0004dh		;8d81   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	inc hl			;8d84
	ld a,0d5h		;8d85
	call 0004dh		;8d87   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	pop hl			;8d8a
	ld de,00004h		;8d8b
	or a			;8d8e
	sbc hl,de		;8d8f
	pop bc			;8d91
	djnz L_8D58		;8d92   ; 6 veces
	pop hl			;8d94
	ret			;8d95
sube_letras_cartel:		; BC bytes de la pagina 0 a dos tercios de la VRAM
	push hl			;8d96
	push de			;8d97
	push de			;8d98
	call lee_pagina_0		;8d99   ; el byte de
	pop de			;8d9c
	add hl,de			;8d9d
	push af			;8d9e
	call 0004dh		;8d9f   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	pop af			;8da2
	ld de,00800h		;8da3   ; VRAM: el dibujo de la letra 0x00, tercio 2
	add hl,de			;8da6
	call 0004dh		;8da7   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	pop de			;8daa
	pop hl			;8dab
	dec bc			;8dac
	inc hl			;8dad
	ld a,b			;8dae
	or c			;8daf
	jr nz,sube_letras_cartel		;8db0
	ret			;8db2
marco_cartel:		; El marco y el fondo negro
	ld hl,01801h		;8db3   ; VRAM: fila 0, columna 1
	ld b,010h		;8db6
L_8DB8:
	push bc			;8db8
	push hl			;8db9
	ld b,016h		;8dba
	ld a,03bh		;8dbc
	call 0004dh		;8dbe   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	inc hl			;8dc1
L_8DC2:
	pop de			;8dc2
	pop af			;8dc3
	push af			;8dc4
	push de			;8dc5
	ld c,03bh		;8dc6
	cp 001h		;8dc8
	jr z,L_8DD2		;8dca
	cp 010h		;8dcc
	jr z,L_8DD2		;8dce
	ld c,05fh		;8dd0
L_8DD2:
	ld a,c			;8dd2
	call 0004dh		;8dd3   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	inc hl			;8dd6
	djnz L_8DC2		;8dd7   ; 22 veces
	ld a,03bh		;8dd9
	call 0004dh		;8ddb   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	pop hl			;8dde
	ld de,00020h		;8ddf
	add hl,de			;8de2
	pop bc			;8de3
	djnz L_8DB8		;8de4   ; 16 veces
	ret			;8de6
letras_cartel:		; Las 144 letras del cartel
	ld hl,00600h		;8de7
	ld bc,00480h		;8dea   ; 1152 bytes
	ld de,01d80h		;8ded
	call sube_letras_cartel		;8df0   ; BC bytes de la pagina 0 a dos tercios de la VRAM
	ld hl,00a80h		;8df3
	ld bc,00480h		;8df6   ; 1152 bytes
	ld de,0f900h		;8df9
	call sube_letras_cartel		;8dfc   ; BC bytes de la pagina 0 a dos tercios de la VRAM
	ret			;8dff
letras_de_vuelta:		; Vuelve a poner las de la habitacion
	ld hl,0c000h		;8e00   ; (el paso de andar (0 a 3))
	ld de,02000h		;8e03   ; VRAM: el color de la letra 0x00, tercio 1
	ld bc,00800h		;8e06   ; 2048 bytes
	call sube_del_cartucho		;8e09   ; BC bytes de HL
	ld hl,0c000h		;8e0c   ; (el paso de andar (0 a 3))
	ld de,02800h		;8e0f   ; VRAM: el color de la letra 0x00, tercio 2
	ld bc,00800h		;8e12   ; 2048 bytes
	call sube_del_cartucho		;8e15   ; BC bytes de HL
	ld hl,0c800h		;8e18
	ld de,00000h		;8e1b   ; VRAM: el dibujo de la letra 0x00, tercio 1
	ld bc,00800h		;8e1e   ; 2048 bytes
	call sube_del_cartucho		;8e21   ; BC bytes de HL
	ld hl,0c800h		;8e24
	ld de,00800h		;8e27   ; VRAM: el dibujo de la letra 0x00, tercio 2
	ld bc,00800h		;8e2a   ; 2048 bytes
	call sube_del_cartucho		;8e2d   ; BC bytes de HL
	call quita_gancho		;8e30   ; quita la interrupcion del juego
	ld hl,02000h		;8e33   ; VRAM: el color de la letra 0x00, tercio 1
	ld bc,01000h		;8e36   ; 4096 bytes
L_8E39:
	call 0004ah		;8e39   ; BIOS RDVRM - Reads the content of VRAM | lee la VRAM
	ld d,a			;8e3c
	and 00fh		;8e3d
	or a			;8e3f
	jr nz,L_8E4B		;8e40
	ld a,(0c006h)		;8e42   ; color del suelo; 0 = jardin
	ld e,a			;8e45
	ld a,d			;8e46
	and 0f0h		;8e47
	or e			;8e49
	ld d,a			;8e4a
L_8E4B:
	ld a,d			;8e4b
	call 0004dh		;8e4c   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	inc hl			;8e4f
	dec bc			;8e50
	ld a,b			;8e51
	or c			;8e52
	jr nz,L_8E39		;8e53
	ret			;8e55
pinta_martillo:		; El martillo, en el cartel de la fase 7
	push hl			;8e56
	ld hl,0186ch		;8e57   ; VRAM: fila 3, columna 12
	ld a,0d7h		;8e5a
	call 0004dh		;8e5c   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	ld hl,0188ch		;8e5f   ; VRAM: fila 4, columna 12
	ld a,0d8h		;8e62
	call 0004dh		;8e64   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	ld hl,0186dh		;8e67   ; VRAM: fila 3, columna 13
	ld a,0d9h		;8e6a
	call 0004dh		;8e6c   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	ld hl,0188dh		;8e6f   ; VRAM: fila 4, columna 13
	ld a,0dah		;8e72
	call 0004dh		;8e74   ; BIOS WRTVRM - Writes data in VRAM | escribe en la VRAM
	pop hl			;8e77
	ret			;8e78

; ----------------------------------------------------------------------
; DATOS restos_ensamblado: restos: "GOB" y trozos de tres versiones mas viejas
;   de esta misma parte (de 0x8E39 a 0x8E5D), con otras direcciones. No los
;   lee nada en las partidas medidas
;   0x8e79..0x9000  (391 bytes)
DATA_restos_ensamblado:
	defb 047h,04fh,042h,0cdh,04dh,000h,0d1h,0e1h,00bh,023h,078h,0b1h,020h,0e4h,0c9h,0cdh	; 8e79  GOB.M....#x. ...
	defb 0cbh,054h,07eh,0cdh,0eah,054h,0c9h,021h,001h,018h,006h,010h,0c5h,0e5h,006h,016h	; 8e89  .T~..T.!........
	defb 03eh,03bh,0cdh,04dh,000h,023h,0d1h,0f1h,0f5h,0d5h,00eh,03bh,0feh,001h,028h,006h	; 8e99  >;.M.#.....;..(.
	defb 0feh,010h,028h,002h,00eh,05fh,079h,0cdh,04dh,000h,023h,010h,0e9h,03eh,03bh,0cdh	; 8ea9  ..(.._y.M.#..>;.
	defb 04dh,000h,0e1h,011h,020h,000h,019h,0c1h,010h,0d2h,0c9h,021h,000h,006h,001h,080h	; 8eb9  M... ......!....
	defb 004h,011h,080h,01dh,0cdh,06bh,08eh,021h,080h,00ah,001h,080h,004h,011h,000h,0f9h	; 8ec9  .....k.!........
	defb 0cdh,06bh,08eh,0c9h,021h,000h,0c0h,011h,000h,020h,001h,000h,008h,0cdh,067h,04eh	; 8ed9  .k..!.... ....gN
	defb 021h,000h,0c0h,011h,000h,028h,001h,000h,008h,0cdh,067h,04eh,021h,000h,0c8h,011h	; 8ee9  !....(....gN!...
	defb 000h,000h,001h,000h,008h,0cdh,067h,04eh,021h,000h,0c8h,011h,000h,008h,001h,000h	; 8ef9  ......gN!.......
	defb 008h,0cdh,067h,04eh,0cdh,0c1h,054h,021h,000h,020h,001h,000h,010h,0cdh,04ah,000h	; 8f09  ..gN..T!. ....J.
	defb 057h,0e6h,00fh,0b7h,020h,009h,03ah,006h,0c0h,05fh,07ah,0e6h,0f0h,0b3h,057h,07ah	; 8f19  W... .:.._z...Wz
	defb 0cdh,04dh,000h,023h,00bh,078h,0b1h,020h,0e4h,0c9h,0e5h,021h,06ch,018h,03eh,0d7h	; 8f29  .M.#.x. ...!l.>.
	defb 0cdh,04dh,000h,021h,08ch,018h,03eh,0d8h,0cdh,04dh,000h,021h,06dh,018h,03eh,0d9h	; 8f39  .M.!..>..M.!m.>.
	defb 0cdh,04dh,000h,021h,08dh,018h,03eh,0dah,0cdh,04dh,000h,0e1h,0c9h,047h,04fh,042h	; 8f49  .M.!..>..M...GOB
	defb 08dh,018h,03eh,0dah,0cdh,04dh,000h,0e1h,0c9h,047h,04fh,042h,000h,0c8h,011h,000h	; 8f59  ..>..M...GOB....
	defb 000h,001h,000h,008h,0cdh,07ch,04eh,021h,000h,0c8h,011h,000h,008h,001h,000h,008h	; 8f69  .....|N!........
	defb 0cdh,07ch,04eh,0cdh,0e6h,054h,021h,000h,020h,001h,000h,010h,0cdh,04ah,000h,057h	; 8f79  .|N..T!. ....J.W
	defb 0e6h,00fh,0b7h,020h,009h,03ah,006h,0c0h,05fh,07ah,0e6h,0f0h,0b3h,057h,07ah,0cdh	; 8f89  ... .:.._z...Wz.
	defb 04dh,000h,023h,00bh,078h,0b1h,020h,0e4h,0c9h,0e5h,021h,06ch,018h,03eh,0d7h,0cdh	; 8f99  M.#.x. ...!l.>..
	defb 04dh,000h,021h,08ch,018h,03eh,0d8h,0cdh,04dh,000h,021h,06dh,018h,03eh,0d9h,0cdh	; 8fa9  M.!..>..M.!m.>..
	defb 04dh,000h,021h,08dh,018h,03eh,0dah,0cdh,04dh,000h,0e1h,0c9h,047h,04fh,042h,000h	; 8fb9  M.!..>..M...GOB.
	defb 000h,0ffh,0ffh,0ffh,0f7h,0b7h,081h,000h,000h,0ffh,0ffh,0ffh,0f9h,0ddh,000h,000h	; 8fc9  ................
	defb 000h,0ffh,0f2h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,07fh,0ffh,07fh,0feh,006h,000h	; 8fd9  ................
	defb 000h,0ffh,0ffh,0ffh,0d7h,0ffh,082h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h	; 8fe9  ................
	defb 000h,0ffh,07fh,0ffh,07eh,0ffh,080h	; 8ff9

; ----------------------------------------------------------------------
; DATOS bloques: los bloques del mapa: 4 x 4 letras cada uno. Hay 186
;   dibujados (hasta 0x9B9F); el resto es 0xC9
;   0x9000..0xa000  (4096 bytes)
DATA_bloques:
	defb 019h,019h,019h,019h	; 9000
	defb 019h,019h,019h,019h	; 9004
	defb 019h,019h,019h,019h	; 9008
	defb 019h,019h,019h,019h	; 900c
	defb 080h,082h,084h,086h	; 9010
	defb 081h,083h,085h,081h	; 9014
	defb 087h,089h,08ah,087h	; 9018
	defb 088h,082h,084h,08bh	; 901c
	defb 08ch,08ch,08ch,08ch	; 9020
	defb 081h,081h,081h,081h	; 9024
	defb 087h,087h,087h,087h	; 9028
	defb 08dh,08dh,08dh,08dh	; 902c
	defb 08eh,082h,084h,08fh	; 9030
	defb 08eh,082h,084h,08fh	; 9034
	defb 08eh,082h,084h,08fh	; 9038
	defb 08eh,082h,084h,08fh	; 903c
	defb 0edh,0e7h,0e7h,0e7h	; 9040
	defb 091h,091h,091h,091h	; 9044
	defb 090h,090h,090h,090h	; 9048
	defb 0ech,0e7h,0e7h,0e7h	; 904c
	defb 0e7h,093h,092h,0e7h	; 9050
	defb 0e7h,093h,092h,0e7h	; 9054
	defb 0e7h,093h,092h,0e7h	; 9058
	defb 0efh,093h,092h,0eeh	; 905c
	defb 0edh,0e7h,0e7h,0e7h	; 9060
	defb 091h,091h,091h,091h	; 9064
	defb 090h,090h,090h,090h	; 9068
	defb 0e7h,0e7h,0e7h,0e7h	; 906c
	defb 0e7h,0e7h,0e7h,0e7h	; 9070
	defb 091h,091h,091h,091h	; 9074
	defb 090h,090h,090h,090h	; 9078
	defb 0ech,0e7h,0e7h,0e7h	; 907c
	defb 0e7h,093h,092h,0e7h	; 9080
	defb 0e7h,093h,092h,0e7h	; 9084
	defb 0e7h,093h,092h,0e7h	; 9088
	defb 0efh,093h,092h,0e7h	; 908c
	defb 0e7h,093h,092h,0e7h	; 9090
	defb 0e7h,093h,092h,0e7h	; 9094
	defb 0e7h,093h,092h,0e7h	; 9098
	defb 0e7h,093h,092h,0eeh	; 909c
	defb 080h,082h,084h,086h	; 90a0
	defb 081h,083h,085h,081h	; 90a4
	defb 087h,087h,087h,087h	; 90a8
	defb 08dh,08dh,08dh,08dh	; 90ac
	defb 08ch,08ch,08ch,08ch	; 90b0
	defb 081h,081h,081h,081h	; 90b4
	defb 087h,089h,08ah,087h	; 90b8
	defb 088h,082h,084h,08bh	; 90bc
	defb 0e9h,0e7h,0e7h,0e7h	; 90c0
	defb 091h,091h,091h,091h	; 90c4
	defb 090h,090h,090h,090h	; 90c8
	defb 0ech,0e7h,0e7h,0e7h	; 90cc
	defb 0e7h,093h,092h,0e7h	; 90d0
	defb 0e7h,093h,092h,0e7h	; 90d4
	defb 0e7h,093h,092h,0e7h	; 90d8
	defb 0ebh,093h,092h,0eeh	; 90dc
	defb 0f2h,0f2h,0f2h,0f2h	; 90e0
	defb 0f2h,0f2h,0f2h,0f2h	; 90e4
	defb 0f2h,0f2h,0f2h,0f2h	; 90e8
	defb 0f2h,0f2h,0f2h,0f2h	; 90ec
	defb 0f3h,0f3h,0f3h,0f3h	; 90f0
	defb 0f3h,0f3h,0f3h,0f3h	; 90f4
	defb 0f3h,0f3h,0f3h,0f3h	; 90f8
	defb 0f3h,0f3h,0f3h,0f3h	; 90fc
	defb 0f5h,0f5h,0f4h,0f5h	; 9100
	defb 0f4h,0f5h,0f5h,0f5h	; 9104
	defb 0f5h,0f5h,0f4h,0f5h	; 9108
	defb 0f4h,0f5h,0f5h,0f5h	; 910c
	defb 0f0h,0f0h,0f0h,0f0h	; 9110
	defb 0f1h,0f0h,0f0h,0f0h	; 9114
	defb 0f0h,0f0h,0f1h,0f0h	; 9118
	defb 0f0h,0f1h,0f0h,0f0h	; 911c
	defb 0f0h,0f1h,0f0h,0f1h	; 9120
	defb 0f1h,0f1h,0f1h,0f0h	; 9124
	defb 0f0h,0f0h,0f1h,0f0h	; 9128
	defb 0f0h,0f1h,0f0h,0f0h	; 912c
	defb 0fbh,0ffh,0ffh,0fdh	; 9130
	defb 0fah,0fah,0fah,0fah	; 9134
	defb 0fch,0fah,0fah,0feh	; 9138
	defb 0f2h,0f2h,0f2h,0f2h	; 913c
	defb 0f2h,0f2h,020h,021h	; 9140
	defb 0f2h,0f2h,023h,024h	; 9144
	defb 0f2h,0f2h,027h,024h	; 9148
	defb 0f2h,0f2h,025h,026h	; 914c
	defb 0f1h,007h,008h,009h	; 9150
	defb 00ah,00bh,00ch,00dh	; 9154
	defb 00eh,00fh,010h,011h	; 9158
	defb 0f0h,0f1h,0f0h,0f1h	; 915c
	defb 001h,001h,001h,001h	; 9160
	defb 095h,095h,095h,095h	; 9164
	defb 094h,094h,094h,094h	; 9168
	defb 001h,001h,001h,001h	; 916c
	defb 001h,097h,096h,001h	; 9170
	defb 001h,097h,096h,001h	; 9174
	defb 001h,097h,096h,001h	; 9178
	defb 001h,097h,096h,001h	; 917c
	defb 001h,0c3h,0bfh,0c1h	; 9180
	defb 0beh,0c0h,006h,0f1h	; 9184
	defb 0bfh,0c1h,0fbh,0fch	; 9188
	defb 006h,0f0h,0feh,0fah	; 918c
	defb 0bbh,0bdh,0c2h,004h	; 9190
	defb 0f0h,005h,0bah,0bch	; 9194
	defb 0fch,0fdh,0bbh,0bdh	; 9198
	defb 0fah,0ffh,0f0h,005h	; 919c
	defb 0f0h,0f1h,01eh,01fh	; 91a0
	defb 0f0h,0f1h,024h,004h	; 91a4
	defb 0f0h,025h,01ch,01dh	; 91a8
	defb 026h,004h,01ah,01bh	; 91ac
	defb 020h,021h,022h,01fh	; 91b0
	defb 01ah,01bh,01ch,01dh	; 91b4
	defb 003h,004h,001h,002h	; 91b8
	defb 01ch,01dh,01ah,01bh	; 91bc
	defb 020h,023h,0f1h,0f0h	; 91c0
	defb 001h,02dh,0f0h,0f1h	; 91c4
	defb 01ah,01bh,02eh,0f0h	; 91c8
	defb 01ch,01dh,001h,02fh	; 91cc
	defb 0bah,027h,003h,004h	; 91d0
	defb 028h,01bh,01ch,01dh	; 91d4
	defb 029h,004h,001h,002h	; 91d8
	defb 0bah,0bch,01ah,01bh	; 91dc
	defb 001h,002h,003h,004h	; 91e0
	defb 01ah,01bh,01ch,01dh	; 91e4
	defb 003h,004h,001h,002h	; 91e8
	defb 01ch,01dh,01ah,01bh	; 91ec
	defb 001h,002h,02ah,0c0h	; 91f0
	defb 01ah,01bh,01ch,02bh	; 91f4
	defb 003h,004h,001h,02ch	; 91f8
	defb 01ch,01dh,0beh,0c0h	; 91fc
	defb 0bbh,0bdh,0c2h,004h	; 9200
	defb 0f0h,005h,0bah,0bch	; 9204
	defb 0f1h,0f0h,0bbh,0bdh	; 9208
	defb 0f0h,0f1h,0f0h,005h	; 920c
	defb 001h,002h,003h,004h	; 9210
	defb 0beh,0c0h,0c4h,0bch	; 9214
	defb 0bfh,0c1h,0bbh,0bdh	; 9218
	defb 006h,0f0h,0f1h,005h	; 921c
	defb 001h,0c3h,0bfh,0c1h	; 9220
	defb 0beh,0c0h,006h,0f1h	; 9224
	defb 0bfh,0c1h,0f0h,0f1h	; 9228
	defb 006h,0f0h,0f1h,0f0h	; 922c
	defb 001h,0c3h,0bfh,0c1h	; 9230
	defb 0beh,0c0h,006h,0f1h	; 9234
	defb 0bfh,0c1h,0f0h,0f1h	; 9238
	defb 006h,0f0h,0f1h,0f0h	; 923c
	defb 0bbh,0bdh,0bfh,0c1h	; 9240
	defb 0f0h,005h,006h,0f1h	; 9244
	defb 0f0h,0f1h,0f0h,0f0h	; 9248
	defb 0f1h,0f0h,0f0h,0f0h	; 924c
	defb 0bbh,0bdh,0c2h,004h	; 9250
	defb 0f0h,005h,0bah,0bch	; 9254
	defb 0f1h,0f0h,0bbh,0bdh	; 9258
	defb 0f0h,0f1h,0f0h,005h	; 925c
	defb 001h,0c3h,0bfh,0c1h	; 9260
	defb 0beh,0c0h,006h,0f0h	; 9264
	defb 01ah,01bh,02eh,0f0h	; 9268
	defb 01ch,01dh,001h,02fh	; 926c
	defb 0bbh,0bdh,0c2h,004h	; 9270
	defb 0f0h,005h,0bah,0bch	; 9274
	defb 0f0h,025h,01ch,01dh	; 9278
	defb 026h,004h,01ah,01bh	; 927c
	defb 08ch,08ch,08ch,08ch	; 9280
	defb 081h,081h,081h,081h	; 9284
	defb 087h,019h,01eh,087h	; 9288
	defb 003h,01ah,01fh,003h	; 928c
	defb 01bh,01ch,01ch,01dh	; 9290
	defb 0f2h,0f2h,0f2h,0f2h	; 9294
	defb 0f2h,0f2h,0f2h,0f2h	; 9298
	defb 0f2h,0f2h,0f2h,0f2h	; 929c
	defb 00dh,003h,003h,003h	; 92a0
	defb 003h,00eh,00fh,003h	; 92a4
	defb 010h,011h,012h,010h	; 92a8
	defb 0f2h,0f2h,0f2h,0f2h	; 92ac
	defb 0f2h,0f2h,0f2h,0f2h	; 92b0
	defb 015h,013h,014h,015h	; 92b4
	defb 003h,00dh,00eh,003h	; 92b8
	defb 00fh,003h,003h,003h	; 92bc
	defb 003h,003h,003h,0f2h	; 92c0
	defb 00fh,00dh,003h,0f2h	; 92c4
	defb 011h,012h,010h,0f2h	; 92c8
	defb 0f2h,0f2h,0f2h,0f2h	; 92cc
	defb 003h,003h,016h,0f2h	; 92d0
	defb 003h,00eh,017h,0f2h	; 92d4
	defb 003h,00fh,018h,0f2h	; 92d8
	defb 0f2h,0f2h,0f2h,0f2h	; 92dc
	defb 00dh,003h,016h,0f2h	; 92e0
	defb 003h,00fh,017h,0f2h	; 92e4
	defb 003h,00dh,018h,0f2h	; 92e8
	defb 003h,003h,016h,0f2h	; 92ec
	defb 020h,021h,021h,021h	; 92f0
	defb 023h,024h,024h,024h	; 92f4
	defb 027h,024h,024h,024h	; 92f8
	defb 025h,026h,026h,026h	; 92fc
	defb 021h,022h,0f2h,0f2h	; 9300
	defb 024h,024h,0f2h,0f2h	; 9304
	defb 024h,024h,0f2h,0f2h	; 9308
	defb 026h,026h,0f2h,0f2h	; 930c
	defb 021h,021h,021h,022h	; 9310
	defb 024h,024h,024h,024h	; 9314
	defb 024h,024h,024h,024h	; 9318
	defb 026h,026h,026h,026h	; 931c
	defb 009h,009h,009h,009h	; 9320
	defb 003h,003h,003h,003h	; 9324
	defb 003h,003h,003h,003h	; 9328
	defb 00ah,00ah,00ah,00ah	; 932c
	defb 0f2h,0f2h,0f2h,0f2h	; 9330
	defb 0f2h,0f2h,0f2h,0f2h	; 9334
	defb 0f2h,0f2h,0f2h,0f2h	; 9338
	defb 005h,009h,009h,007h	; 933c
	defb 006h,00ah,00ah,008h	; 9340
	defb 0f2h,0f2h,0f2h,0f2h	; 9344
	defb 0f2h,0f2h,0f2h,0f2h	; 9348
	defb 0f2h,0f2h,0f2h,0f2h	; 934c
	defb 0f2h,0f2h,0f2h,005h	; 9350
	defb 0f2h,0f2h,0f2h,00bh	; 9354
	defb 0f2h,0f2h,0f2h,00bh	; 9358
	defb 0f2h,0f2h,0f2h,006h	; 935c
	defb 007h,0f2h,0f2h,0f2h	; 9360
	defb 00ch,0f2h,0f2h,0f2h	; 9364
	defb 00ch,0f2h,0f2h,0f2h	; 9368
	defb 008h,0f2h,0f2h,0f2h	; 936c
	defb 0f2h,0f2h,0f2h,0f2h	; 9370
	defb 0f2h,0f2h,0f2h,0f2h	; 9374
	defb 0f2h,0f2h,0f2h,0f2h	; 9378
	defb 028h,029h,028h,029h	; 937c
	defb 02ah,02bh,02ah,02bh	; 9380
	defb 0f2h,0f2h,0f2h,0f2h	; 9384
	defb 0f2h,0f2h,0f2h,0f2h	; 9388
	defb 0f2h,0f2h,0f2h,0f2h	; 938c
	defb 0f2h,0f2h,0f2h,02ch	; 9390
	defb 0f2h,0f2h,0f2h,02dh	; 9394
	defb 0f2h,0f2h,0f2h,02ch	; 9398
	defb 0f2h,0f2h,0f2h,02dh	; 939c
	defb 02eh,0f2h,0f2h,0f2h	; 93a0
	defb 02fh,0f2h,0f2h,0f2h	; 93a4
	defb 02eh,0f2h,0f2h,0f2h	; 93a8
	defb 02fh,0f2h,0f2h,0f2h	; 93ac
	defb 0f2h,0f2h,0f2h,0f2h	; 93b0
	defb 0f2h,0f2h,0f2h,0f2h	; 93b4
	defb 0f2h,003h,003h,0f2h	; 93b8
	defb 0f2h,07ch,07dh,0f2h	; 93bc
	defb 0cbh,0cch,0cbh,0cch	; 93c0
	defb 0cch,002h,0cdh,0cdh	; 93c4
	defb 002h,0cdh,0cdh,002h	; 93c8
	defb 0cch,0cbh,0cdh,0cch	; 93cc
	defb 0cdh,002h,0cdh,002h	; 93d0
	defb 002h,002h,002h,002h	; 93d4
	defb 002h,002h,002h,002h	; 93d8
	defb 002h,0cdh,002h,0cdh	; 93dc
	defb 0f2h,0f2h,0f2h,002h	; 93e0
	defb 0f2h,0f2h,0f2h,002h	; 93e4
	defb 0f2h,0f2h,0f2h,002h	; 93e8
	defb 0f2h,0f2h,0f2h,002h	; 93ec
	defb 002h,0f2h,0f2h,0f2h	; 93f0
	defb 002h,0f2h,0f2h,0f2h	; 93f4
	defb 002h,0f2h,0f2h,0f2h	; 93f8
	defb 002h,0f2h,0f2h,0f2h	; 93fc
	defb 0f2h,0f2h,0f2h,0f2h	; 9400
	defb 07eh,003h,0f2h,0f2h	; 9404
	defb 07fh,003h,0f2h,0f2h	; 9408
	defb 0f2h,0f2h,0f2h,0f2h	; 940c
	defb 0f2h,003h,003h,0f2h	; 9410
	defb 0f2h,003h,003h,0f2h	; 9414
	defb 0f2h,003h,003h,0f2h	; 9418
	defb 0f2h,003h,003h,0f2h	; 941c
	defb 0f2h,0f2h,0f2h,0f2h	; 9420
	defb 003h,003h,003h,003h	; 9424
	defb 003h,003h,003h,003h	; 9428
	defb 0f2h,0f2h,0f2h,0f2h	; 942c
	defb 0f2h,028h,029h,0f2h	; 9430
	defb 002h,002h,002h,002h	; 9434
	defb 002h,002h,002h,002h	; 9438
	defb 002h,002h,002h,002h	; 943c
	defb 0f2h,02ah,02bh,0f2h	; 9440
	defb 0f2h,0f2h,0f2h,0f2h	; 9444
	defb 0f2h,0f2h,0f2h,0f2h	; 9448
	defb 0f2h,0f2h,0f2h,0f2h	; 944c
	defb 099h,098h,084h,08fh	; 9450
	defb 09ah,098h,084h,08fh	; 9454
	defb 09ah,098h,084h,08fh	; 9458
	defb 09bh,098h,084h,08fh	; 945c
	defb 0f2h,0f2h,0f2h,09ch	; 9460
	defb 0f2h,0f2h,0f2h,09dh	; 9464
	defb 0f2h,0f2h,0f2h,09dh	; 9468
	defb 0f2h,0f2h,0f2h,09eh	; 946c
	defb 08ch,08ch,08ch,08ch	; 9470
	defb 081h,081h,081h,081h	; 9474
	defb 09fh,09fh,09fh,09fh	; 9478
	defb 0a0h,0a1h,0a1h,0a2h	; 947c
	defb 0a3h,0a4h,0a4h,0a5h	; 9480
	defb 0f2h,0f2h,0f2h,0f2h	; 9484
	defb 0f2h,0f2h,0f2h,0f2h	; 9488
	defb 0f2h,0f2h,0f2h,0f2h	; 948c
	defb 08eh,082h,0a6h,0a7h	; 9490
	defb 08eh,082h,0a6h,0a8h	; 9494
	defb 08eh,082h,0a6h,0a8h	; 9498
	defb 08eh,082h,0a6h,0a9h	; 949c
	defb 0aah,0f2h,0f2h,0f2h	; 94a0
	defb 0abh,0f2h,0f2h,0f2h	; 94a4
	defb 0abh,0f2h,0f2h,0f2h	; 94a8
	defb 0ach,0f2h,0f2h,0f2h	; 94ac
	defb 08ch,08ch,08ch,08ch	; 94b0
	defb 081h,081h,081h,081h	; 94b4
	defb 09fh,09fh,09fh,0b3h	; 94b8
	defb 0b4h,0adh,0b0h,0b6h	; 94bc
	defb 0aeh,0afh,0b1h,0b7h	; 94c0
	defb 0f2h,0f2h,0f2h,0f2h	; 94c4
	defb 0f2h,0f2h,0f2h,0f2h	; 94c8
	defb 0f2h,0f2h,0f2h,0f2h	; 94cc
	defb 0aeh,0afh,0b1h,0b7h	; 94d0
	defb 0b2h,0b2h,0b2h,0b5h	; 94d4
	defb 087h,087h,087h,087h	; 94d8
	defb 08dh,08dh,08dh,08dh	; 94dc
	defb 0f2h,0f2h,0f2h,0f2h	; 94e0
	defb 0f2h,0f2h,0f2h,0f2h	; 94e4
	defb 0f2h,0f2h,0f2h,0f2h	; 94e8
	defb 0b4h,0adh,0b0h,0b6h	; 94ec
	defb 0f2h,0f2h,0f2h,0f2h	; 94f0
	defb 0f2h,0f2h,0f2h,0f2h	; 94f4
	defb 0f2h,0f2h,0f2h,0f2h	; 94f8
	defb 0b8h,0b9h,0b8h,0b9h	; 94fc
	defb 0bah,0bbh,002h,0bch	; 9500
	defb 081h,081h,081h,081h	; 9504
	defb 087h,087h,087h,087h	; 9508
	defb 08dh,08dh,08dh,08dh	; 950c
	defb 0f2h,0f2h,0f2h,0bdh	; 9510
	defb 0f2h,0f2h,0f2h,0beh	; 9514
	defb 0f2h,0f2h,0f2h,0bfh	; 9518
	defb 0b8h,0b9h,0c0h,0c1h	; 951c
	defb 002h,0bah,0bbh,002h	; 9520
	defb 081h,081h,081h,081h	; 9524
	defb 087h,087h,087h,087h	; 9528
	defb 08dh,08dh,08dh,08dh	; 952c
	defb 0c2h,082h,084h,08fh	; 9530
	defb 002h,082h,084h,08fh	; 9534
	defb 0c3h,082h,084h,08fh	; 9538
	defb 0c4h,082h,084h,08fh	; 953c
	defb 002h,082h,084h,086h	; 9540
	defb 081h,083h,085h,081h	; 9544
	defb 087h,089h,08ah,087h	; 9548
	defb 088h,082h,084h,08bh	; 954c
	defb 0f2h,0f2h,0f2h,0bdh	; 9550
	defb 0f2h,0f2h,0f2h,0beh	; 9554
	defb 0f2h,0f2h,0f2h,0bdh	; 9558
	defb 0f2h,0f2h,0f2h,0beh	; 955c
	defb 0c3h,082h,084h,08fh	; 9560
	defb 0c4h,082h,084h,08fh	; 9564
	defb 002h,082h,084h,08fh	; 9568
	defb 0c2h,082h,084h,08fh	; 956c
	defb 0f2h,0f2h,0f2h,0f2h	; 9570
	defb 0f2h,0f2h,0f2h,0f2h	; 9574
	defb 0f2h,0f2h,0f2h,0c5h	; 9578
	defb 0f2h,0f2h,0f2h,0c6h	; 957c
	defb 08eh,082h,084h,08fh	; 9580
	defb 08eh,082h,084h,08fh	; 9584
	defb 0c7h,0c9h,084h,08fh	; 9588
	defb 0c8h,0cah,084h,08fh	; 958c
	defb 002h,002h,002h,002h	; 9590
	defb 002h,002h,002h,002h	; 9594
	defb 002h,002h,002h,002h	; 9598
	defb 002h,002h,002h,002h	; 959c
	defb 002h,002h,002h,002h	; 95a0
	defb 002h,002h,002h,002h	; 95a4
	defb 002h,002h,002h,002h	; 95a8
	defb 002h,002h,002h,002h	; 95ac
	defb 0f2h,0f2h,0f2h,0f2h	; 95b0
	defb 0f2h,0f2h,0f2h,0f2h	; 95b4
	defb 0f2h,0f2h,0f2h,0f2h	; 95b8
	defb 0f2h,028h,029h,0f2h	; 95bc
	defb 0f2h,02ah,02bh,0f2h	; 95c0
	defb 0f2h,0f2h,0f2h,0f2h	; 95c4
	defb 0f2h,0f2h,0f2h,0f2h	; 95c8
	defb 0f2h,0f2h,0f2h,0f2h	; 95cc
	defb 0f2h,0f2h,0f2h,0f2h	; 95d0
	defb 02eh,0f2h,0f2h,0f2h	; 95d4
	defb 02fh,0f2h,0f2h,0f2h	; 95d8
	defb 0f2h,0f2h,0f2h,0f2h	; 95dc
	defb 0f2h,0f2h,0f2h,0f2h	; 95e0
	defb 0f2h,0f2h,0f2h,02ch	; 95e4
	defb 0f2h,0f2h,0f2h,02dh	; 95e8
	defb 0f2h,0f2h,0f2h,0f2h	; 95ec
	defb 0f2h,0f2h,0f2h,0f2h	; 95f0
	defb 0f2h,0f2h,0f2h,0f2h	; 95f4
	defb 0f2h,0f2h,0f2h,0f2h	; 95f8
	defb 0f2h,0f2h,070h,071h	; 95fc
	defb 0f2h,0f2h,073h,004h	; 9600
	defb 0f2h,0f2h,073h,004h	; 9604
	defb 0f2h,0f2h,073h,004h	; 9608
	defb 0f2h,0f2h,073h,004h	; 960c
	defb 0f2h,0f2h,075h,076h	; 9610
	defb 0f2h,0f2h,0f2h,0f2h	; 9614
	defb 0f2h,0f2h,0f2h,0f2h	; 9618
	defb 0f2h,0f2h,0f2h,0f2h	; 961c
	defb 0f2h,0f2h,0f2h,0f2h	; 9620
	defb 0f2h,0f2h,0f2h,0f2h	; 9624
	defb 0f2h,0f2h,0f2h,0f2h	; 9628
	defb 071h,079h,0f2h,0f2h	; 962c
	defb 004h,074h,0f2h,0f2h	; 9630
	defb 004h,074h,0f2h,0f2h	; 9634
	defb 004h,074h,0f2h,0f2h	; 9638
	defb 004h,074h,0f2h,0f2h	; 963c
	defb 076h,077h,0f2h,0f2h	; 9640
	defb 0f2h,0f2h,0f2h,0f2h	; 9644
	defb 0f2h,0f2h,0f2h,0f2h	; 9648
	defb 0f2h,0f2h,0f2h,0f2h	; 964c
	defb 0f2h,0f2h,0f2h,0f2h	; 9650
	defb 0f2h,0f2h,0f2h,0f2h	; 9654
	defb 0f2h,0f2h,0f2h,078h	; 9658
	defb 0f2h,0f2h,0f2h,073h	; 965c
	defb 0f2h,0f2h,0f2h,0f2h	; 9660
	defb 0f2h,0f2h,0f2h,0f2h	; 9664
	defb 071h,071h,071h,071h	; 9668
	defb 004h,004h,004h,004h	; 966c
	defb 0f2h,0f2h,0f2h,0f2h	; 9670
	defb 0f2h,0f2h,0f2h,0f2h	; 9674
	defb 079h,0f2h,0f2h,0f2h	; 9678
	defb 074h,0f2h,0f2h,0f2h	; 967c
	defb 0f2h,0f2h,0f2h,073h	; 9680
	defb 0f2h,0f2h,0f2h,07ah	; 9684
	defb 0f2h,0f2h,0f2h,0f2h	; 9688
	defb 0f2h,0f2h,0f2h,0f2h	; 968c
	defb 004h,004h,004h,004h	; 9690
	defb 076h,076h,076h,076h	; 9694
	defb 0f2h,0f2h,0f2h,0f2h	; 9698
	defb 0f2h,0f2h,0f2h,0f2h	; 969c
	defb 074h,0f2h,0f2h,0f2h	; 96a0
	defb 07bh,0f2h,0f2h,0f2h	; 96a4
	defb 0f2h,0f2h,0f2h,0f2h	; 96a8
	defb 0f2h,0f2h,0f2h,0f2h	; 96ac
	defb 0f0h,007h,008h,009h	; 96b0
	defb 00ah,00bh,00ch,00dh	; 96b4
	defb 00eh,00fh,00ch,00dh	; 96b8
	defb 0f1h,00eh,00fh,010h	; 96bc
	defb 0f0h,0f2h,0f0h,0f1h	; 96c0
	defb 0f1h,0f0h,0f1h,0f0h	; 96c4
	defb 0f3h,0f1h,0f0h,0f0h	; 96c8
	defb 0f1h,0f0h,0f1h,0f3h	; 96cc
	defb 0f0h,0f1h,0f0h,0f2h	; 96d0
	defb 0f1h,0f3h,0f1h,0f0h	; 96d4
	defb 0f0h,0f1h,0f0h,0f1h	; 96d8
	defb 0f2h,0f0h,0f3h,0f0h	; 96dc
	defb 0f0h,0f1h,0f0h,0f1h	; 96e0
	defb 0f1h,0f0h,0f0h,0f0h	; 96e4
	defb 0f0h,0f0h,0f1h,0f0h	; 96e8
	defb 0f0h,0f0h,0f0h,0f0h	; 96ec
	defb 0f1h,0f1h,0f1h,0f1h	; 96f0
	defb 070h,070h,070h,070h	; 96f4
	defb 07dh,07dh,07dh,07dh	; 96f8
	defb 0f0h,0f1h,0f0h,0f1h	; 96fc
	defb 0f0h,0f1h,0f0h,0f1h	; 9700
	defb 0f1h,074h,070h,070h	; 9704
	defb 0f0h,072h,075h,07dh	; 9708
	defb 0f1h,072h,073h,0f0h	; 970c
	defb 001h,072h,073h,0f0h	; 9710
	defb 0f0h,072h,073h,0f1h	; 9714
	defb 0f1h,072h,073h,0f0h	; 9718
	defb 0f0h,072h,073h,0f0h	; 971c
	defb 094h,094h,080h,081h	; 9720
	defb 096h,097h,098h,099h	; 9724
	defb 097h,096h,097h,096h	; 9728
	defb 095h,097h,096h,097h	; 972c
	defb 0f0h,085h,086h,096h	; 9730
	defb 0f1h,0f0h,0f1h,087h	; 9734
	defb 0f0h,0f1h,0f0h,0f1h	; 9738
	defb 0f1h,0f0h,0f1h,0f0h	; 973c
	defb 0f0h,0f1h,0f0h,0f1h	; 9740
	defb 082h,0f0h,0f1h,0f0h	; 9744
	defb 09ah,082h,0f0h,0f1h	; 9748
	defb 096h,09ah,083h,084h	; 974c
	defb 097h,096h,09bh,09ch	; 9750
	defb 096h,097h,096h,097h	; 9754
	defb 087h,096h,097h,096h	; 9758
	defb 0f0h,088h,089h,095h	; 975c
	defb 0f0h,0f1h,0f0h,0f1h	; 9760
	defb 0f1h,0f0h,0f1h,0f0h	; 9764
	defb 0f0h,0f1h,0f0h,0f1h	; 9768
	defb 0b8h,0b8h,0b8h,0a6h	; 976c
	defb 094h,094h,094h,0a7h	; 9770
	defb 096h,097h,096h,0a7h	; 9774
	defb 097h,096h,097h,0a7h	; 9778
	defb 095h,095h,095h,0a8h	; 977c
	defb 0f0h,0f0h,0b8h,0a9h	; 9780
	defb 0f0h,0f1h,0f0h,0f0h	; 9784
	defb 0f1h,0f0h,0f0h,0f1h	; 9788
	defb 0f0h,0f0h,0f1h,0f0h	; 978c
	defb 0f4h,0f4h,0f4h,0f4h	; 9790
	defb 0f5h,0f5h,0f5h,0f5h	; 9794
	defb 0f6h,0f6h,0f6h,0f6h	; 9798
	defb 0f6h,0f6h,0f6h,0f6h	; 979c
	defb 0f7h,0f7h,0f7h,0f7h	; 97a0
	defb 0f0h,0f1h,0f0h,0f1h	; 97a4
	defb 0f1h,0f0h,0f1h,0f0h	; 97a8
	defb 0f0h,0f1h,0f0h,0f1h	; 97ac
	defb 0f0h,0f1h,0f0h,0f1h	; 97b0
	defb 0f1h,0f0h,0f1h,0f0h	; 97b4
	defb 0f0h,0f1h,0f0h,0f1h	; 97b8
	defb 0a6h,0b8h,0b8h,0b8h	; 97bc
	defb 0a7h,094h,094h,094h	; 97c0
	defb 0a7h,0a2h,0a3h,097h	; 97c4
	defb 0a7h,0a2h,0a4h,096h	; 97c8
	defb 0a8h,0a2h,0a5h,095h	; 97cc
	defb 0a9h,0b8h,0f1h,0f0h	; 97d0
	defb 0f0h,0f1h,0f0h,0f1h	; 97d4
	defb 0f1h,0f0h,0f1h,0f0h	; 97d8
	defb 0f0h,0f1h,0f0h,0f1h	; 97dc
	defb 0f0h,0f1h,0f0h,0f1h	; 97e0
	defb 0f1h,0f0h,0f1h,08ch	; 97e4
	defb 0f0h,0f1h,08ch,09fh	; 97e8
	defb 08ah,08bh,09fh,097h	; 97ec
	defb 09dh,09eh,097h,096h	; 97f0
	defb 096h,097h,096h,097h	; 97f4
	defb 097h,096h,097h,091h	; 97f8
	defb 095h,08fh,090h,0f0h	; 97fc
	defb 08dh,08eh,094h,094h	; 9800
	defb 0a0h,0a1h,096h,097h	; 9804
	defb 097h,096h,097h,096h	; 9808
	defb 096h,097h,096h,095h	; 980c
	defb 097h,092h,093h,0f0h	; 9810
	defb 091h,0f1h,0f0h,0f1h	; 9814
	defb 0f1h,0f0h,0f1h,0f0h	; 9818
	defb 0f0h,0f1h,0f0h,0f1h	; 981c
	defb 094h,094h,094h,094h	; 9820
	defb 096h,097h,096h,097h	; 9824
	defb 097h,096h,097h,096h	; 9828
	defb 095h,095h,095h,095h	; 982c
	defb 0f0h,0f1h,0f0h,0f1h	; 9830
	defb 070h,070h,070h,070h	; 9834
	defb 071h,071h,071h,071h	; 9838
	defb 0f0h,0f1h,0f0h,0f1h	; 983c
	defb 0f0h,0f1h,0f0h,0f1h	; 9840
	defb 070h,070h,070h,072h	; 9844
	defb 071h,071h,071h,073h	; 9848
	defb 0f0h,0f1h,0f0h,074h	; 984c
	defb 0f0h,0f1h,0f0h,074h	; 9850
	defb 0f1h,0f0h,0f1h,074h	; 9854
	defb 0f0h,0f1h,0f0h,074h	; 9858
	defb 0f1h,0f0h,0f1h,074h	; 985c
	defb 0f0h,0f1h,0f0h,074h	; 9860
	defb 0f1h,0f0h,0f1h,075h	; 9864
	defb 0f0h,0f1h,0f0h,076h	; 9868
	defb 0f1h,0f0h,0f1h,0f0h	; 986c
	defb 0f0h,0f1h,0f0h,0f1h	; 9870
	defb 077h,070h,070h,070h	; 9874
	defb 078h,071h,071h,071h	; 9878
	defb 079h,0f0h,0f1h,0f0h	; 987c
	defb 079h,0f0h,0f1h,0f0h	; 9880
	defb 079h,0f1h,0f0h,0f1h	; 9884
	defb 079h,0f0h,0f1h,0f0h	; 9888
	defb 079h,0f1h,0f0h,0f1h	; 988c
	defb 079h,0f0h,0f1h,0f0h	; 9890
	defb 07ah,0f1h,0f0h,0f1h	; 9894
	defb 07bh,0f0h,0f1h,0f0h	; 9898
	defb 0f0h,0f1h,0f0h,0f1h	; 989c
	defb 0f0h,0f1h,0f0h,0f1h	; 98a0
	defb 0f1h,0f0h,0f1h,07ch	; 98a4
	defb 0f0h,0f1h,0f0h,07dh	; 98a8
	defb 0f1h,0f0h,0f1h,074h	; 98ac
	defb 0f0h,0f1h,0f0h,074h	; 98b0
	defb 070h,070h,070h,07eh	; 98b4
	defb 071h,071h,071h,07fh	; 98b8
	defb 0f0h,0f1h,0f0h,0f1h	; 98bc
	defb 0f0h,0f1h,0f0h,0f1h	; 98c0
	defb 0aah,0f0h,0f1h,0f0h	; 98c4
	defb 0abh,0f1h,0f0h,0f1h	; 98c8
	defb 079h,0f0h,0f1h,0f0h	; 98cc
	defb 079h,0f0h,0f1h,0f0h	; 98d0
	defb 0ach,070h,070h,070h	; 98d4
	defb 0adh,071h,071h,071h	; 98d8
	defb 0f0h,0f1h,0f0h,0f1h	; 98dc
	defb 0f0h,0f1h,0f0h,0f1h	; 98e0
	defb 0f1h,0f0h,0b0h,070h	; 98e4
	defb 0f0h,0f1h,076h,071h	; 98e8
	defb 0f1h,0f0h,0f1h,0f0h	; 98ec
	defb 0f0h,0f1h,0f0h,0f1h	; 98f0
	defb 070h,0aeh,0f1h,0f0h	; 98f4
	defb 071h,0afh,0f0h,0f1h	; 98f8
	defb 0f1h,0f0h,0f1h,0f0h	; 98fc
	defb 0f0h,0f1h,0f0h,0f1h	; 9900
	defb 0f1h,0f0h,0b1h,070h	; 9904
	defb 0f0h,0f1h,0b2h,071h	; 9908
	defb 0f1h,0f0h,0f1h,0f0h	; 990c
	defb 0f0h,0f1h,0f0h,0f1h	; 9910
	defb 070h,0b3h,0f1h,0f0h	; 9914
	defb 071h,07bh,0f0h,0f1h	; 9918
	defb 0f1h,0f0h,0f1h,0f0h	; 991c
	defb 0f0h,0f1h,0f0h,074h	; 9920
	defb 0f1h,0f0h,0f1h,0b4h	; 9924
	defb 0f0h,0f1h,0f0h,0b5h	; 9928
	defb 0f1h,0f0h,0f1h,0f0h	; 992c
	defb 079h,0f1h,0f0h,0f1h	; 9930
	defb 0b6h,0f0h,0f1h,0f0h	; 9934
	defb 0b7h,0f1h,0f0h,0f1h	; 9938
	defb 0f1h,0f0h,0f1h,0f0h	; 993c
	defb 0e6h,0e6h,0e6h,0e6h	; 9940
	defb 0e6h,0e6h,0e6h,0e6h	; 9944
	defb 0e6h,0e6h,0e6h,0e6h	; 9948
	defb 0e6h,0e6h,0e6h,0e6h	; 994c
	defb 0e6h,0f2h,0f2h,0e6h	; 9950
	defb 0f2h,0e6h,0e6h,0e6h	; 9954
	defb 0e6h,0e6h,0e6h,0e6h	; 9958
	defb 0e6h,0e6h,0e6h,0e6h	; 995c
	defb 0f2h,0f2h,0f2h,0f2h	; 9960
	defb 0e6h,0e6h,0e6h,0e6h	; 9964
	defb 0e6h,0e6h,0e6h,0e6h	; 9968
	defb 0e6h,0e6h,0e6h,0e6h	; 996c
	defb 0e6h,0f2h,0f2h,0e6h	; 9970
	defb 0e6h,0e6h,0e6h,0f2h	; 9974
	defb 0e6h,0e6h,0e6h,0e6h	; 9978
	defb 0e6h,0e6h,0e6h,0e6h	; 997c
	defb 0e6h,0f2h,0e6h,0e6h	; 9980
	defb 0f2h,0e6h,0e6h,0e6h	; 9984
	defb 0f2h,0e6h,0e6h,0e6h	; 9988
	defb 0e6h,0e6h,0e6h,0e6h	; 998c
	defb 0e6h,0e6h,0f2h,0e6h	; 9990
	defb 0e6h,0e6h,0e6h,0f2h	; 9994
	defb 0e6h,0e6h,0e6h,0f2h	; 9998
	defb 0e6h,0e6h,0e6h,0e6h	; 999c
	defb 0f2h,0e6h,0e6h,0e6h	; 99a0
	defb 0f2h,0e6h,0e6h,0e6h	; 99a4
	defb 0f2h,0e6h,0e6h,0e6h	; 99a8
	defb 0f2h,0e6h,0e6h,0e6h	; 99ac
	defb 0e6h,0e6h,0e6h,0f2h	; 99b0
	defb 0e6h,0e6h,0e6h,0f2h	; 99b4
	defb 0e6h,0e6h,0e6h,0f2h	; 99b8
	defb 0e6h,0e6h,0e6h,0f2h	; 99bc
	defb 0e6h,0e6h,0e6h,0e6h	; 99c0
	defb 0f2h,0e6h,0e6h,0e6h	; 99c4
	defb 0f2h,0e6h,0e6h,0e6h	; 99c8
	defb 0e6h,0f2h,0e6h,0e6h	; 99cc
	defb 0e6h,0e6h,0e6h,0e6h	; 99d0
	defb 0e6h,0e6h,0e6h,0f2h	; 99d4
	defb 0e6h,0e6h,0e6h,0f2h	; 99d8
	defb 0e6h,0e6h,0f2h,0e6h	; 99dc
	defb 0e6h,0e6h,0e6h,0e6h	; 99e0
	defb 0e6h,0e6h,0e6h,0e6h	; 99e4
	defb 0f2h,0e6h,0e6h,0e6h	; 99e8
	defb 0e6h,0f2h,0f2h,0e6h	; 99ec
	defb 0e6h,0e6h,0e6h,0e6h	; 99f0
	defb 0e6h,0e6h,0e6h,0e6h	; 99f4
	defb 0e6h,0e6h,0e6h,0e6h	; 99f8
	defb 0f2h,0f2h,0f2h,0f2h	; 99fc
	defb 0e6h,0e6h,0e6h,0e6h	; 9a00
	defb 0e6h,0e6h,0e6h,0e6h	; 9a04
	defb 0e6h,0e6h,0e6h,0f2h	; 9a08
	defb 0e6h,0f2h,0f2h,0e6h	; 9a0c
	defb 0f8h,0f8h,0f8h,0f8h	; 9a10
	defb 0f8h,0f8h,0f8h,0f8h	; 9a14
	defb 0f8h,0f8h,0f8h,0f8h	; 9a18
	defb 0f8h,0f8h,0f8h,0f8h	; 9a1c
	defb 0f0h,0f1h,0f0h,0f0h	; 9a20
	defb 0fbh,0fch,0fdh,0f1h	; 9a24
	defb 0feh,0fah,0ffh,0f0h	; 9a28
	defb 0f0h,0f0h,0f1h,0f0h	; 9a2c
	defb 01bh,01ch,01ch,01dh	; 9a30
	defb 0f8h,0f8h,0f8h,0f8h	; 9a34
	defb 0f8h,0f8h,0f8h,0f8h	; 9a38
	defb 0f8h,0f8h,0f8h,0f8h	; 9a3c
	defb 0f9h,0f9h,0f9h,0f9h	; 9a40
	defb 0f9h,0f9h,0f9h,0f9h	; 9a44
	defb 0f9h,0f9h,0f9h,0f9h	; 9a48
	defb 0f9h,0f9h,0f9h,0f9h	; 9a4c
	defb 00bh,003h,003h,00ch	; 9a50
	defb 00bh,003h,003h,00ch	; 9a54
	defb 00bh,003h,003h,00ch	; 9a58
	defb 00bh,003h,003h,00ch	; 9a5c
	defb 005h,009h,009h,007h	; 9a60
	defb 00bh,003h,003h,00ch	; 9a64
	defb 00bh,003h,003h,00ch	; 9a68
	defb 006h,00ah,00ah,008h	; 9a6c
	defb 0f0h,0f0h,0f1h,0f0h	; 9a70
	defb 0f0h,0f0h,0f0h,0f0h	; 9a74
	defb 0f1h,0f0h,0f0h,0f0h	; 9a78
	defb 0f0h,0f0h,0f0h,0f0h	; 9a7c
	defb 0e7h,0e7h,0e7h,0e7h	; 9a80
	defb 091h,091h,091h,091h	; 9a84
	defb 090h,090h,090h,090h	; 9a88
	defb 05bh,0e7h,0e7h,0e7h	; 9a8c
	defb 0f1h,0f0h,0f0h,0f1h	; 9a90
	defb 0f1h,0f0h,0f0h,0f0h	; 9a94
	defb 0f0h,0f0h,0f0h,0f0h	; 9a98
	defb 0b8h,0b8h,0b8h,0b8h	; 9a9c
	defb 001h,0c3h,0bfh,0c1h	; 9aa0
	defb 0beh,0c0h,006h,0b8h	; 9aa4
	defb 0bfh,0c1h,0b8h,0b8h	; 9aa8
	defb 006h,0b8h,0b8h,0b8h	; 9aac
	defb 0bbh,0bdh,0c2h,004h	; 9ab0
	defb 0b8h,005h,0bah,0bch	; 9ab4
	defb 0b8h,0b8h,0bbh,0bdh	; 9ab8
	defb 0b8h,0b8h,0b8h,005h	; 9abc
	defb 001h,002h,003h,004h	; 9ac0
	defb 01ah,01bh,01ch,01dh	; 9ac4
	defb 003h,004h,001h,002h	; 9ac8
	defb 0bah,0bch,0beh,0c0h	; 9acc
	defb 0e7h,093h,092h,0e7h	; 9ad0
	defb 0e7h,093h,092h,0e7h	; 9ad4
	defb 0e7h,093h,092h,0e7h	; 9ad8
	defb 0e7h,093h,092h,0e7h	; 9adc
	defb 051h,058h,059h,05ah	; 9ae0
	defb 0f9h,0f9h,0f9h,0f9h	; 9ae4
	defb 0f9h,0f9h,0f9h,0f9h	; 9ae8
	defb 0f9h,0f9h,0f9h,0f9h	; 9aec
	defb 0c5h,0c7h,0c9h,08ch	; 9af0
	defb 0c6h,0c8h,0cah,081h	; 9af4
	defb 087h,087h,087h,087h	; 9af8
	defb 08dh,08dh,08dh,08dh	; 9afc
	defb 0f6h,0f6h,0f6h,0f6h	; 9b00
	defb 0f6h,0f6h,0f6h,0f6h	; 9b04
	defb 0f6h,0f6h,0f6h,0f6h	; 9b08
	defb 0f6h,0f6h,0f6h,0f6h	; 9b0c
	defb 08eh,082h,084h,004h	; 9b10
	defb 08eh,082h,084h,004h	; 9b14
	defb 08eh,082h,084h,004h	; 9b18
	defb 08eh,082h,084h,004h	; 9b1c
	defb 0edh,0e7h,0e7h,0e7h	; 9b20
	defb 091h,091h,091h,091h	; 9b24
	defb 090h,090h,090h,090h	; 9b28
	defb 05bh,0e7h,0e7h,0e7h	; 9b2c
	defb 05bh,0e7h,0e7h,0e7h	; 9b30
	defb 091h,091h,091h,091h	; 9b34
	defb 090h,090h,090h,090h	; 9b38
	defb 0ech,0e7h,0e7h,0e7h	; 9b3c
	defb 0e7h,093h,092h,0e7h	; 9b40
	defb 0e7h,093h,092h,0e7h	; 9b44
	defb 0e7h,093h,092h,0e7h	; 9b48
	defb 0efh,093h,092h,05bh	; 9b4c
	defb 0e7h,093h,092h,0e7h	; 9b50
	defb 0e7h,093h,092h,0e7h	; 9b54
	defb 0e7h,093h,092h,0e7h	; 9b58
	defb 05bh,093h,092h,0eeh	; 9b5c
	defb 08eh,082h,084h,086h	; 9b60
	defb 08eh,082h,085h,081h	; 9b64
	defb 08eh,082h,08ah,087h	; 9b68
	defb 08eh,082h,084h,08bh	; 9b6c
	defb 080h,082h,084h,08fh	; 9b70
	defb 081h,083h,084h,08fh	; 9b74
	defb 087h,089h,084h,08fh	; 9b78
	defb 088h,082h,084h,08fh	; 9b7c
	defb 0e7h,093h,092h,0e7h	; 9b80
	defb 0e7h,093h,092h,0e7h	; 9b84
	defb 0e7h,093h,092h,0e7h	; 9b88
	defb 0efh,093h,092h,0eah	; 9b8c
	defb 0edh,0e7h,0e7h,0e7h	; 9b90
	defb 091h,091h,091h,091h	; 9b94
	defb 090h,090h,090h,090h	; 9b98
	defb 0e8h,0e7h,0e7h,0e7h	; 9b9c
	defb 0c9h,0c9h,0c9h,0c9h	; 9ba0
	defb 0c9h,0c9h,0c9h,0c9h	; 9ba4
	defb 0c9h,0c9h,0c9h,0c9h	; 9ba8
	defb 0c9h,0c9h,0c9h,0c9h	; 9bac
	defb 0c9h,0c9h,0c9h,0c9h	; 9bb0
	defb 0c9h,0c9h,0c9h,0c9h	; 9bb4
	defb 0c9h,0c9h,0c9h,0c9h	; 9bb8
	defb 0c9h,0c9h,0c9h,0c9h	; 9bbc
	defb 0c9h,0c9h,0c9h,0c9h	; 9bc0
	defb 0c9h,0c9h,0c9h,0c9h	; 9bc4
	defb 0c9h,0c9h,0c9h,0c9h	; 9bc8
	defb 0c9h,0c9h,0c9h,0c9h	; 9bcc
	defb 0c9h,0c9h,0c9h,0c9h	; 9bd0
	defb 0c9h,0c9h,0c9h,0c9h	; 9bd4
	defb 0c9h,0c9h,0c9h,0c9h	; 9bd8
	defb 0c9h,0c9h,0c9h,0c9h	; 9bdc
	defb 0c9h,0c9h,0c9h,0c9h	; 9be0
	defb 0c9h,0c9h,0c9h,0c9h	; 9be4
	defb 0c9h,0c9h,0c9h,0c9h	; 9be8
	defb 0c9h,0c9h,0c9h,0c9h	; 9bec
	defb 0c9h,0c9h,0c9h,0c9h	; 9bf0
	defb 0c9h,0c9h,0c9h,0c9h	; 9bf4
	defb 0c9h,0c9h,0c9h,0c9h	; 9bf8
	defb 0c9h,0c9h,0c9h,0c9h	; 9bfc
	defb 0c9h,0c9h,0c9h,0c9h	; 9c00
	defb 0c9h,0c9h,0c9h,0c9h	; 9c04
	defb 0c9h,0c9h,0c9h,0c9h	; 9c08
	defb 0c9h,0c9h,0c9h,0c9h	; 9c0c
	defb 0c9h,0c9h,0c9h,0c9h	; 9c10
	defb 0c9h,0c9h,0c9h,0c9h	; 9c14
	defb 0c9h,0c9h,0c9h,0c9h	; 9c18
	defb 0c9h,0c9h,0c9h,0c9h	; 9c1c
	defb 0c9h,0c9h,0c9h,0c9h	; 9c20
	defb 0c9h,0c9h,0c9h,0c9h	; 9c24
	defb 0c9h,0c9h,0c9h,0c9h	; 9c28
	defb 0c9h,0c9h,0c9h,0c9h	; 9c2c
	defb 0c9h,0c9h,0c9h,0c9h	; 9c30
	defb 0c9h,0c9h,0c9h,0c9h	; 9c34
	defb 0c9h,0c9h,0c9h,0c9h	; 9c38
	defb 0c9h,0c9h,0c9h,0c9h	; 9c3c
	defb 0c9h,0c9h,0c9h,0c9h	; 9c40
	defb 0c9h,0c9h,0c9h,0c9h	; 9c44
	defb 0c9h,0c9h,0c9h,0c9h	; 9c48
	defb 0c9h,0c9h,0c9h,0c9h	; 9c4c
	defb 0c9h,0c9h,0c9h,0c9h	; 9c50
	defb 0c9h,0c9h,0c9h,0c9h	; 9c54
	defb 0c9h,0c9h,0c9h,0c9h	; 9c58
	defb 0c9h,0c9h,0c9h,0c9h	; 9c5c
	defb 0c9h,0c9h,0c9h,0c9h	; 9c60
	defb 0c9h,0c9h,0c9h,0c9h	; 9c64
	defb 0c9h,0c9h,0c9h,0c9h	; 9c68
	defb 0c9h,0c9h,0c9h,0c9h	; 9c6c
	defb 0c9h,0c9h,0c9h,0c9h	; 9c70
	defb 0c9h,0c9h,0c9h,0c9h	; 9c74
	defb 0c9h,0c9h,0c9h,0c9h	; 9c78
	defb 0c9h,0c9h,0c9h,0c9h	; 9c7c
	defb 0c9h,0c9h,0c9h,0c9h	; 9c80
	defb 0c9h,0c9h,0c9h,0c9h	; 9c84
	defb 0c9h,0c9h,0c9h,0c9h	; 9c88
	defb 0c9h,0c9h,0c9h,0c9h	; 9c8c
	defb 0c9h,0c9h,0c9h,0c9h	; 9c90
	defb 0c9h,0c9h,0c9h,0c9h	; 9c94
	defb 0c9h,0c9h,0c9h,0c9h	; 9c98
	defb 0c9h,0c9h,0c9h,0c9h	; 9c9c
	defb 0c9h,0c9h,0c9h,0c9h	; 9ca0
	defb 0c9h,0c9h,0c9h,0c9h	; 9ca4
	defb 0c9h,0c9h,0c9h,0c9h	; 9ca8
	defb 0c9h,0c9h,0c9h,0c9h	; 9cac
	defb 0c9h,0c9h,0c9h,0c9h	; 9cb0
	defb 0c9h,0c9h,0c9h,0c9h	; 9cb4
	defb 0c9h,0c9h,0c9h,0c9h	; 9cb8
	defb 0c9h,0c9h,0c9h,0c9h	; 9cbc
	defb 0c9h,0c9h,0c9h,0c9h	; 9cc0
	defb 0c9h,0c9h,0c9h,0c9h	; 9cc4
	defb 0c9h,0c9h,0c9h,0c9h	; 9cc8
	defb 0c9h,0c9h,0c9h,0c9h	; 9ccc
	defb 0c9h,0c9h,0c9h,0c9h	; 9cd0
	defb 0c9h,0c9h,0c9h,0c9h	; 9cd4
	defb 0c9h,0c9h,0c9h,0c9h	; 9cd8
	defb 0c9h,0c9h,0c9h,0c9h	; 9cdc
	defb 0c9h,0c9h,0c9h,0c9h	; 9ce0
	defb 0c9h,0c9h,0c9h,0c9h	; 9ce4
	defb 0c9h,0c9h,0c9h,0c9h	; 9ce8
	defb 0c9h,0c9h,0c9h,0c9h	; 9cec
	defb 0c9h,0c9h,0c9h,0c9h	; 9cf0
	defb 0c9h,0c9h,0c9h,0c9h	; 9cf4
	defb 0c9h,0c9h,0c9h,0c9h	; 9cf8
	defb 0c9h,0c9h,0c9h,0c9h	; 9cfc
	defb 0c9h,0c9h,0c9h,0c9h	; 9d00
	defb 0c9h,0c9h,0c9h,0c9h	; 9d04
	defb 0c9h,0c9h,0c9h,0c9h	; 9d08
	defb 0c9h,0c9h,0c9h,0c9h	; 9d0c
	defb 0c9h,0c9h,0c9h,0c9h	; 9d10
	defb 0c9h,0c9h,0c9h,0c9h	; 9d14
	defb 0c9h,0c9h,0c9h,0c9h	; 9d18
	defb 0c9h,0c9h,0c9h,0c9h	; 9d1c
	defb 0c9h,0c9h,0c9h,0c9h	; 9d20
	defb 0c9h,0c9h,0c9h,0c9h	; 9d24
	defb 0c9h,0c9h,0c9h,0c9h	; 9d28
	defb 0c9h,0c9h,0c9h,0c9h	; 9d2c
	defb 0c9h,0c9h,0c9h,0c9h	; 9d30
	defb 0c9h,0c9h,0c9h,0c9h	; 9d34
	defb 0c9h,0c9h,0c9h,0c9h	; 9d38
	defb 0c9h,0c9h,0c9h,0c9h	; 9d3c
	defb 0c9h,0c9h,0c9h,0c9h	; 9d40
	defb 0c9h,0c9h,0c9h,0c9h	; 9d44
	defb 0c9h,0c9h,0c9h,0c9h	; 9d48
	defb 0c9h,0c9h,0c9h,0c9h	; 9d4c
	defb 0c9h,0c9h,0c9h,0c9h	; 9d50
	defb 0c9h,0c9h,0c9h,0c9h	; 9d54
	defb 0c9h,0c9h,0c9h,0c9h	; 9d58
	defb 0c9h,0c9h,0c9h,0c9h	; 9d5c
	defb 0c9h,0c9h,0c9h,0c9h	; 9d60
	defb 0c9h,0c9h,0c9h,0c9h	; 9d64
	defb 0c9h,0c9h,0c9h,0c9h	; 9d68
	defb 0c9h,0c9h,0c9h,0c9h	; 9d6c
	defb 0c9h,0c9h,0c9h,0c9h	; 9d70
	defb 0c9h,0c9h,0c9h,0c9h	; 9d74
	defb 0c9h,0c9h,0c9h,0c9h	; 9d78
	defb 0c9h,0c9h,0c9h,0c9h	; 9d7c
	defb 0c9h,0c9h,0c9h,0c9h	; 9d80
	defb 0c9h,0c9h,0c9h,0c9h	; 9d84
	defb 0c9h,0c9h,0c9h,0c9h	; 9d88
	defb 0c9h,0c9h,0c9h,0c9h	; 9d8c
	defb 0c9h,0c9h,0c9h,0c9h	; 9d90
	defb 0c9h,0c9h,0c9h,0c9h	; 9d94
	defb 0c9h,0c9h,0c9h,0c9h	; 9d98
	defb 0c9h,0c9h,0c9h,0c9h	; 9d9c
	defb 0c9h,0c9h,0c9h,0c9h	; 9da0
	defb 0c9h,0c9h,0c9h,0c9h	; 9da4
	defb 0c9h,0c9h,0c9h,0c9h	; 9da8
	defb 0c9h,0c9h,0c9h,0c9h	; 9dac
	defb 0c9h,0c9h,0c9h,0c9h	; 9db0
	defb 0c9h,0c9h,0c9h,0c9h	; 9db4
	defb 0c9h,0c9h,0c9h,0c9h	; 9db8
	defb 0c9h,0c9h,0c9h,0c9h	; 9dbc
	defb 0c9h,0c9h,0c9h,0c9h	; 9dc0
	defb 0c9h,0c9h,0c9h,0c9h	; 9dc4
	defb 0c9h,0c9h,0c9h,0c9h	; 9dc8
	defb 0c9h,0c9h,0c9h,0c9h	; 9dcc
	defb 0c9h,0c9h,0c9h,0c9h	; 9dd0
	defb 0c9h,0c9h,0c9h,0c9h	; 9dd4
	defb 0c9h,0c9h,0c9h,0c9h	; 9dd8
	defb 0c9h,0c9h,0c9h,0c9h	; 9ddc
	defb 0c9h,0c9h,0c9h,0c9h	; 9de0
	defb 0c9h,0c9h,0c9h,0c9h	; 9de4
	defb 0c9h,0c9h,0c9h,0c9h	; 9de8
	defb 0c9h,0c9h,0c9h,0c9h	; 9dec
	defb 0c9h,0c9h,0c9h,0c9h	; 9df0
	defb 0c9h,0c9h,0c9h,0c9h	; 9df4
	defb 0c9h,0c9h,0c9h,0c9h	; 9df8
	defb 0c9h,0c9h,0c9h,0c9h	; 9dfc
	defb 0c9h,0c9h,0c9h,0c9h	; 9e00
	defb 0c9h,0c9h,0c9h,0c9h	; 9e04
	defb 0c9h,0c9h,0c9h,0c9h	; 9e08
	defb 0c9h,0c9h,0c9h,0c9h	; 9e0c
	defb 0c9h,0c9h,0c9h,0c9h	; 9e10
	defb 0c9h,0c9h,0c9h,0c9h	; 9e14
	defb 0c9h,0c9h,0c9h,0c9h	; 9e18
	defb 0c9h,0c9h,0c9h,0c9h	; 9e1c
	defb 0c9h,0c9h,0c9h,0c9h	; 9e20
	defb 0c9h,0c9h,0c9h,0c9h	; 9e24
	defb 0c9h,0c9h,0c9h,0c9h	; 9e28
	defb 0c9h,0c9h,0c9h,0c9h	; 9e2c
	defb 0c9h,0c9h,0c9h,0c9h	; 9e30
	defb 0c9h,0c9h,0c9h,0c9h	; 9e34
	defb 0c9h,0c9h,0c9h,0c9h	; 9e38
	defb 0c9h,0c9h,0c9h,0c9h	; 9e3c
	defb 0c9h,0c9h,0c9h,0c9h	; 9e40
	defb 0c9h,0c9h,0c9h,0c9h	; 9e44
	defb 0c9h,0c9h,0c9h,0c9h	; 9e48
	defb 0c9h,0c9h,0c9h,0c9h	; 9e4c
	defb 0c9h,0c9h,0c9h,0c9h	; 9e50
	defb 0c9h,0c9h,0c9h,0c9h	; 9e54
	defb 0c9h,0c9h,0c9h,0c9h	; 9e58
	defb 0c9h,0c9h,0c9h,0c9h	; 9e5c
	defb 0c9h,0c9h,0c9h,0c9h	; 9e60
	defb 0c9h,0c9h,0c9h,0c9h	; 9e64
	defb 0c9h,0c9h,0c9h,0c9h	; 9e68
	defb 0c9h,0c9h,0c9h,0c9h	; 9e6c
	defb 0c9h,0c9h,0c9h,0c9h	; 9e70
	defb 0c9h,0c9h,0c9h,0c9h	; 9e74
	defb 0c9h,0c9h,0c9h,0c9h	; 9e78
	defb 0c9h,0c9h,0c9h,0c9h	; 9e7c
	defb 0c9h,0c9h,0c9h,0c9h	; 9e80
	defb 0c9h,0c9h,0c9h,0c9h	; 9e84
	defb 0c9h,0c9h,0c9h,0c9h	; 9e88
	defb 0c9h,0c9h,0c9h,0c9h	; 9e8c
	defb 0c9h,0c9h,0c9h,0c9h	; 9e90
	defb 0c9h,0c9h,0c9h,0c9h	; 9e94
	defb 0c9h,0c9h,0c9h,0c9h	; 9e98
	defb 0c9h,0c9h,0c9h,0c9h	; 9e9c
	defb 0c9h,0c9h,0c9h,0c9h	; 9ea0
	defb 0c9h,0c9h,0c9h,0c9h	; 9ea4
	defb 0c9h,0c9h,0c9h,0c9h	; 9ea8
	defb 0c9h,0c9h,0c9h,0c9h	; 9eac
	defb 0c9h,0c9h,0c9h,0c9h	; 9eb0
	defb 0c9h,0c9h,0c9h,0c9h	; 9eb4
	defb 0c9h,0c9h,0c9h,0c9h	; 9eb8
	defb 0c9h,0c9h,0c9h,0c9h	; 9ebc
	defb 0c9h,0c9h,0c9h,0c9h	; 9ec0
	defb 0c9h,0c9h,0c9h,0c9h	; 9ec4
	defb 0c9h,0c9h,0c9h,0c9h	; 9ec8
	defb 0c9h,0c9h,0c9h,0c9h	; 9ecc
	defb 0c9h,0c9h,0c9h,0c9h	; 9ed0
	defb 0c9h,0c9h,0c9h,0c9h	; 9ed4
	defb 0c9h,0c9h,0c9h,0c9h	; 9ed8
	defb 0c9h,0c9h,0c9h,0c9h	; 9edc
	defb 0c9h,0c9h,0c9h,0c9h	; 9ee0
	defb 0c9h,0c9h,0c9h,0c9h	; 9ee4
	defb 0c9h,0c9h,0c9h,0c9h	; 9ee8
	defb 0c9h,0c9h,0c9h,0c9h	; 9eec
	defb 0c9h,0c9h,0c9h,0c9h	; 9ef0
	defb 0c9h,0c9h,0c9h,0c9h	; 9ef4
	defb 0c9h,0c9h,0c9h,0c9h	; 9ef8
	defb 0c9h,0c9h,0c9h,0c9h	; 9efc
	defb 0c9h,0c9h,0c9h,0c9h	; 9f00
	defb 0c9h,0c9h,0c9h,0c9h	; 9f04
	defb 0c9h,0c9h,0c9h,0c9h	; 9f08
	defb 0c9h,0c9h,0c9h,0c9h	; 9f0c
	defb 0c9h,0c9h,0c9h,0c9h	; 9f10
	defb 0c9h,0c9h,0c9h,0c9h	; 9f14
	defb 0c9h,0c9h,0c9h,0c9h	; 9f18
	defb 0c9h,0c9h,0c9h,0c9h	; 9f1c
	defb 0c9h,0c9h,0c9h,0c9h	; 9f20
	defb 0c9h,0c9h,0c9h,0c9h	; 9f24
	defb 0c9h,0c9h,0c9h,0c9h	; 9f28
	defb 0c9h,0c9h,0c9h,0c9h	; 9f2c
	defb 0c9h,0c9h,0c9h,0c9h	; 9f30
	defb 0c9h,0c9h,0c9h,0c9h	; 9f34
	defb 0c9h,0c9h,0c9h,0c9h	; 9f38
	defb 0c9h,0c9h,0c9h,0c9h	; 9f3c
	defb 0c9h,0c9h,0c9h,0c9h	; 9f40
	defb 0c9h,0c9h,0c9h,0c9h	; 9f44
	defb 0c9h,0c9h,0c9h,0c9h	; 9f48
	defb 0c9h,0c9h,0c9h,0c9h	; 9f4c
	defb 0c9h,0c9h,0c9h,0c9h	; 9f50
	defb 0c9h,0c9h,0c9h,0c9h	; 9f54
	defb 0c9h,0c9h,0c9h,0c9h	; 9f58
	defb 0c9h,0c9h,0c9h,0c9h	; 9f5c
	defb 0c9h,0c9h,0c9h,0c9h	; 9f60
	defb 0c9h,0c9h,0c9h,0c9h	; 9f64
	defb 0c9h,0c9h,0c9h,0c9h	; 9f68
	defb 0c9h,0c9h,0c9h,0c9h	; 9f6c
	defb 0c9h,0c9h,0c9h,0c9h	; 9f70
	defb 0c9h,0c9h,0c9h,0c9h	; 9f74
	defb 0c9h,0c9h,0c9h,0c9h	; 9f78
	defb 0c9h,0c9h,0c9h,0c9h	; 9f7c
	defb 0c9h,0c9h,0c9h,0c9h	; 9f80
	defb 0c9h,0c9h,0c9h,0c9h	; 9f84
	defb 0c9h,0c9h,0c9h,0c9h	; 9f88
	defb 0c9h,0c9h,0c9h,0c9h	; 9f8c
	defb 0c9h,0c9h,0c9h,0c9h	; 9f90
	defb 0c9h,0c9h,0c9h,0c9h	; 9f94
	defb 0c9h,0c9h,0c9h,0c9h	; 9f98
	defb 0c9h,0c9h,0c9h,0c9h	; 9f9c
	defb 0c9h,0c9h,0c9h,0c9h	; 9fa0
	defb 0c9h,0c9h,0c9h,0c9h	; 9fa4
	defb 0c9h,0c9h,0c9h,0c9h	; 9fa8
	defb 0c9h,0c9h,0c9h,0c9h	; 9fac
	defb 0c9h,0c9h,0c9h,0c9h	; 9fb0
	defb 0c9h,0c9h,0c9h,0c9h	; 9fb4
	defb 0c9h,0c9h,0c9h,0c9h	; 9fb8
	defb 0c9h,0c9h,0c9h,0c9h	; 9fbc
	defb 0c9h,0c9h,0c9h,0c9h	; 9fc0
	defb 0c9h,0c9h,0c9h,0c9h	; 9fc4
	defb 0c9h,0c9h,0c9h,0c9h	; 9fc8
	defb 0c9h,0c9h,0c9h,0c9h	; 9fcc
	defb 0c9h,0c9h,0c9h,0c9h	; 9fd0
	defb 0c9h,0c9h,0c9h,0c9h	; 9fd4
	defb 0c9h,0c9h,0c9h,0c9h	; 9fd8
	defb 0c9h,0c9h,0c9h,0c9h	; 9fdc
	defb 0c9h,0c9h,0c9h,0c9h	; 9fe0
	defb 0c9h,0c9h,0c9h,0c9h	; 9fe4
	defb 0c9h,0c9h,0c9h,0c9h	; 9fe8
	defb 0c9h,0c9h,0c9h,0c9h	; 9fec
	defb 0c9h,0c9h,0c9h,0c9h	; 9ff0
	defb 0c9h,0c9h,0c9h,0c9h	; 9ff4
	defb 0c9h,0c9h,0c9h,0c9h	; 9ff8
	defb 0c9h,0c9h,0c9h,0c9h	; 9ffc

; ----------------------------------------------------------------------
; DATOS mapa: la casa: 163 filas de 49 bloques; cada habitacion son 6 x 6
;   0xa000..0xbf33  (7987 bytes)
DATA_mapa:
	defb 001h,002h,002h,028h,002h,002h,001h,047h,047h,047h,047h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,047h,04bh,001h,04bh,04bh,028h,002h,002h,001h,002h,002h,002h,002h,002h,001h	; a000  ...(...GGGG.......................GK.KK(.........
	defb 049h,04ah,00eh,029h,00eh,00eh,003h,048h,048h,048h,048h,00fh,003h,00fh,033h,00fh,00fh,00fh,003h,00eh,00fh,00fh,00fh,00eh,003h,00fh,00eh,00fh,00eh,00fh,003h,05fh,00eh,062h,048h,04ch,003h,04ch,04ch,0a3h,00eh,00fh,003h,01eh,01eh,0ach,0ach,01eh,01eh	; a031  IJ.)...HHHH...3................_.bHL.LL..........
	defb 049h,04ah,05fh,00eh,062h,00eh,003h,00eh,00eh,05bh,05bh,00eh,003h,039h,0a5h,03ah,00eh,00fh,003h,00fh,00fh,0a4h,00fh,00fh,003h,00eh,00fh,0a4h,00fh,00eh,003h,060h,041h,063h,00fh,00eh,003h,00eh,00fh,00eh,00fh,00eh,003h,01eh,0ach,018h,019h,0ach,01eh	; a062  IJ_.b....[[..9.:...............`Ac...............
	defb 049h,04ah,060h,041h,063h,00eh,005h,00fh,00eh,05ah,05ah,00fh,005h,039h,0a5h,03ah,013h,00fh,003h,00eh,00eh,00fh,00fh,00eh,003h,00fh,00eh,00fh,00eh,00fh,003h,061h,00fh,064h,00fh,00eh,005h,00eh,00eh,00fh,05bh,00eh,003h,0ach,022h,011h,011h,020h,0ach	; a093  IJ`Ac....ZZ..9.:...............a.d......[...".. .
	defb 003h,00eh,061h,00eh,064h,046h,045h,00eh,00eh,05ch,05ch,00eh,003h,039h,0a5h,03ah,00eh,00fh,003h,00eh,00eh,00fh,00eh,00eh,003h,00eh,00fh,00eh,00fh,00eh,049h,04ah,00fh,00fh,00fh,00eh,003h,00eh,00eh,05eh,05ah,05dh,003h,01fh,011h,011h,015h,011h,027h	; a0c4  ..a.dFE..\\..9.:..............IJ.......^Z]......'
	defb 003h,00eh,00eh,00eh,00eh,046h,045h,00fh,00eh,00fh,00eh,00fh,003h,00fh,034h,00fh,00fh,00fh,003h,00eh,00eh,00fh,00eh,00eh,003h,00fh,00eh,00fh,00eh,00fh,049h,04ah,00eh,00eh,00eh,00eh,003h,02fh,030h,00eh,05ch,00fh,003h,01fh,011h,011h,011h,011h,027h	; a0f5  .....FE.......4...............IJ...../0.\.......'
	defb 001h,002h,002h,004h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,028h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,00bh,047h,002h,001h,002h,002h,004h,002h,002h,001h,002h,002h,004h,002h,002h,001h,01fh,06ch,011h,011h,01ah,01eh	; a126  ...............(............G...............l....
	defb 003h,0a4h,00eh,00fh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00fh,00fh,029h,0aeh,00fh,003h,02ah,02ah,00eh,00eh,046h,045h,02ah,013h,003h,048h,00eh,003h,00eh,00fh,00eh,00fh,046h,045h,00eh,00eh,00eh,00eh,00eh,003h,01fh,011h,011h,011h,027h,01eh	; a157  ...............)...**..FE*..H......FE..........'.
	defb 003h,02dh,00fh,00fh,00fh,00eh,003h,065h,066h,067h,00fh,00eh,003h,00fh,00fh,00fh,00fh,00fh,003h,00fh,00eh,00fh,00fh,046h,045h,00eh,00eh,003h,00eh,046h,045h,00eh,065h,066h,067h,046h,045h,00eh,095h,096h,097h,00eh,003h,01fh,011h,015h,011h,027h,01eh	; a188  .-.....efg.............FE....FE.efgFE..........'.
	defb 003h,02dh,00fh,00fh,00fh,046h,045h,00eh,042h,00eh,040h,00fh,003h,00fh,00fh,00fh,00fh,00fh,005h,00fh,043h,00fh,00fh,00eh,005h,00fh,00fh,003h,00eh,00eh,005h,00eh,00eh,042h,00eh,046h,045h,098h,094h,094h,094h,099h,003h,022h,011h,011h,011h,027h,01eh	; a1b9  .-...FE.B.@.........C............B.FE......"...'.
	defb 003h,02fh,030h,00fh,00fh,046h,045h,068h,069h,06ah,00fh,00eh,003h,00fh,00fh,00fh,00fh,00fh,003h,00eh,044h,00fh,00fh,00eh,003h,00fh,00fh,003h,00eh,00eh,049h,04ah,068h,069h,06ah,046h,045h,09ch,094h,094h,094h,09dh,003h,083h,08fh,011h,011h,027h,01eh	; a1ea  ./0..FEhij..........D.........IJhijFE..........'.
	defb 003h,02fh,030h,00fh,00eh,00eh,003h,00eh,00eh,00fh,00eh,00eh,003h,00fh,00fh,00fh,00fh,00fh,003h,00eh,00eh,00eh,04eh,04eh,003h,00fh,00fh,003h,00eh,00eh,049h,04ah,00fh,00eh,00fh,00eh,003h,00eh,09eh,09fh,0a0h,00eh,003h,01ch,011h,011h,011h,027h,01eh	; a21b  ./0...................NN......IJ...............'.
	defb 001h,002h,002h,004h,002h,002h,001h,002h,002h,00ch,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,004h,04dh,04dh,001h,002h,028h,00ah,047h,047h,001h,002h,002h,002h,002h,002h,001h,002h,002h,004h,028h,002h,001h,01fh,011h,015h,011h,027h,01eh	; a24c  ......................MM..(.GG..........(......'.
	defb 003h,00fh,00fh,00fh,00fh,00fh,003h,00fh,00eh,00eh,00eh,0aeh,003h,00eh,00eh,00eh,00fh,00fh,003h,00fh,00fh,00eh,00fh,00fh,003h,00fh,029h,00fh,048h,048h,003h,0a1h,00fh,00eh,00eh,00eh,003h,00fh,00eh,00fh,029h,00fh,003h,01fh,011h,011h,011h,027h,01eh	; a27d  ..........................).HH..........)......'.
	defb 003h,00fh,00eh,037h,00eh,00fh,003h,00eh,00eh,00fh,00eh,00eh,003h,00eh,033h,00eh,00fh,00fh,003h,00fh,00fh,00eh,00fh,00fh,003h,00fh,00fh,00fh,042h,00eh,003h,00fh,00fh,00fh,00fh,00fh,003h,00eh,037h,037h,037h,00eh,003h,01fh,06ch,011h,011h,020h,0ach	; a2ae  ...7..........3.............B.........777...l.. .
	defb 003h,00fh,03eh,03ch,03fh,00fh,003h,00eh,00fh,00fh,00fh,00eh,0b5h,039h,0a5h,03ah,00eh,013h,003h,00eh,00eh,00eh,00eh,00eh,005h,00fh,00fh,068h,069h,06ah,003h,00fh,00fh,00fh,00fh,00fh,0b8h,00fh,03ch,03ch,03ch,00fh,003h,01fh,011h,011h,011h,011h,020h	; a2df  ..><?........9.:...........hij........<<<....... 
	defb 003h,00fh,00eh,038h,00eh,00fh,003h,00eh,00eh,00fh,00eh,00eh,003h,00eh,034h,00fh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,049h,04ah,00eh,00fh,00fh,00fh,003h,00fh,00fh,00fh,00fh,00fh,003h,00eh,038h,038h,038h,00eh,003h,01fh,011h,015h,011h,090h,083h	; a310  ...8..........4.........IJ............888........
	defb 003h,00fh,00fh,00fh,00fh,00fh,003h,00eh,00eh,00eh,00eh,00fh,003h,00fh,00fh,00fh,00fh,00fh,003h,00eh,00eh,00eh,00eh,00eh,049h,04ah,00eh,00fh,00fh,00fh,003h,00fh,00fh,00fh,00fh,00fh,003h,00fh,00eh,00eh,00eh,00eh,003h,01fh,011h,011h,011h,011h,01ah	; a341  ........................IJ.......................
	defb 001h,002h,028h,004h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,007h,002h,002h,001h,002h,002h,0b3h,002h,002h,001h,002h,002h,004h,047h,047h,001h,01fh,011h,011h,011h,011h,027h	; a372  ..(.....................................GG......'
	defb 003h,00fh,029h,00eh,00eh,046h,045h,00eh,00eh,00eh,00eh,00eh,003h,010h,010h,010h,010h,010h,003h,010h,010h,010h,010h,010h,003h,010h,010h,010h,010h,010h,003h,00eh,00eh,00eh,00eh,00eh,003h,00fh,00fh,00eh,048h,048h,003h,0aah,0a9h,076h,011h,07bh,0abh	; a3a3  ..)..FE.................................HH...v.{.
	defb 003h,00eh,05fh,00eh,062h,046h,045h,00eh,00eh,00eh,00eh,00eh,003h,010h,010h,010h,010h,010h,003h,010h,010h,010h,010h,010h,003h,010h,010h,010h,010h,010h,003h,00eh,00eh,00eh,00eh,00eh,003h,05fh,00fh,062h,00eh,00eh,003h,082h,082h,077h,079h,07ch,082h	; a3d4  .._.bFE.............................._.b.....wy|.
	defb 003h,00fh,060h,041h,063h,00eh,005h,00eh,00eh,00eh,00eh,00eh,009h,010h,010h,010h,010h,010h,003h,010h,010h,010h,010h,010h,003h,010h,010h,010h,010h,010h,003h,00eh,00eh,00eh,00eh,00eh,003h,060h,041h,063h,00fh,00fh,003h,01ch,011h,078h,07ah,07dh,01ah	; a405  ..`Ac................................`Ac.....xz}.
	defb 003h,00eh,061h,00fh,064h,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,010h,010h,010h,010h,010h,003h,010h,010h,010h,010h,010h,003h,010h,010h,010h,010h,010h,003h,00eh,00eh,013h,00eh,00eh,003h,061h,00fh,064h,014h,031h,003h,01eh,01ch,011h,011h,011h,027h	; a436  ..a.d................................a.d.1......'
	defb 003h,00fh,04eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,010h,010h,010h,010h,010h,003h,010h,010h,010h,010h,010h,003h,010h,010h,010h,010h,010h,003h,00eh,00eh,00eh,00eh,00eh,003h,0aeh,00fh,00eh,014h,031h,003h,01eh,01fh,011h,015h,011h,027h	; a467  ..N......................................1......'
	defb 001h,002h,04dh,002h,002h,002h,001h,002h,002h,028h,002h,002h,001h,047h,047h,047h,047h,047h,001h,002h,002h,006h,002h,002h,001h,04bh,04bh,047h,04bh,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,01eh,01fh,011h,011h,011h,027h	; a498  ..M......(...GGGGG.......KKGK...................'
	defb 003h,0b0h,0b0h,0b0h,0b0h,0b0h,003h,00eh,00eh,029h,00eh,00eh,003h,048h,048h,048h,048h,048h,003h,00eh,00eh,00eh,00eh,00eh,003h,04ch,04ch,048h,04ch,0aeh,003h,00eh,00eh,00eh,00eh,00eh,003h,00fh,00fh,00fh,00fh,0a1h,003h,01eh,01fh,011h,011h,011h,027h	; a4c9  .........)...HHHHH.......LLHL...................'
	defb 003h,0b0h,0b0h,0b0h,0b0h,0b0h,003h,00eh,00fh,033h,00fh,00eh,003h,00eh,05fh,00eh,062h,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,05bh,00eh,00fh,003h,00eh,00eh,013h,00eh,00eh,003h,00fh,00fh,00fh,00fh,00fh,003h,0ach,022h,011h,06ch,011h,027h	; a4fa  .........3...._.b..........[................".l.'
	defb 003h,0b0h,0b0h,0b0h,0b0h,0b0h,005h,00eh,039h,0a5h,03ah,00eh,005h,00eh,060h,041h,063h,00eh,005h,00eh,00eh,00eh,00eh,00eh,005h,00eh,05eh,059h,05dh,00fh,003h,00eh,00eh,00fh,00eh,00eh,003h,00fh,00fh,00fh,00fh,00fh,003h,01eh,01ch,011h,011h,011h,027h	; a52b  ........9.:...`Ac.........^Y]...................'
	defb 003h,0b0h,0b0h,0b0h,0b0h,0b0h,003h,00eh,00fh,034h,00fh,046h,045h,00eh,061h,00eh,064h,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,02fh,030h,05ch,00fh,00fh,003h,00eh,00eh,00fh,00eh,00eh,003h,00fh,00fh,00fh,00fh,00fh,003h,01eh,01eh,01ch,011h,011h,027h	; a55c  .........4.FE.a.d......../0\....................'
	defb 003h,0b0h,0b0h,0b0h,0b0h,0b0h,003h,00eh,00eh,00eh,00eh,046h,045h,00fh,00fh,00fh,00fh,00fh,003h,00eh,00eh,00eh,00eh,00eh,003h,02fh,030h,00fh,00fh,00fh,003h,00eh,00eh,00fh,00eh,00eh,003h,00fh,00fh,00fh,00fh,00fh,003h,01eh,01eh,01eh,01ch,011h,027h	; a58d  ...........FE............/0.....................'
	defb 001h,0afh,002h,004h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,00bh,002h,002h,001h,002h,002h,028h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,0b2h,002h,002h,001h,002h,002h,004h,002h,002h,001h,01eh,01eh,01eh,01eh,01bh,01eh	; a5be  .....................(...........................
	defb 003h,00eh,095h,096h,097h,00eh,003h,00fh,00fh,05bh,00fh,00fh,003h,013h,00eh,003h,00eh,00eh,049h,04ah,00eh,029h,00fh,00fh,003h,00eh,00eh,00fh,00eh,00eh,003h,00eh,00eh,00fh,00fh,0aeh,049h,04ah,00eh,00eh,00eh,00eh,003h,01eh,01eh,0ach,0ach,01eh,01eh	; a5ef  .........[........IJ.)..............IJ...........
	defb 003h,098h,094h,094h,094h,099h,003h,00eh,05eh,05ah,05dh,00eh,003h,00eh,00fh,003h,00fh,00eh,049h,04ah,00eh,00eh,05bh,00eh,003h,00fh,039h,05ah,03ah,00fh,003h,00eh,00eh,00fh,00fh,00fh,049h,04ah,00fh,037h,00fh,00fh,003h,01eh,0ach,018h,019h,0ach,01eh	; a620  ........^Z].......IJ..[...9Z:.......IJ.7.........
	defb 003h,09ah,094h,094h,094h,099h,005h,00eh,00eh,05ch,00eh,00eh,005h,00eh,00fh,003h,00fh,00eh,005h,00eh,00eh,05eh,05ah,05dh,005h,00fh,039h,05ah,03ah,00fh,00dh,00eh,00eh,00fh,00fh,00fh,003h,00eh,03eh,03ch,03fh,055h,056h,01eh,026h,011h,011h,020h,0ach	; a651  .........\...........^Z]..9Z:.........><?UV.&.. .
	defb 003h,09ch,094h,094h,094h,09dh,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00fh,003h,00fh,00eh,003h,00fh,00fh,00eh,05ch,00eh,003h,00fh,039h,05ah,03ah,00fh,003h,00eh,00eh,00fh,00fh,00fh,003h,00eh,00fh,038h,00fh,055h,056h,01eh,026h,011h,011h,01ah,01eh	; a682  ......................\...9Z:..........8.UV.&....
	defb 003h,00eh,09eh,09fh,0a0h,00eh,003h,00fh,00fh,02bh,02bh,00fh,003h,00eh,00eh,003h,00eh,00eh,003h,00fh,00fh,00eh,00eh,00eh,003h,00eh,00eh,00fh,00eh,00eh,003h,00fh,00fh,00fh,00fh,00fh,003h,00eh,00eh,04fh,04fh,051h,053h,01eh,01eh,01ch,011h,027h,01eh	; a6b3  .........++............................OOQS....'.
	defb 001h,047h,047h,047h,002h,002h,001h,002h,002h,002h,002h,002h,001h,04bh,04bh,00ah,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,050h,052h,052h,054h,01eh,01eh,026h,011h,027h,01eh	; a6e4  .GGG.........KK........................PRRT..&.'.
	defb 003h,048h,048h,048h,00eh,013h,003h,02eh,00eh,00eh,00eh,00eh,003h,04ch,04ch,00eh,02ah,046h,045h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,033h,00eh,00eh,003h,01eh,01eh,026h,011h,027h,01eh	; a715  .HHH.........LL.*FE....................3.....&.'.
	defb 003h,00fh,05fh,00eh,062h,00fh,003h,02dh,00fh,00eh,00fh,0a1h,003h,00eh,00eh,013h,00eh,046h,045h,00eh,00eh,0a4h,00eh,00eh,003h,00eh,00eh,0a4h,00eh,00eh,003h,00eh,095h,096h,097h,00eh,003h,00fh,039h,0a5h,03ah,00fh,003h,01eh,01eh,026h,011h,020h,0ach	; a746  .._.b..-.........FE...................9.:....&. .
	defb 003h,00fh,060h,041h,063h,00fh,003h,00eh,05eh,05ah,05dh,00eh,003h,00eh,00eh,00fh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,098h,094h,094h,094h,099h,005h,00fh,039h,0a5h,03ah,00fh,003h,01eh,01eh,026h,011h,011h,027h	; a777  ..`Ac...^Z]...........................9.:....&..'
	defb 049h,04ah,061h,00fh,064h,046h,045h,00eh,00fh,00eh,00fh,00eh,003h,05eh,05ah,05dh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,09ch,094h,094h,094h,09dh,003h,00fh,039h,0a5h,03ah,00fh,003h,0ach,0ach,022h,011h,011h,027h	; a7a8  IJa.dFE......^Z]......................9.:...."..'
	defb 049h,04ah,00eh,00fh,00eh,046h,045h,00fh,00eh,00eh,014h,031h,003h,00eh,00eh,00eh,014h,031h,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,09eh,09fh,0a0h,00eh,003h,00eh,00eh,034h,00eh,00eh,003h,0ach,022h,011h,011h,015h,027h	; a7d9  IJ...FE....1.....1.....................4...."...'
	defb 001h,002h,002h,004h,002h,002h,001h,04bh,002h,0b3h,002h,002h,001h,002h,002h,0b2h,002h,002h,001h,047h,047h,028h,047h,047h,001h,002h,002h,002h,002h,002h,001h,002h,002h,004h,002h,002h,001h,002h,002h,004h,002h,002h,001h,026h,011h,015h,011h,01ah,01eh	; a80a  .......K...........GG(GG...................&.....
	defb 049h,04ah,00eh,00fh,00eh,00fh,003h,04ch,065h,066h,067h,046h,045h,00eh,00eh,00fh,00eh,046h,045h,048h,048h,029h,048h,048h,003h,00fh,00fh,037h,00fh,00fh,003h,00eh,037h,00eh,00fh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,01fh,011h,011h,011h,027h,01eh	; a83b  IJ.....LefgFE....FEHH)HH...7....7..............'.
	defb 049h,04ah,05eh,05ah,05dh,00fh,003h,00eh,00eh,042h,00eh,046h,045h,00eh,05fh,00eh,062h,046h,045h,00fh,065h,066h,067h,00eh,003h,00eh,039h,03ch,03ah,00eh,003h,03eh,03dh,03fh,00fh,00eh,003h,00eh,00fh,00fh,00fh,00eh,003h,01fh,011h,011h,011h,027h,01eh	; a86c  IJ^Z]....B.FE._.bFE.efg...9<:..>=?.............'.
	defb 003h,00eh,00eh,00eh,00eh,00eh,003h,00fh,068h,069h,06ah,00fh,003h,00eh,060h,041h,063h,00eh,005h,00fh,00eh,042h,00eh,00eh,005h,00eh,039h,03ch,03ah,00fh,005h,00eh,038h,00fh,00fh,00fh,003h,00eh,00eh,00eh,00eh,00eh,003h,01fh,011h,015h,011h,027h,01eh	; a89d  ........hij...`Ac....B....9<:...8..............'.
	defb 003h,00fh,05eh,05ah,05dh,00eh,003h,00eh,05eh,05ah,05dh,00eh,003h,00fh,061h,00eh,064h,00fh,003h,00fh,068h,069h,06ah,00fh,003h,00eh,039h,03ch,03ah,00fh,003h,00fh,00fh,00fh,00fh,055h,056h,00eh,00eh,00eh,00eh,00eh,003h,01fh,011h,011h,011h,027h,01eh	; a8ce  ..^Z]...^Z]...a.d...hij...9<:......UV..........'.
	defb 003h,00fh,00eh,00fh,00eh,00fh,003h,00eh,00eh,00fh,00eh,00eh,003h,00fh,00eh,00eh,02bh,00fh,003h,00fh,00fh,00fh,00fh,00fh,003h,00fh,00fh,038h,00fh,00fh,003h,00eh,00eh,04fh,04fh,051h,053h,00eh,00eh,00eh,00eh,00eh,003h,01fh,015h,011h,011h,027h,01eh	; a8ff  ................+..........8.....OOQS..........'.
	defb 001h,002h,002h,004h,002h,002h,001h,002h,002h,004h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,004h,002h,002h,001h,04bh,04bh,004h,002h,002h,001h,002h,002h,050h,050h,052h,054h,04bh,04bh,004h,04bh,04bh,001h,01fh,011h,011h,011h,020h,0ach	; a930  .........................KK......PPRTKK.KK..... .
	defb 003h,00fh,00eh,00eh,00eh,046h,045h,00eh,00fh,00eh,00fh,046h,045h,02ah,02ah,0aeh,00eh,046h,045h,00eh,00eh,00eh,05bh,00eh,003h,04ch,04ch,00eh,02ah,02ah,003h,00eh,05bh,05bh,00eh,00eh,003h,04ch,04ch,00fh,04ch,04ch,003h,01fh,011h,015h,011h,011h,027h	; a961  .....FE....FE**..FE...[..LL.**..[[...LL.LL......'
	defb 003h,00eh,033h,00fh,00eh,046h,045h,00eh,05fh,00fh,062h,046h,045h,00eh,00fh,00eh,00eh,046h,045h,00eh,05bh,05eh,0a6h,05dh,003h,00eh,00fh,00fh,00fh,00eh,003h,05eh,05ah,05ah,05dh,00eh,003h,00eh,043h,00fh,043h,046h,045h,01fh,011h,011h,011h,011h,027h	; a992  ..3..FE._.bFE....FE.[^.].......^ZZ]...C.CFE.....'
	defb 003h,039h,0a5h,03ah,00eh,00fh,005h,00eh,060h,041h,063h,00eh,005h,00eh,00eh,00fh,00eh,00eh,003h,05eh,0a6h,05dh,05ch,00eh,005h,00eh,00fh,00fh,00fh,046h,045h,00fh,05ch,05ch,00fh,00fh,005h,00eh,044h,00fh,044h,046h,045h,01fh,011h,08eh,091h,011h,027h	; a9c3  .9.:....`Ac........^.]\......FE.\\....D.DFE.....'
	defb 003h,00eh,034h,00eh,00eh,046h,045h,00fh,061h,00fh,064h,00fh,003h,00eh,00fh,00eh,014h,031h,003h,00eh,05ch,00eh,00eh,046h,045h,02fh,030h,00fh,00fh,046h,045h,00fh,00eh,042h,00fh,046h,045h,00fh,043h,00eh,043h,00fh,003h,01fh,011h,011h,011h,011h,027h	; a9f4  ..4..FE.a.d......1..\..FE/0..FE..B.FE.C.C.......'
	defb 003h,00eh,00fh,00eh,00eh,046h,045h,00eh,00fh,00eh,00fh,00eh,003h,00eh,00eh,00fh,014h,031h,003h,00eh,00eh,02bh,02bh,046h,045h,02fh,030h,00eh,00eh,0a1h,003h,00fh,068h,069h,06ah,046h,045h,00fh,044h,00eh,044h,00fh,003h,01fh,011h,011h,011h,011h,027h	; aa25  .....FE..........1...++FE/0.....hijFE.D.D.......'
	defb 001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,007h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,04bh,04bh,004h,002h,002h,001h,002h,002h,002h,002h,002h,001h,0aah,0a9h,076h,011h,07bh,0abh	; aa56  ...............................KK............v.{.
	defb 003h,00eh,00eh,00eh,00eh,00eh,003h,00fh,00eh,05bh,00eh,00fh,003h,010h,010h,010h,010h,010h,003h,00eh,00eh,00eh,00eh,00eh,003h,010h,010h,010h,010h,010h,003h,04ch,04ch,00fh,00eh,00eh,003h,01eh,01eh,0ach,0ach,01eh,01eh,082h,082h,077h,079h,07ch,082h	; aa87  .........[.....................LL............wy|.
	defb 003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,05eh,05ah,05dh,00eh,003h,010h,010h,010h,010h,010h,003h,00eh,00eh,0a4h,00eh,00eh,003h,010h,010h,010h,010h,010h,003h,00eh,039h,05ah,03ah,00fh,003h,01eh,0ach,018h,019h,0ach,01eh,01ch,011h,078h,07ah,07dh,01ah	; aab8  ........^Z].....................9Z:..........xz}.
	defb 003h,00eh,00eh,00eh,00eh,00eh,005h,00eh,00fh,05ch,00eh,046h,045h,010h,010h,010h,010h,010h,003h,00eh,00eh,00eh,00eh,00eh,003h,010h,010h,010h,010h,010h,008h,037h,037h,037h,00fh,00fh,003h,0ach,022h,06dh,06dh,020h,0ach,01eh,01ch,011h,011h,011h,01dh	; aae9  .........\.FE..................777...."mm .......
	defb 003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,046h,045h,010h,010h,010h,010h,010h,003h,00eh,00eh,00eh,00eh,00eh,003h,010h,010h,010h,010h,010h,003h,03dh,03ch,03dh,03ah,00eh,003h,01fh,06dh,06dh,06dh,06dh,01dh,01eh,026h,011h,015h,011h,01dh	; ab1a  ...........FE..................=<=:...mmmm..&....
	defb 003h,00eh,00eh,00eh,00eh,00eh,003h,02fh,030h,00eh,00fh,046h,045h,010h,010h,010h,010h,010h,003h,00eh,00eh,00eh,00eh,00eh,003h,010h,010h,010h,010h,010h,003h,038h,038h,038h,00fh,0aeh,003h,01fh,06dh,06dh,06dh,06dh,01dh,01eh,026h,011h,011h,011h,01dh	; ab4b  ......./0..FE..................888....mmmm..&....
	defb 001h,002h,002h,004h,002h,002h,001h,002h,047h,004h,04bh,04bh,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,047h,047h,002h,002h,002h,001h,01eh,01ch,06dh,011h,06dh,01dh,0ach,022h,011h,08eh,091h,01dh	; ab7c  ........G.KK...................GG......m.m.."....
	defb 049h,04ah,065h,066h,067h,00eh,003h,00eh,048h,00eh,04ch,04ch,003h,00eh,00fh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,048h,048h,00eh,00eh,00eh,003h,01eh,01fh,011h,011h,01ah,01eh,026h,011h,011h,011h,011h,01dh	; abad  IJefg...H.LL...................HH..........&.....
	defb 049h,04ah,00eh,042h,00eh,046h,045h,00eh,00fh,037h,00eh,00fh,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,095h,096h,097h,00eh,003h,0aeh,00eh,00eh,00eh,00eh,003h,05fh,00fh,062h,00fh,00eh,003h,01eh,022h,011h,011h,027h,01eh,0aah,0a9h,076h,011h,07bh,0abh	; abde  IJ.B.FE..7....................._.b...."..'...v.{.
	defb 049h,04ah,00fh,00fh,00fh,00eh,005h,00fh,03eh,03dh,03fh,00fh,00dh,00eh,00fh,00eh,00fh,00eh,003h,098h,094h,094h,094h,099h,005h,00eh,00eh,00eh,00eh,00eh,005h,060h,041h,063h,00eh,00eh,003h,026h,011h,011h,011h,027h,01eh,082h,082h,077h,079h,07ch,082h	; ac0f  IJ......>=?....................`Ac...&...'...wy|.
	defb 049h,04ah,00eh,042h,00eh,046h,045h,00eh,00eh,038h,00eh,00fh,003h,00eh,00eh,00eh,00eh,00eh,003h,09ch,094h,094h,094h,09dh,003h,00eh,00eh,00eh,00eh,00eh,003h,061h,00fh,064h,00fh,00eh,003h,026h,011h,011h,011h,020h,01eh,01ch,011h,078h,07ah,07dh,01ah	; ac40  IJ.B.FE..8.....................a.d...&... ...xz}.
	defb 049h,04ah,068h,069h,06ah,00eh,003h,00fh,00fh,00fh,00fh,00fh,003h,00eh,00fh,00eh,00fh,00eh,003h,00eh,09eh,09fh,0a0h,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00fh,00fh,00fh,00fh,00fh,003h,026h,011h,06ch,011h,011h,027h,01eh,01ch,011h,011h,01ah,01eh	; ac71  IJhij................................&.l..'......
	defb 001h,002h,002h,004h,047h,047h,001h,002h,002h,004h,002h,002h,001h,002h,002h,0b3h,002h,002h,001h,002h,002h,00ch,002h,002h,001h,04bh,04bh,002h,002h,002h,001h,002h,002h,004h,002h,04bh,001h,026h,011h,011h,011h,011h,020h,01eh,01eh,01bh,01bh,01eh,01eh	; aca2  ....GG...................KK........K.&.... ......
	defb 003h,00eh,00eh,00eh,048h,048h,003h,00fh,00fh,00fh,00fh,046h,045h,00eh,095h,096h,097h,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,04ch,04ch,039h,03dh,03ah,003h,05ah,05dh,00fh,00eh,04ch,003h,01eh,01ch,011h,090h,083h,083h,01eh,01eh,0ach,0ach,01eh,01eh	; acd3  ....HH.....FE............LL9=:.Z]..L.............
	defb 003h,00eh,00eh,00fh,05bh,00eh,003h,00eh,039h,03ch,03ah,046h,045h,098h,094h,094h,094h,099h,003h,00eh,00eh,00eh,00eh,00eh,003h,00fh,043h,00fh,013h,00fh,003h,05ch,00eh,05eh,03dh,05dh,003h,01eh,01fh,011h,011h,011h,01ah,01eh,0ach,018h,019h,0ach,01eh	; ad04  ....[...9<:FE.............C....\.^=].............
	defb 003h,00eh,00fh,05eh,05ah,05dh,005h,00fh,039h,03ch,03ah,00fh,003h,09ah,094h,094h,094h,09bh,003h,00eh,00eh,00eh,00eh,00eh,0b5h,00eh,044h,039h,03dh,03ah,003h,00fh,05eh,03dh,05dh,00fh,003h,01eh,01fh,011h,011h,011h,01dh,01eh,026h,06dh,06dh,020h,0ach	; ad35  ...^Z]..9<:...............D9=:..^=].........&mm .
	defb 003h,00eh,00eh,00eh,05ch,00fh,003h,00fh,039h,03ch,03ah,00fh,003h,09ch,094h,094h,094h,09dh,003h,00eh,00eh,00eh,00eh,00eh,003h,00fh,043h,00fh,00eh,00fh,003h,05eh,03dh,05dh,00fh,043h,003h,01eh,01eh,01ch,011h,011h,01dh,01eh,026h,06dh,015h,06dh,027h	; ad66  ....\...9<:...............C....^=].C........&m.m'
	defb 003h,02bh,02bh,00eh,00fh,00eh,003h,00eh,00eh,00fh,00fh,0aeh,003h,00eh,09eh,013h,0a0h,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,044h,039h,03dh,03ah,003h,00fh,05ch,00eh,00eh,044h,003h,01eh,01eh,01fh,011h,011h,01dh,01eh,026h,06dh,06dh,06dh,027h	; ad97  .++.......................D9=:..\..D........&mmm'
	defb 001h,047h,047h,028h,047h,047h,001h,002h,002h,00bh,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,047h,047h,047h,002h,002h,001h,002h,002h,002h,002h,002h,001h,01eh,01eh,01fh,011h,011h,01dh,01eh,026h,06ch,06dh,06dh,027h	; adc8  .GG(GG...................GGG................&lmm'
	defb 003h,048h,048h,029h,048h,048h,003h,00fh,00fh,003h,00eh,00eh,049h,04ah,00fh,00fh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,048h,048h,048h,0a1h,02ah,003h,00eh,00eh,00eh,00eh,00eh,003h,01eh,01eh,01fh,011h,011h,01dh,01eh,026h,011h,011h,06dh,027h	; adf9  .HH)HH......IJ...........HHH.*..............&..m'
	defb 003h,00eh,00fh,00fh,00eh,00eh,003h,00fh,00fh,003h,013h,00eh,049h,04ah,00fh,00fh,00eh,00eh,003h,00eh,00eh,0a4h,00eh,00eh,003h,00fh,00fh,00fh,00eh,00fh,003h,00eh,00eh,013h,00eh,00eh,003h,01eh,01eh,01fh,06ch,011h,01dh,0ach,022h,011h,011h,06dh,027h	; ae2a  ............IJ..........................l..."..m'
	defb 003h,00eh,065h,066h,067h,00eh,005h,00eh,00eh,003h,00eh,00fh,005h,00eh,00fh,00fh,043h,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,065h,066h,067h,00eh,00fh,003h,00eh,00eh,00eh,00eh,00eh,003h,01eh,0ach,022h,011h,011h,020h,026h,011h,011h,011h,011h,027h	; ae5b  ..efg...........C........efg...........".. &....'
	defb 003h,00eh,00eh,042h,00fh,040h,003h,02eh,00eh,003h,00fh,00fh,003h,02fh,030h,00eh,044h,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,042h,00eh,00eh,00fh,003h,00eh,00eh,00eh,00eh,00eh,003h,01eh,026h,011h,011h,011h,01ah,026h,011h,06ch,011h,011h,020h	; ae8c  ...B.@......./0.D.........B...........&....&.l.. 
	defb 003h,00eh,068h,069h,06ah,00eh,003h,02dh,00eh,003h,014h,031h,003h,02fh,030h,00eh,04eh,04eh,003h,00eh,00eh,00eh,00eh,00eh,003h,068h,069h,06ah,00eh,046h,045h,00eh,00eh,00eh,00eh,00eh,003h,01eh,01fh,011h,015h,011h,027h,026h,011h,011h,011h,090h,083h	; aebd  ..hij..-...1./0.NN.......hij.FE...........'&.....
	defb 001h,002h,002h,004h,047h,047h,001h,002h,002h,00ah,002h,002h,001h,002h,002h,004h,04dh,04dh,001h,002h,002h,04bh,04bh,002h,001h,002h,028h,0b3h,002h,002h,001h,002h,002h,0b2h,002h,002h,001h,01eh,01fh,011h,011h,011h,027h,026h,011h,011h,011h,011h,01ah	; aeee  ....GG..........MM...KK...(...............'&.....
	defb 003h,00fh,00eh,00eh,048h,048h,003h,00fh,00fh,00fh,00eh,00eh,003h,00eh,095h,096h,097h,00eh,003h,00fh,00eh,04ch,04ch,00eh,003h,00fh,029h,00eh,00eh,046h,045h,00eh,00eh,00eh,00eh,00eh,003h,0ach,022h,011h,011h,011h,027h,026h,011h,011h,015h,011h,027h	; af1f  ....HH...............LL...)..FE......."...'&....'
	defb 003h,00fh,00eh,05bh,00eh,00fh,003h,00eh,065h,066h,067h,00eh,003h,098h,094h,094h,094h,099h,003h,00fh,00eh,037h,00eh,00fh,003h,00fh,00eh,03bh,00eh,046h,045h,00eh,00eh,00eh,00eh,00eh,003h,026h,011h,011h,06ch,011h,027h,026h,011h,011h,011h,011h,020h	; af50  ...[....efg..........7.....;.FE......&..l.'&.... 
	defb 003h,00eh,00fh,0a6h,00eh,00fh,005h,00eh,00eh,042h,00fh,040h,003h,09ah,094h,094h,094h,09bh,005h,00fh,035h,032h,036h,00fh,005h,00fh,05fh,00eh,062h,00fh,003h,00eh,00eh,00eh,00eh,00eh,003h,01fh,011h,011h,011h,011h,027h,026h,011h,011h,090h,083h,083h	; af81  .........B.@........526..._.b.............'&.....
	defb 003h,00eh,00fh,05ch,00fh,046h,045h,00eh,068h,069h,06ah,00eh,003h,09ch,094h,094h,094h,09dh,003h,00eh,00eh,038h,00eh,00fh,003h,00eh,060h,041h,063h,00fh,003h,00eh,00eh,00eh,00eh,00eh,003h,01eh,01ch,011h,011h,01ah,01eh,026h,011h,011h,011h,011h,01ah	; afb2  ...\.FE.hij..........8....`Ac..............&.....
	defb 003h,02bh,02bh,00eh,00fh,046h,045h,00eh,00eh,00eh,04eh,04eh,003h,00eh,09eh,09fh,0a0h,00eh,003h,00eh,00eh,00eh,00eh,046h,045h,00eh,061h,00eh,064h,00fh,003h,00eh,00eh,00eh,00eh,00eh,003h,01eh,01eh,01bh,01bh,01eh,01eh,026h,011h,011h,015h,011h,027h	; afe3  .++..FE...NN...........FE.a.d..............&....'
	defb 001h,002h,002h,004h,002h,002h,001h,04bh,04bh,004h,04dh,04dh,001h,002h,002h,002h,002h,002h,001h,002h,002h,004h,047h,04bh,001h,002h,002h,004h,002h,002h,001h,047h,047h,0b9h,002h,002h,001h,002h,002h,002h,002h,002h,001h,01eh,01ch,011h,011h,011h,027h	; b014  .......KK.MM..........GK.......GG...............'
	defb 003h,00eh,00eh,00eh,00eh,00eh,003h,04ch,04ch,00fh,05bh,00eh,049h,04ah,00fh,00fh,00eh,0aeh,003h,00eh,033h,00eh,048h,04ch,003h,00eh,00eh,037h,00eh,0aeh,003h,048h,048h,00eh,00eh,05bh,003h,00eh,00eh,00eh,00eh,00eh,003h,01eh,01eh,01ch,011h,011h,027h	; b045  .......LL.[.IJ......3.HL...7...HH..[............'
	defb 003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00fh,05eh,0a6h,05dh,049h,04ah,00eh,033h,00eh,00eh,003h,05eh,0a5h,05dh,00fh,00fh,003h,00fh,03eh,03dh,03fh,00fh,003h,00fh,00fh,00fh,00eh,0a6h,003h,00eh,095h,096h,097h,00eh,003h,01eh,01eh,026h,011h,011h,01dh	; b076  .........^.]IJ.3...^.]....>=?................&...
	defb 003h,00eh,00eh,00eh,00eh,00eh,005h,00fh,05eh,0a6h,05dh,00fh,0b4h,00eh,039h,0a5h,03ah,055h,053h,00eh,034h,00eh,00fh,00fh,003h,00fh,037h,038h,00fh,00fh,003h,065h,066h,067h,00eh,05ch,005h,098h,094h,094h,094h,099h,003h,01eh,01eh,026h,011h,015h,027h	; b0a7  ........^.]...9.:US.4.....78...efg.\.........&..'
	defb 003h,00eh,00eh,00eh,00eh,00eh,003h,05eh,0a6h,05dh,00fh,046h,045h,00fh,00fh,034h,00fh,055h,056h,00fh,00fh,00eh,014h,031h,003h,03eh,03dh,03fh,00fh,055h,056h,00eh,042h,00fh,00fh,00fh,003h,09ch,094h,094h,094h,09dh,003h,01eh,01eh,026h,011h,011h,027h	; b0d8  .......^.].FE..4.UV....1.>=?.UV.B............&..'
	defb 003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,05ch,00fh,00eh,046h,045h,00eh,00eh,04fh,04fh,051h,053h,02eh,00fh,00eh,014h,031h,003h,00eh,038h,04fh,04fh,051h,053h,068h,069h,06ah,04eh,04eh,003h,00eh,09eh,09fh,0a0h,00eh,003h,01eh,01eh,026h,015h,011h,027h	; b109  ........\..FE..OOQS....1..8OOQShijNN.........&..'
	defb 001h,047h,047h,004h,002h,002h,001h,04bh,04bh,002h,002h,002h,001h,002h,002h,052h,050h,052h,054h,002h,002h,007h,002h,002h,001h,002h,002h,052h,050h,052h,054h,04bh,04bh,002h,04dh,04dh,001h,002h,002h,004h,002h,002h,001h,01eh,01eh,026h,011h,011h,027h	; b13a  .GG....KK......RPRT........RPRTKK.MM.........&..'
	defb 003h,048h,048h,00eh,00eh,00eh,003h,04ch,04ch,00eh,00fh,046h,045h,00eh,00eh,00eh,00eh,00eh,003h,010h,010h,010h,010h,010h,003h,00eh,00eh,00eh,00eh,00eh,003h,04ch,04ch,00eh,00fh,00fh,003h,00eh,00eh,00eh,00eh,00eh,003h,01eh,01eh,026h,011h,011h,027h	; b16b  .HH....LL..FE..................LL............&..'
	defb 003h,0a1h,00fh,00fh,05bh,00eh,003h,00fh,05fh,00eh,062h,046h,045h,00eh,00eh,0a4h,00eh,00eh,003h,010h,010h,010h,010h,010h,003h,00eh,00eh,0a4h,00eh,00eh,003h,00eh,00eh,05bh,00fh,00fh,003h,00eh,00eh,00eh,00eh,00eh,003h,01eh,0ach,022h,011h,015h,027h	; b19c  ....[..._.bFE....................[..........."..'
	defb 003h,00eh,00eh,035h,032h,036h,005h,00fh,060h,041h,063h,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,010h,010h,010h,010h,010h,003h,00eh,00eh,00eh,00eh,00eh,003h,00fh,00fh,0a6h,00fh,00eh,005h,00eh,00eh,00eh,00eh,00eh,003h,0ach,022h,011h,011h,011h,027h	; b1cd  ...526..`Ac................................."...'
	defb 003h,02fh,030h,00fh,05ch,00eh,049h,04ah,061h,00eh,064h,00fh,003h,00eh,00eh,00eh,00eh,00eh,003h,010h,010h,010h,010h,010h,003h,00eh,00eh,00eh,00eh,00eh,049h,04ah,00fh,05ch,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,026h,011h,011h,011h,011h,020h	; b1fe  ./0.\.IJa.d...................IJ.\.........&.... 
	defb 003h,02fh,030h,00eh,00fh,00fh,049h,04ah,00eh,00eh,00eh,00fh,003h,00eh,00eh,00eh,00eh,00eh,003h,010h,010h,010h,010h,010h,003h,00eh,00eh,00eh,00eh,00eh,049h,04ah,00fh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,026h,011h,011h,090h,083h,083h	; b22f  ./0...IJ......................IJ...........&.....
	defb 001h,002h,002h,002h,002h,002h,001h,002h,002h,004h,047h,047h,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,04bh,04bh,001h,002h,002h,004h,002h,002h,001h,04bh,04bh,004h,002h,047h,003h,026h,015h,011h,011h,011h,01ah	; b260  ..........GG................KK.......KK..G.&.....
	defb 003h,00eh,00eh,00eh,00eh,00eh,003h,02eh,00fh,00fh,048h,048h,003h,00fh,00eh,00eh,00eh,00eh,003h,00eh,00eh,095h,097h,00eh,049h,04ah,00fh,00fh,04ch,04ch,049h,04ah,02ah,00eh,02ah,046h,045h,04ch,04ch,00fh,00eh,048h,003h,01eh,01ch,011h,011h,011h,027h	; b291  ..........HH............IJ..LLIJ*.*FELL..H......'
	defb 003h,00eh,00eh,0a4h,00eh,00eh,003h,00eh,00fh,00fh,00fh,00eh,003h,00fh,00fh,00fh,05bh,00eh,003h,00eh,098h,094h,094h,099h,003h,00eh,00fh,00fh,00fh,046h,045h,00fh,00eh,00fh,00eh,046h,045h,00eh,00eh,03bh,00fh,00eh,003h,01eh,01fh,011h,06ch,011h,027h	; b2c2  ................[............FE....FE..;......l.'
	defb 003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,05bh,00eh,005h,00fh,00fh,00eh,0a6h,00eh,005h,098h,094h,094h,094h,09bh,005h,00eh,065h,066h,067h,046h,045h,00eh,00fh,00eh,00fh,00eh,005h,00eh,05fh,00eh,062h,00fh,003h,01eh,01fh,011h,011h,011h,027h	; b2f3  ..........[...............efgFE......._.b.......'
	defb 003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,0a6h,00fh,003h,02fh,030h,00fh,05ch,00eh,003h,09ah,094h,0a0h,0a0h,09dh,003h,00eh,00eh,042h,00eh,046h,045h,02fh,030h,00fh,00eh,00fh,049h,04ah,060h,041h,063h,00eh,003h,01eh,01fh,011h,011h,011h,027h	; b324  ............./0.\..........B.FE/0...IJ`Ac.......'
	defb 003h,00eh,00eh,00eh,00eh,00eh,003h,02fh,030h,00eh,05ch,00fh,003h,02fh,030h,00eh,00eh,04eh,003h,09eh,09dh,00eh,00eh,00eh,049h,04ah,068h,069h,06ah,00eh,003h,02fh,030h,00eh,00fh,00eh,049h,04ah,061h,00eh,064h,00eh,003h,01eh,01fh,011h,011h,01ah,01eh	; b355  ......./0.\../0..N......IJhij../0...IJa.d........
	defb 001h,002h,002h,004h,002h,002h,001h,002h,002h,004h,002h,002h,001h,002h,002h,004h,002h,04dh,001h,002h,002h,004h,002h,002h,001h,002h,002h,004h,002h,002h,001h,047h,047h,004h,028h,047h,001h,002h,002h,002h,002h,002h,001h,01eh,01fh,011h,011h,027h,01eh	; b386  .................M.............GG.(G...........'.
	defb 003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,05bh,00fh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,048h,048h,00fh,029h,048h,003h,00eh,00eh,00eh,00eh,00eh,003h,01eh,01fh,011h,015h,027h,01eh	; b3b7  ..............[................HH.)H...........'.
	defb 003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,05eh,0a6h,05bh,00eh,00eh,003h,039h,03ch,03ah,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00fh,05fh,00eh,062h,003h,00eh,00eh,0a4h,00eh,00eh,003h,01eh,01fh,011h,011h,027h,01eh	; b3e8  .............^.[...9<:..........._.b...........'.
	defb 003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,005h,00fh,05ch,0a6h,05dh,00fh,005h,039h,03ch,03ah,00eh,055h,053h,00eh,00eh,00eh,00eh,00eh,005h,00fh,00eh,060h,041h,063h,003h,00eh,00eh,00eh,00eh,00eh,003h,0ach,022h,011h,011h,027h,01eh	; b419  ..............\.]..9<:.US........`Ac........"..'.
	defb 003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,049h,04ah,00eh,05ch,00eh,05bh,003h,00fh,00fh,00fh,00eh,055h,056h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00fh,061h,00eh,064h,003h,00eh,00eh,00eh,00eh,00eh,003h,01eh,01ch,011h,011h,020h,0ach	; b44a  ............IJ.\.[.....UV........a.d........... .
	defb 003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,049h,04ah,00eh,00fh,05eh,0a6h,003h,00fh,00fh,04fh,04fh,051h,053h,00eh,00eh,00eh,00eh,00eh,003h,02eh,00eh,00fh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,01eh,01eh,01ch,011h,011h,027h	; b47b  ............IJ..^....OOQS.......................'
	defb 001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,052h,050h,052h,054h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,004h,002h,002h,001h,0ach,0ach,0ach,0ach,0ach,0ach	; b4ac  .....................RPRT........................
	defb 049h,04ah,00fh,00fh,00fh,00fh,003h,00eh,095h,096h,097h,00eh,049h,04ah,00eh,00fh,00eh,00eh,049h,04ah,00fh,00eh,00eh,00eh,003h,00fh,00fh,00eh,00eh,046h,045h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,0ach,0ach,018h,019h,0ach,0ach	; b4dd  IJ..........IJ....IJ.........FE..................
	defb 049h,04ah,05fh,00eh,062h,00eh,003h,098h,094h,094h,094h,099h,049h,04ah,00fh,00eh,00eh,00eh,049h,04ah,00fh,05bh,00eh,00eh,003h,00fh,065h,066h,067h,046h,045h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,0ach,022h,011h,011h,020h,0ach	; b50e  IJ_.b.......IJ....IJ.[....efgFE.............".. .
	defb 003h,00fh,060h,041h,063h,00eh,005h,09ah,094h,094h,094h,09bh,005h,00fh,00fh,00fh,00fh,00fh,005h,00fh,00fh,0a6h,00fh,00fh,005h,00fh,00fh,042h,00fh,00fh,005h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,0aah,076h,011h,07bh,0a9h,0abh	; b53f  ..`Ac......................B................v.{..
	defb 003h,00fh,061h,00eh,064h,046h,045h,09ch,094h,094h,094h,09dh,003h,02fh,030h,00fh,00fh,00eh,003h,02eh,00eh,05ch,00fh,046h,045h,00eh,068h,069h,06ah,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,082h,077h,079h,07ch,082h,082h	; b570  ..a.dFE....../0......\.FE.hij...............wy|..
	defb 003h,00fh,00eh,00eh,00eh,046h,045h,00eh,09eh,09fh,0a0h,00eh,003h,02fh,030h,00fh,04eh,04eh,003h,02eh,00eh,00eh,00fh,046h,045h,04eh,04eh,00eh,00fh,00fh,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,01ch,078h,07ah,07dh,011h,01ah	; b5a1  .....FE....../0.NN.....FENN.................xz}..
	defb 001h,047h,002h,004h,002h,047h,001h,002h,002h,028h,002h,002h,001h,002h,002h,002h,04dh,04dh,001h,047h,047h,028h,002h,002h,001h,04dh,04dh,002h,047h,047h,001h,002h,002h,004h,002h,002h,001h,002h,002h,002h,002h,002h,001h,026h,011h,011h,011h,01ah,01eh	; b5d2  .G...G...(......MM.GG(...MM.GG.............&.....
	defb 003h,048h,00eh,00eh,05bh,048h,003h,00fh,00fh,029h,00eh,046h,045h,02ah,00eh,00eh,00eh,00eh,003h,048h,048h,029h,00eh,00eh,003h,02eh,0a1h,00fh,048h,048h,003h,0a6h,05dh,00eh,03bh,00eh,003h,00eh,095h,097h,00eh,00eh,003h,026h,011h,06dh,011h,027h,01eh	; b603  .H..[H...).FE*.....HH)......HH..].;........&.m.'.
	defb 003h,00fh,05bh,00fh,0a6h,00fh,003h,00fh,05fh,00fh,062h,046h,045h,00fh,00eh,05eh,0a6h,05dh,003h,00eh,00eh,03bh,00eh,00eh,003h,02eh,00fh,00eh,00eh,00fh,003h,05ch,00fh,05fh,00eh,062h,003h,098h,094h,094h,099h,00eh,003h,026h,06dh,06dh,06dh,027h,01eh	; b634  ..[....._.bFE..^.]...;.........\._.b.......&mmm'.
	defb 003h,00fh,0a6h,00fh,05ch,00fh,005h,00eh,060h,041h,063h,00eh,005h,00fh,05fh,00fh,062h,00fh,003h,00fh,05fh,00fh,062h,00fh,005h,00fh,05bh,00eh,00fh,00eh,005h,00fh,00fh,060h,041h,063h,005h,09ah,094h,094h,094h,099h,003h,026h,06dh,06dh,06dh,027h,01eh	; b665  ....\...`Ac..._.b..._.b...[......`Ac.......&mmm'.
	defb 003h,00fh,05ch,00fh,00eh,00fh,049h,04ah,061h,00fh,064h,00fh,003h,00fh,060h,041h,063h,00fh,003h,00eh,060h,041h,063h,00fh,003h,00eh,0a6h,00fh,014h,031h,003h,02fh,030h,061h,00fh,064h,003h,09ch,094h,094h,094h,09dh,003h,026h,06dh,06dh,06dh,027h,01eh	; b696  ..\...IJa.d...`Ac...`Ac......1./0a.d.......&mmm'.
	defb 003h,02fh,030h,00eh,014h,031h,049h,04ah,00eh,00eh,00fh,00fh,049h,04ah,061h,00eh,064h,00fh,003h,00fh,061h,00fh,064h,00fh,003h,00eh,05ch,00eh,014h,031h,003h,02fh,030h,00eh,00fh,00fh,003h,09ch,09eh,09fh,0a0h,00eh,003h,026h,011h,06dh,011h,027h,01eh	; b6c7  ./0..1IJ....IJa.d...a.d...\..1./0..........&.m.'.
	defb 001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,004h,002h,002h,001h,047h,002h,004h,047h,047h,001h,002h,002h,004h,04bh,04bh,001h,002h,002h,004h,002h,002h,001h,04bh,04bh,004h,002h,047h,001h,026h,06dh,011h,06dh,027h,01eh	; b6f8  ...................G..GG....KK.......KK..G.&m.m'.
	defb 003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00fh,00fh,00fh,00fh,00fh,003h,048h,00eh,00fh,048h,048h,003h,00fh,00fh,00fh,04ch,04ch,049h,04ah,00fh,03bh,00fh,046h,045h,04ch,04ch,00fh,00fh,048h,003h,026h,011h,06dh,011h,020h,0ach	; b729  ...................H..HH....LLIJ.;.FELL..H.&.m. .
	defb 003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00fh,00fh,00fh,00fh,00fh,003h,00eh,00fh,00eh,00eh,00fh,003h,00eh,037h,037h,00eh,00eh,049h,04ah,05fh,00fh,062h,046h,045h,00eh,00fh,00fh,00fh,00eh,003h,026h,011h,011h,011h,011h,020h	; b75a  ..........................77..IJ_.bFE......&.... 
	defb 003h,00eh,0aeh,00eh,00eh,00eh,0b4h,00eh,00eh,00eh,00eh,00eh,003h,00fh,00fh,00fh,00fh,00fh,003h,00fh,00eh,05fh,00eh,062h,005h,03eh,03ch,03ch,03fh,00eh,005h,00eh,060h,041h,063h,00eh,005h,00eh,037h,037h,00eh,00eh,003h,026h,011h,011h,011h,090h,083h	; b78b  ....................._.b.><<?...`Ac...77...&.....
	defb 003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00fh,00fh,00fh,00fh,00fh,003h,02eh,00fh,060h,041h,063h,003h,00eh,038h,038h,00eh,046h,045h,00eh,061h,00eh,064h,00eh,003h,03eh,03ch,03ch,03fh,00eh,003h,026h,011h,015h,011h,011h,01ah	; b7bc  .....................`Ac..88.FE.a.d..><<?..&.....
	defb 003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00fh,00fh,00fh,00fh,00fh,003h,00fh,00eh,061h,00eh,064h,003h,00eh,00fh,00fh,00fh,046h,045h,00eh,00fh,00eh,00fh,046h,045h,00fh,038h,038h,00fh,00fh,003h,026h,011h,011h,011h,011h,027h	; b7ed  .....................a.d.....FE....FE.88...&....'
	defb 001h,002h,002h,002h,002h,002h,001h,002h,002h,0b9h,002h,002h,001h,002h,002h,0b2h,002h,002h,001h,002h,002h,007h,002h,002h,001h,002h,002h,004h,002h,002h,001h,002h,002h,002h,047h,047h,001h,002h,002h,004h,002h,002h,001h,026h,011h,011h,011h,011h,027h	; b81e  ..................................GG.......&....'
	defb 01eh,01eh,0ach,0ach,01eh,01eh,003h,00eh,00eh,00fh,00eh,00eh,049h,04ah,00eh,00eh,00eh,0a1h,003h,010h,010h,010h,010h,010h,003h,00eh,00eh,00eh,00eh,00fh,003h,02eh,00eh,00eh,048h,048h,003h,00eh,00eh,00fh,00eh,00eh,003h,026h,011h,011h,011h,011h,027h	; b84f  ............IJ....................HH.......&....'
	defb 01eh,0ach,018h,019h,0ach,01eh,003h,00eh,00fh,00eh,00fh,00eh,049h,04ah,00fh,037h,00fh,00fh,003h,010h,010h,010h,010h,010h,003h,00eh,00eh,033h,00fh,00fh,003h,00fh,00fh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,026h,011h,015h,011h,01ah,01eh	; b880  ............IJ.7...........3...............&.....
	defb 0ach,022h,011h,011h,020h,0ach,003h,00eh,00fh,00eh,00fh,00eh,003h,00eh,03eh,03ch,03fh,055h,056h,010h,010h,010h,010h,010h,003h,00eh,039h,0a5h,03ah,055h,053h,00fh,00fh,05eh,0a6h,05dh,005h,00fh,00fh,00fh,00fh,055h,053h,01eh,01ch,011h,011h,027h,01eh	; b8b1  .".. .........><?UV.......9.:US..^.].....US....'.
	defb 01fh,08eh,091h,011h,015h,027h,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00fh,038h,00fh,055h,056h,010h,010h,010h,010h,010h,003h,00eh,00fh,034h,00eh,055h,056h,00eh,00eh,00fh,00fh,00eh,003h,00eh,00eh,00fh,00fh,055h,056h,01eh,026h,011h,011h,027h,01eh	; b8e2  .....'.........8.UV........4.UV..........UV.&..'.
	defb 01fh,011h,011h,011h,015h,027h,003h,00eh,00fh,00eh,00fh,00eh,003h,00eh,00eh,04fh,04fh,051h,053h,010h,010h,010h,010h,010h,003h,00fh,00eh,04fh,04fh,051h,053h,02fh,030h,00fh,04eh,04eh,003h,00eh,00fh,04fh,04fh,051h,053h,01eh,026h,011h,011h,027h,01eh	; b913  .....'.........OOQS........OOQS/0.NN...OOQS.&..'.
	defb 01fh,011h,08eh,091h,011h,027h,001h,002h,002h,004h,002h,002h,001h,04bh,04bh,050h,052h,052h,054h,002h,002h,002h,002h,002h,001h,002h,002h,050h,052h,052h,054h,047h,028h,004h,04dh,04dh,001h,002h,002h,050h,052h,052h,054h,01eh,026h,011h,011h,027h,01eh	; b944  .....'.......KKPRRT........PRRTG(.MM...PRRT.&..'.
	defb 01fh,011h,011h,011h,011h,027h,003h,00eh,095h,096h,097h,00eh,003h,04ch,04ch,00fh,00eh,046h,045h,00eh,00eh,00fh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,048h,029h,00eh,00eh,00eh,003h,01eh,01eh,0ach,0ach,01eh,01eh,0ach,022h,011h,015h,027h,01eh	; b975  .....'.......LL..FE............H)..........."..'.
	defb 01fh,011h,011h,08eh,091h,027h,003h,098h,094h,094h,094h,099h,003h,00eh,00fh,00eh,00eh,046h,045h,00eh,00fh,00fh,00fh,00eh,003h,00eh,00fh,00fh,00fh,00eh,003h,00fh,00fh,00fh,00fh,00fh,003h,01eh,0ach,018h,019h,0ach,01eh,026h,011h,011h,011h,027h,01eh	; b9a6  .....'...........FE........................&...'.
	defb 01fh,011h,011h,011h,011h,027h,003h,09ah,094h,094h,094h,09bh,005h,065h,066h,067h,00eh,046h,045h,00eh,00eh,00eh,00eh,00eh,005h,00eh,00fh,00fh,00fh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,0ach,022h,011h,011h,020h,0ach,026h,011h,011h,011h,020h,0ach	; b9d7  .....'.......efg.FE...................".. .&... .
	defb 01fh,08eh,091h,011h,011h,027h,003h,09ch,094h,094h,094h,09dh,003h,00eh,042h,00fh,040h,00eh,003h,00eh,00fh,00fh,00fh,046h,045h,00eh,00fh,00fh,00fh,00eh,003h,00fh,00fh,00fh,00fh,00fh,003h,026h,011h,011h,011h,011h,027h,0aah,0a9h,076h,011h,07bh,0abh	; ba08  .....'........B.@......FE............&....'..v.{.
	defb 01fh,011h,011h,011h,011h,027h,003h,00eh,09eh,09fh,0a0h,00eh,003h,068h,069h,06ah,00eh,00eh,003h,02fh,030h,00fh,00eh,046h,045h,00eh,00eh,00eh,00eh,00eh,003h,04eh,04eh,00eh,00eh,00eh,003h,026h,011h,011h,011h,011h,020h,082h,082h,077h,079h,07ch,082h	; ba39  .....'.......hij.../0..FE......NN....&.... ..wy|.
	defb 01fh,011h,06ch,011h,011h,027h,001h,002h,002h,002h,002h,002h,001h,002h,002h,004h,002h,002h,001h,047h,047h,004h,047h,047h,001h,002h,002h,004h,002h,002h,001h,04dh,04dh,004h,002h,002h,001h,026h,011h,011h,06ch,090h,083h,01ch,06dh,078h,07ah,07dh,01ah	; ba6a  ..l..'.............GG.GG.......MM....&..l...mxz}.
	defb 01fh,011h,011h,011h,011h,027h,003h,00eh,00eh,00eh,00eh,00eh,003h,02ah,02ah,00fh,00eh,00eh,003h,048h,048h,00fh,048h,048h,003h,02ah,00eh,00fh,00eh,00eh,003h,00fh,00fh,00fh,00fh,046h,045h,01eh,01ch,011h,011h,011h,01ah,0aah,076h,06dh,07bh,0a9h,0abh	; ba9b  .....'.......**....HH.HH.*.........FE.......vm{..
	defb 01fh,011h,08eh,091h,011h,027h,003h,00eh,00fh,00fh,00fh,00eh,003h,00fh,05fh,00fh,062h,00fh,003h,05eh,0a6h,05dh,00eh,00eh,003h,00fh,05fh,00fh,062h,00fh,003h,065h,066h,067h,00fh,046h,045h,01eh,026h,011h,011h,01ah,01eh,082h,077h,079h,07ch,082h,082h	; bacc  .....'........_.b..^.]...._.b..efg.FE.&.....wy|..
	defb 01fh,011h,011h,011h,011h,020h,003h,00eh,00fh,00fh,00fh,00eh,005h,00fh,060h,041h,063h,00fh,0b4h,00fh,00fh,00fh,00fh,00fh,003h,00eh,060h,041h,063h,00eh,005h,00fh,042h,00fh,00fh,046h,045h,01eh,026h,011h,011h,027h,01eh,01ch,078h,07ah,07dh,06dh,01ah	; bafd  ..... ........`Ac.........`Ac...B..FE.&..'..xz}m.
	defb 01eh,01ch,011h,011h,011h,01ah,003h,00fh,00fh,00fh,00fh,00eh,003h,00eh,061h,00fh,064h,00eh,003h,05eh,0a6h,05dh,00eh,046h,045h,00fh,061h,00fh,064h,00fh,003h,068h,069h,06ah,00fh,046h,045h,0ach,022h,011h,011h,027h,01eh,026h,06dh,06dh,06dh,06dh,027h	; bb2e  ..............a.d..^.].FE.a.d..hij.FE."..'.&mmmm'
	defb 01eh,01fh,011h,08eh,091h,027h,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00fh,04eh,04eh,003h,00eh,00eh,00fh,00eh,046h,045h,00eh,00eh,05eh,0a6h,05dh,003h,00fh,00fh,00fh,00fh,046h,045h,026h,011h,011h,011h,027h,01eh,026h,06dh,06dh,06ch,06dh,027h	; bb5f  .....'..........NN.....FE..^.].....FE&...'.&mmlm'
	defb 0ach,022h,011h,011h,011h,027h,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,04dh,04dh,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,026h,011h,08eh,091h,027h,01eh,026h,015h,06dh,06dh,06dh,027h	; bb90  ."...'..........MM...................&...'.&.mmm'
	defb 01eh,01ch,011h,011h,015h,027h,003h,0a1h,00fh,00eh,00fh,00fh,003h,00eh,00fh,00fh,00fh,00eh,003h,00fh,00fh,00fh,00fh,00fh,003h,00eh,00eh,00fh,00fh,00eh,003h,0a7h,0a7h,0a7h,0a7h,0a7h,003h,026h,011h,011h,011h,027h,01eh,026h,06dh,06dh,06dh,06dh,027h	; bbc1  .....'...............................&...'.&mmmm'
	defb 01eh,01fh,011h,011h,011h,027h,003h,00eh,00eh,00eh,00eh,00eh,003h,00fh,00fh,00fh,00fh,00fh,003h,00fh,00eh,00eh,00eh,00fh,003h,00fh,00fh,00fh,00fh,00eh,003h,0a7h,0a7h,0a7h,0a7h,0a7h,003h,026h,015h,011h,011h,020h,0ach,026h,06dh,06dh,06dh,06dh,01dh	; bbf2  .....'...............................&... .&mmmm.
	defb 01eh,01fh,011h,011h,011h,027h,003h,00fh,00fh,00eh,00fh,00fh,0b5h,00fh,00fh,00fh,00fh,00fh,005h,00fh,00eh,00eh,00eh,00fh,0b5h,00fh,00fh,00eh,00fh,00fh,003h,0a7h,0a7h,0a7h,0a7h,0a7h,003h,026h,011h,011h,011h,011h,027h,026h,06dh,08eh,091h,06dh,01dh	; bc23  .....'...............................&....'&m..m.
	defb 01eh,01fh,011h,011h,015h,027h,003h,00eh,00eh,00eh,00eh,00eh,003h,00fh,00fh,00fh,00fh,00fh,003h,00fh,00eh,00eh,00eh,00fh,003h,00eh,00fh,00fh,00fh,00fh,003h,0a7h,0a7h,0a7h,0a7h,0a7h,003h,022h,011h,011h,08eh,091h,027h,026h,06dh,06dh,06dh,06dh,01dh	; bc54  .....'..............................."....'&mmmm.
	defb 01eh,01eh,01ch,011h,011h,027h,003h,00fh,00fh,00eh,00fh,00fh,003h,00eh,00fh,00fh,00fh,00eh,003h,00fh,00fh,00fh,00fh,00fh,003h,00eh,00fh,00fh,00eh,00eh,003h,0a7h,0a7h,0a7h,0a7h,0a7h,003h,01ch,015h,011h,011h,011h,027h,026h,06dh,06dh,06dh,06dh,01dh	; bc85  .....'....................................'&mmmm.
	defb 01eh,01eh,01fh,011h,011h,027h,001h,002h,002h,0b2h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,0b3h,002h,002h,001h,002h,002h,0a8h,002h,002h,001h,026h,011h,011h,011h,011h,027h,0aah,076h,06dh,07bh,0a9h,0abh	; bcb6  .....'...............................&....'.vm{..
	defb 01eh,01eh,01fh,011h,011h,027h,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00fh,00eh,00eh,003h,00fh,00fh,00fh,00eh,00eh,003h,00fh,00fh,00eh,00fh,00fh,003h,026h,011h,06ch,011h,011h,027h,082h,077h,079h,07ch,082h,082h	; bce7  .....'...............................&.l..'.wy|..
	defb 01eh,01eh,01fh,011h,011h,027h,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00fh,00fh,00fh,00eh,003h,00fh,00fh,00fh,00eh,00eh,003h,00fh,00fh,00eh,00fh,00fh,003h,026h,011h,011h,011h,01ah,01eh,01ch,078h,07ah,07dh,011h,01ah	; bd18  .....'...............................&......xz}..
	defb 01eh,0ach,022h,011h,011h,027h,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,013h,00eh,00eh,00eh,0b4h,00fh,00fh,00fh,00fh,00fh,0b4h,00fh,00fh,00fh,00eh,00eh,003h,00fh,00fh,00eh,00fh,00fh,003h,026h,08eh,091h,011h,027h,01eh,01fh,011h,011h,011h,011h,027h	; bd49  .."..'...............................&...'......'
	defb 0ach,022h,011h,011h,011h,027h,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00fh,00fh,00fh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00fh,00fh,00eh,00fh,00fh,003h,022h,011h,011h,011h,027h,01eh,01fh,08eh,091h,011h,011h,01dh	; bd7a  ."...'..............................."...'.......
	defb 026h,011h,011h,011h,015h,027h,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00fh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00fh,00fh,00eh,00fh,00fh,003h,01ch,011h,015h,011h,020h,0ach,01fh,011h,011h,011h,011h,01dh	; bdab  &....'................................... .......
	defb 026h,08eh,091h,011h,011h,027h,001h,002h,002h,0b2h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,007h,002h,002h,001h,01eh,01ch,011h,011h,011h,027h,01fh,011h,011h,011h,011h,01dh	; bddc  &....'....................................'......
	defb 026h,011h,011h,011h,011h,027h,003h,00fh,00fh,00eh,00fh,00fh,003h,00eh,095h,096h,097h,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,01eh,026h,011h,011h,011h,027h,01fh,011h,08eh,091h,011h,01dh	; be0d  &....'................................&...'......
	defb 026h,011h,015h,011h,011h,027h,003h,00eh,00eh,00eh,00eh,00eh,003h,098h,094h,094h,094h,099h,003h,00fh,00fh,00fh,00fh,00fh,003h,00eh,00fh,00fh,00fh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,01eh,026h,011h,08eh,091h,027h,01fh,011h,011h,011h,011h,01dh	; be3e  &....'................................&...'......
	defb 01eh,01ch,011h,08eh,091h,027h,003h,00eh,00eh,00eh,00eh,00eh,0b4h,09ah,094h,094h,094h,09bh,0b4h,00fh,00fh,00fh,00fh,00fh,0b4h,00eh,00fh,00fh,00fh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,01eh,022h,011h,011h,011h,027h,01eh,01ch,011h,011h,011h,01dh	; be6f  .....'................................"...'......
	defb 01eh,026h,011h,011h,011h,027h,003h,00fh,00fh,00eh,00fh,00fh,003h,09ch,094h,0a0h,0a0h,09dh,003h,00fh,00fh,00fh,00fh,00fh,003h,00eh,00fh,00fh,00fh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,026h,011h,011h,011h,011h,027h,01eh,026h,011h,011h,01ah,01eh	; bea0  .&...'...............................&....'.&....
	defb 01eh,01eh,01ch,011h,01ah,01eh,003h,0a1h,00fh,00eh,00fh,00fh,003h,00eh,09eh,09fh,0a0h,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,00eh,00eh,00eh,00eh,00eh,003h,01eh,01ch,011h,011h,01ah,01eh,01eh,026h,011h,011h,027h,01eh	; bed1  ............................................&..'.
	defb 01eh,01eh,01eh,01bh,01eh,01eh,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,002h,002h,002h,002h,002h,001h,01eh,01eh,01bh,01bh,01eh,01eh,01eh,01eh,01bh,01bh,01eh,01eh	; bf02  .................................................

; ----------------------------------------------------------------------
; DATOS relleno_3: 0xC9
;   0xbf33..0xc000  (205 bytes)
DATA_relleno_3:
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; bf33  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; bf43  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; bf53  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; bf63  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; bf73  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; bf83  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; bf93  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; bfa3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; bfb3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; bfc3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; bfd3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; bfe3  ................
	defb 0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h,0c9h	; bff3  .............

; ----------------------------------------------------------------------
; DATOS color_casa: los colores de las 256 letras de las habitaciones; el
;   papel 0 se cambia por el color de la fase
;   0xc000..0xc800  (2048 bytes)
DATA_color_casa:
	defb 088h,088h,088h,088h,088h,088h,088h,088h	; c000  ........
	defb 011h,011h,011h,011h,011h,011h,011h,011h	; c008  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c010  ........
	defb 066h,066h,066h,066h,066h,066h,066h,066h	; c018  ffffffff
	defb 015h,015h,015h,015h,015h,015h,015h,015h	; c020  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c028  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c030  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c038  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c040  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c048  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c050  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c058  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c060  ........
	defb 0f6h,0f6h,0f6h,0f6h,0f6h,0f6h,0f6h,0f6h	; c068  ........
	defb 0f6h,0f6h,0f6h,0f6h,0f6h,0f6h,0f6h,0f6h	; c070  ........
	defb 0f6h,0f6h,0f6h,0f6h,0f6h,0f6h,0f6h,0f6h	; c078  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c080  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; c088  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; c090  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; c098  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; c0a0  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c0a8  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c0b0  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; c0b8  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; c0c0  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c0c8  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c0d0  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c0d8  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c0e0  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c0e8  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c0f0  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c0f8  ........
	defb 060h,060h,061h,061h,016h,01fh,01fh,01fh	; c100  ``aa....
	defb 0f0h,060h,061h,061h,016h,01fh,0efh,0efh	; c108  .`aa....
	defb 060h,060h,061h,061h,016h,01fh,01fh,01fh	; c110  ``aa....
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; c118  ........
	defb 0efh,0efh,0efh,0efh,0efh,0efh,0efh,0efh	; c120  ........
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,00fh	; c128  ........
	defb 0efh,0efh,0efh,0efh,0efh,0efh,01fh,01fh	; c130  ........
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; c138  ........
	defb 060h,060h,060h,060h,060h,060h,060h,060h	; c140  ````````
	defb 060h,060h,060h,060h,060h,060h,060h,060h	; c148  ````````
	defb 060h,060h,060h,060h,060h,060h,060h,060h	; c150  ````````
	defb 060h,060h,060h,060h,060h,060h,060h,060h	; c158  ````````
	defb 060h,060h,060h,060h,060h,060h,060h,060h	; c160  ````````
	defb 060h,060h,060h,060h,060h,060h,060h,060h	; c168  ````````
	defb 060h,060h,060h,060h,060h,060h,060h,060h	; c170  ````````
	defb 060h,060h,060h,060h,060h,060h,060h,060h	; c178  ````````
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; c180  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; c188  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; c190  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; c198  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; c1a0  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; c1a8  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; c1b0  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; c1b8  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; c1c0  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; c1c8  ........
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; c1d0  @@@@@@@@
	defb 019h,019h,019h,019h,019h,019h,019h,019h	; c1d8  ........
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; c1e0  ........
	defb 091h,091h,091h,091h,091h,091h,091h,091h	; c1e8  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c1f0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c1f8  ........
	defb 015h,015h,015h,015h,015h,015h,015h,015h	; c200  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c208  ........
	defb 0a1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c210  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c218  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c220  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c228  ........
	defb 0a1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c230  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c238  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c240  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c248  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c250  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c258  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c260  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c268  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c270  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c278  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c280  ........
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; c288  @@@@@@@@
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c290  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c298  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c2a0  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c2a8  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c2b0  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c2b8  ........
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; c2c0  @@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; c2c8  @@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; c2d0  @@@@@@@@
	defb 0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h	; c2d8  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c2e0  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c2e8  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; c2f0  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; c2f8  ........
	defb 0afh,0afh,0a1h,0a1h,0a1h,0a1h,0a1h,01fh	; c300  ........
	defb 0afh,0afh,0a1h,0a1h,0a1h,011h,0afh,0afh	; c308  ........
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; c310  ........
	defb 06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh	; c318  oooooooo
	defb 0afh,0afh,0afh,06fh,0afh,08fh,08fh,08fh	; c320  ...o....
	defb 08fh,08fh,08fh,0afh,0afh,06fh,01fh,0bfh	; c328  .....o..
	defb 0efh,0efh,0efh,0efh,0efh,0efh,0efh,0e1h	; c330  ........
	defb 0e1h,0efh,0efh,0efh,0efh,0efh,01fh,01fh	; c338  ........
	defb 09fh,09fh,09fh,0efh,0efh,0efh,01fh,01fh	; c340  ........
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; c348  ........
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; c350  ........
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; c358  ........
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; c360  ........
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; c368  ........
	defb 07fh,07fh,07fh,04fh,07fh,07fh,07fh,07fh	; c370  ...O....
	defb 07fh,07fh,01fh,041h,071h,01fh,07fh,07fh	; c378  ...Aq...
	defb 010h,015h,015h,015h,015h,015h,015h,015h	; c380  ........
	defb 015h,015h,015h,015h,015h,015h,015h,015h	; c388  ........
	defb 010h,015h,015h,015h,015h,015h,015h,015h	; c390  ........
	defb 015h,015h,015h,015h,015h,015h,015h,015h	; c398  ........
	defb 015h,015h,015h,015h,015h,015h,015h,015h	; c3a0  ........
	defb 015h,015h,015h,015h,015h,015h,015h,010h	; c3a8  ........
	defb 015h,015h,015h,015h,015h,015h,015h,015h	; c3b0  ........
	defb 015h,015h,015h,015h,015h,015h,015h,010h	; c3b8  ........
	defb 010h,015h,015h,015h,015h,015h,015h,015h	; c3c0  ........
	defb 010h,015h,015h,015h,015h,015h,015h,015h	; c3c8  ........
	defb 015h,015h,015h,015h,015h,015h,015h,010h	; c3d0  ........
	defb 015h,015h,015h,015h,015h,015h,015h,010h	; c3d8  ........
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,061h,0e1h,010h	; c3e0  .....a..
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,061h,0e1h,010h	; c3e8  .....a..
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; c3f0  ........
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; c3f8  ........
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; c400  ........
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; c408  ........
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; c410  ........
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; c418  ........
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; c420  ........
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; c428  ........
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; c430  ........
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; c438  ........
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; c440  ........
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; c448  ........
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; c450  ........
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; c458  ........
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; c460  ........
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; c468  ........
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; c470  ........
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; c478  ........
	defb 04eh,04eh,01eh,04eh,04eh,04eh,04eh,04eh	; c480  NN.NNNNN
	defb 04eh,04eh,04eh,04eh,04eh,01eh,04eh,04eh	; c488  NNNNN.NN
	defb 04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh	; c490  NNNNNNNN
	defb 04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh	; c498  NNNNNNNN
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; c4a0  ........
	defb 01eh,01eh,01eh,01eh,01eh,01eh,04eh,04eh	; c4a8  ......NN
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; c4b0  ........
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; c4b8  ........
	defb 0e6h,0e6h,0e6h,0e6h,0e6h,0e6h,0e6h,0e6h	; c4c0  ........
	defb 016h,016h,016h,046h,016h,016h,056h,016h	; c4c8  ...F..V.
	defb 046h,0c6h,016h,016h,016h,046h,016h,016h	; c4d0  F....F..
	defb 046h,016h,016h,016h,056h,046h,016h,016h	; c4d8  F...VF..
	defb 016h,016h,016h,016h,046h,046h,016h,016h	; c4e0  ....FF..
	defb 0c6h,016h,016h,016h,056h,016h,046h,016h	; c4e8  ....V.F.
	defb 0c6h,016h,056h,016h,056h,016h,046h,016h	; c4f0  ..V.V.F.
	defb 0e6h,0e6h,0e6h,0e6h,0e6h,0e6h,0e6h,0e6h	; c4f8  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c500  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c508  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c510  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c518  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c520  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c528  ........
	defb 0e6h,0e6h,0e6h,0e6h,0e6h,0e6h,0e6h,0e6h	; c530  ........
	defb 016h,016h,016h,046h,016h,016h,056h,016h	; c538  ...F..V.
	defb 046h,0c6h,016h,016h,016h,046h,016h,016h	; c540  F....F..
	defb 046h,016h,016h,016h,056h,046h,016h,016h	; c548  F...VF..
	defb 016h,016h,016h,016h,046h,046h,016h,016h	; c550  ....FF..
	defb 0c6h,016h,016h,016h,056h,016h,046h,016h	; c558  ....V.F.
	defb 0c6h,016h,056h,016h,056h,016h,046h,016h	; c560  ..V.V.F.
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c568  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c570  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c578  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c580  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; c588  ........
	defb 016h,0e6h,016h,0e6h,016h,0e6h,0e6h,0e6h	; c590  ........
	defb 0e6h,0e6h,0e6h,0e6h,0e6h,0e6h,0e6h,0e6h	; c598  ........
	defb 086h,016h,016h,086h,086h,086h,086h,086h	; c5a0  ........
	defb 016h,0e6h,016h,0e6h,016h,0e6h,0e6h,0e6h	; c5a8  ........
	defb 0e6h,0e6h,0e1h,0e6h,0e6h,0e6h,0e6h,016h	; c5b0  ........
	defb 006h,006h,006h,006h,006h,001h,006h,006h	; c5b8  ........
	defb 0efh,0efh,0efh,0efh,0efh,0efh,0efh,0efh	; c5c0  ........
	defb 0efh,0efh,0efh,0efh,0efh,0efh,0efh,0efh	; c5c8  ........
	defb 0efh,0efh,0efh,0efh,0efh,0efh,0efh,0efh	; c5d0  ........
	defb 0efh,0efh,0efh,0efh,0efh,0efh,0efh,0efh	; c5d8  ........
	defb 0efh,0efh,0efh,0efh,0efh,0efh,0efh,0efh	; c5e0  ........
	defb 0efh,0efh,0efh,0efh,0efh,0efh,0efh,0efh	; c5e8  ........
	defb 0efh,0efh,0efh,0efh,0efh,0efh,0efh,0efh	; c5f0  ........
	defb 0efh,0efh,0efh,0efh,0efh,0efh,0efh,0efh	; c5f8  ........
	defb 0efh,0efh,0efh,0efh,0efh,0efh,0efh,0efh	; c600  ........
	defb 0efh,0efh,0efh,0efh,0efh,0efh,0efh,0efh	; c608  ........
	defb 0efh,0efh,0efh,0efh,0efh,0efh,0efh,0efh	; c610  ........
	defb 0efh,0efh,0efh,0efh,0efh,0efh,0efh,0efh	; c618  ........
	defb 0efh,0efh,0efh,0efh,0efh,0efh,0efh,0efh	; c620  ........
	defb 01eh,01eh,01eh,061h,067h,067h,067h,067h	; c628  ...agggg
	defb 067h,067h,067h,067h,067h,061h,01eh,01eh	; c630  ggggga..
	defb 01eh,01eh,01eh,06eh,067h,067h,067h,067h	; c638  ...ngggg
	defb 067h,067h,067h,067h,067h,06eh,01eh,01eh	; c640  gggggn..
	defb 01eh,01eh,01eh,061h,067h,067h,067h,067h	; c648  ...agggg
	defb 067h,067h,067h,067h,067h,061h,01eh,01eh	; c650  ggggga..
	defb 0efh,0efh,0efh,0efh,0efh,0efh,0efh,0efh	; c658  ........
	defb 0efh,0efh,0efh,0efh,0efh,0efh,0efh,0efh	; c660  ........
	defb 0efh,0efh,0efh,0efh,0efh,0efh,0efh,0efh	; c668  ........
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; c670  @@@@@@@@
	defb 0f0h,0f0h,0f0h,0f0h,0f7h,0f7h,0f0h,0f0h	; c678  ........
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; c680  ........
	defb 0c0h,080h,080h,080h,08fh,08fh,080h,080h	; c688  ........
	defb 060h,0f0h,0f0h,0f0h,0f0h,0f8h,0f8h,0f8h	; c690  `.......
	defb 0f8h,0f8h,0f8h,0f8h,0f0h,0f0h,0f0h,0f0h	; c698  ........
	defb 0e0h,0e0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; c6a0  ........
	defb 010h,01fh,010h,010h,010h,010h,010h,010h	; c6a8  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; c6b0  ........
	defb 060h,060h,060h,060h,060h,060h,060h,060h	; c6b8  ````````
	defb 0a0h,0a0h,0a0h,060h,0a0h,08fh,08fh,08fh	; c6c0  ...`....
	defb 08fh,08fh,08fh,0a0h,0a0h,060h,010h,0b0h	; c6c8  .....`..
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f1h	; c6d0  ........
	defb 0f1h,0f0h,0f0h,0f0h,0f0h,0f0h,010h,010h	; c6d8  ........
	defb 090h,090h,090h,010h,010h,010h,010h,010h	; c6e0  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; c6e8  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; c6f0  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; c6f8  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; c700  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; c708  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; c710  ........
	defb 0f0h,0f0h,010h,0f1h,0f1h,010h,0f0h,0f0h	; c718  ........
	defb 0a0h,0a0h,0a1h,0a1h,0a1h,0a1h,0a1h,010h	; c720  ........
	defb 0a0h,0a0h,0a1h,0a1h,0a1h,011h,0a0h,0a0h	; c728  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; c730  ........
	defb 04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh	; c738  NNNNNNNN
	defb 041h,041h,041h,041h,041h,041h,041h,041h	; c740  AAAAAAAA
	defb 041h,041h,041h,041h,041h,041h,041h,041h	; c748  AAAAAAAA
	defb 041h,041h,041h,041h,041h,041h,041h,041h	; c750  AAAAAAAA
	defb 041h,041h,041h,041h,041h,041h,041h,041h	; c758  AAAAAAAA
	defb 04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh	; c760  NNNNNNNN
	defb 04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh	; c768  NNNNNNNN
	defb 04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh	; c770  NNNNNNNN
	defb 04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh	; c778  NNNNNNNN
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; c780  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; c788  ........
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; c790  @@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; c798  @@@@@@@@
	defb 069h,069h,069h,069h,069h,069h,069h,069h	; c7a0  iiiiiiii
	defb 069h,069h,069h,069h,069h,069h,069h,069h	; c7a8  iiiiiiii
	defb 041h,041h,041h,041h,041h,041h,041h,041h	; c7b0  AAAAAAAA
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; c7b8  ........
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; c7c0  @@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; c7c8  @@@@@@@@
	defb 011h,011h,011h,011h,011h,011h,011h,011h	; c7d0  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; c7d8  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; c7e0  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; c7e8  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; c7f0  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; c7f8  ........

; ----------------------------------------------------------------------
; DATOS dibujo_casa: sus dibujos
;   0xc800..0xd000  (2048 bytes)
DATA_dibujo_casa:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c800  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c808  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c810  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c818  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c820  ........
	defb 0ffh,080h,080h,080h,080h,080h,080h,080h	; c828  ........
	defb 080h,080h,080h,080h,080h,080h,080h,0ffh	; c830  ........
	defb 0ffh,001h,001h,001h,001h,001h,001h,001h	; c838  ........
	defb 001h,001h,001h,001h,001h,001h,001h,0ffh	; c840  ........
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h	; c848  ........
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh	; c850  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; c858  ........
	defb 001h,001h,001h,001h,001h,001h,001h,001h	; c860  ........
	defb 000h,000h,03eh,03eh,03eh,03eh,000h,000h	; c868  ..>>>>..
	defb 000h,03ch,03ch,03ch,03ch,03ch,03ch,000h	; c870  .<<<<<<.
	defb 000h,024h,024h,004h,004h,074h,070h,000h	; c878  .$$..tp.
	defb 0ffh,000h,0ffh,000h,0ffh,018h,000h,000h	; c880  ........
	defb 0ffh,09fh,09fh,08fh,0bfh,0bfh,09ch,098h	; c888  ........
	defb 0ffh,0f9h,0f9h,0f1h,0fdh,0fdh,039h,019h	; c890  ......9.
	defb 098h,09ch,0bfh,0bfh,08fh,09fh,09fh,0ffh	; c898  ........
	defb 019h,039h,0fdh,0fdh,0f1h,0f9h,0f9h,0ffh	; c8a0  .9......
	defb 000h,000h,018h,0ffh,000h,0ffh,000h,0ffh	; c8a8  ........
	defb 0a8h,0a8h,0a8h,0ach,0ach,0a8h,0a8h,0a8h	; c8b0  ........
	defb 080h,080h,08ch,0efh,0ffh,0feh,0fch,0fch	; c8b8  ........
	defb 0fch,0fch,0feh,0ffh,0efh,08ch,080h,080h	; c8c0  ........
	defb 0bfh,0bfh,0bfh,080h,0ffh,080h,080h,080h	; c8c8  ........
	defb 080h,080h,080h,080h,0ffh,000h,000h,000h	; c8d0  ........
	defb 0ffh,000h,000h,007h,00fh,00fh,00fh,00fh	; c8d8  ........
	defb 0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c8e0  ........
	defb 0ffh,000h,000h,0e0h,0f0h,0f0h,0f0h,0f0h	; c8e8  ........
	defb 0fdh,0fdh,0fdh,001h,0ffh,001h,001h,001h	; c8f0  ........
	defb 001h,001h,001h,001h,0ffh,000h,000h,000h	; c8f8  ........
	defb 0fch,0fch,0fch,0ffh,000h,0ffh,082h,082h	; c900  ........
	defb 000h,000h,000h,0ffh,0feh,001h,000h,000h	; c908  ........
	defb 03fh,03fh,03fh,0ffh,0feh,003h,001h,000h	; c910  ???.....
	defb 082h,082h,081h,0beh,0feh,0c2h,082h,082h	; c918  ........
	defb 000h,000h,022h,00ch,000h,000h,000h,000h	; c920  ..".....
	defb 0feh,081h,082h,082h,082h,082h,0ffh,0ffh	; c928  ........
	defb 000h,022h,00ch,000h,000h,000h,001h,0ffh	; c930  ."......
	defb 082h,082h,083h,082h,082h,082h,082h,0c2h	; c938  ........
	defb 000h,00fh,01fh,018h,00fh,01fh,03fh,03fh	; c940  ......??
	defb 000h,0f0h,0f8h,018h,0f0h,0f8h,0fch,0fch	; c948  ........
	defb 03fh,03fh,01fh,00fh,018h,01fh,00fh,000h	; c950  ??......
	defb 0fch,0fch,0f8h,0f0h,018h,0f8h,0f0h,000h	; c958  ........
	defb 000h,000h,003h,037h,07fh,06fh,06fh,06fh	; c960  ...7.ooo
	defb 06fh,06fh,06fh,07fh,037h,003h,000h,000h	; c968  ooo.7...
	defb 000h,000h,0c0h,0ech,0feh,0f6h,0f6h,0f6h	; c970  ........
	defb 0f6h,0f6h,0f6h,0feh,0ech,0c0h,000h,000h	; c978  ........
	defb 000h,03ch,066h,066h,066h,066h,03ch,000h	; c980  .<ffff<.
	defb 000h,038h,018h,018h,018h,018h,018h,000h	; c988  .8......
	defb 000h,07ch,006h,03ch,060h,060h,07eh,000h	; c990  .|.<``~.
	defb 000h,07ch,006h,03ch,006h,006h,07ch,000h	; c998  .|.<..|.
	defb 000h,006h,066h,066h,07eh,006h,006h,000h	; c9a0  ..ff~...
	defb 000h,07ch,060h,07ch,006h,006h,07ch,000h	; c9a8  .|`|..|.
	defb 000h,03ch,060h,07ch,066h,066h,03ch,000h	; c9b0  .<`|ff<.
	defb 000h,07eh,006h,00ch,018h,018h,018h,000h	; c9b8  .~......
	defb 000h,03ch,066h,03ch,066h,066h,03ch,000h	; c9c0  .<f<ff<.
	defb 000h,03ch,066h,066h,03eh,006h,03ch,000h	; c9c8  .<ff>.<.
	defb 088h,022h,088h,022h,088h,022h,088h,022h	; c9d0  ."."."."
	defb 001h,083h,045h,0abh,055h,0bbh,07dh,0ffh	; c9d8  ..E.U.}.
	defb 000h,000h,038h,07ch,05ch,04ch,038h,000h	; c9e0  ..8|\L8.
	defb 000h,038h,044h,092h,0beh,092h,044h,038h	; c9e8  .8D...D8
	defb 000h,03ch,066h,00ch,018h,000h,018h,000h	; c9f0  .<f.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c9f8  ........
	defb 001h,083h,045h,0abh,055h,0bbh,07dh,0ffh	; ca00  ..E.U.}.
	defb 000h,03ch,066h,066h,066h,07eh,066h,000h	; ca08  .<fff~f.
	defb 000h,07ch,066h,07ch,066h,066h,07ch,000h	; ca10  .|f|ff|.
	defb 000h,03eh,060h,060h,060h,060h,03eh,000h	; ca18  .>````>.
	defb 000h,078h,06ch,066h,066h,06ch,078h,000h	; ca20  .xlfflx.
	defb 000h,07eh,060h,07eh,060h,060h,07eh,000h	; ca28  .~`~``~.
	defb 000h,07eh,060h,060h,07ch,060h,060h,000h	; ca30  .~``|``.
	defb 000h,03ch,060h,06eh,066h,066h,03eh,000h	; ca38  .<`nff>.
	defb 000h,066h,066h,07eh,066h,066h,066h,000h	; ca40  .ff~fff.
	defb 000h,018h,018h,018h,018h,018h,018h,000h	; ca48  ........
	defb 000h,018h,018h,018h,018h,038h,070h,000h	; ca50  .....8p.
	defb 000h,066h,066h,07ch,06ch,066h,066h,000h	; ca58  .ff|lff.
	defb 000h,060h,060h,060h,060h,060h,07eh,000h	; ca60  .`````~.
	defb 000h,046h,06eh,07eh,056h,046h,046h,000h	; ca68  .Fn~VFF.
	defb 000h,066h,076h,07eh,06eh,066h,066h,000h	; ca70  .fv~nff.
	defb 000h,03ch,066h,066h,066h,066h,03ch,000h	; ca78  .<ffff<.
	defb 000h,07ch,066h,066h,07ch,060h,060h,000h	; ca80  .|ff|``.
	defb 093h,0c6h,040h,01eh,09bh,01bh,05eh,0c0h	; ca88  ..@...^.
	defb 000h,07ch,066h,066h,07ch,066h,066h,000h	; ca90  .|ff|ff.
	defb 000h,03eh,060h,03ch,00eh,00eh,07ch,000h	; ca98  .>`<..|.
	defb 000h,07eh,018h,018h,018h,018h,018h,000h	; caa0  .~......
	defb 000h,066h,066h,066h,066h,066h,03ch,000h	; caa8  .fffff<.
	defb 000h,066h,066h,066h,066h,03ch,018h,000h	; cab0  .ffff<..
	defb 000h,056h,056h,056h,056h,07eh,02ch,000h	; cab8  .VVVV~,.
	defb 093h,0c6h,000h,039h,06dh,06dh,038h,000h	; cac0  ...9mm8.
	defb 093h,0c6h,000h,0b6h,0b6h,0b6h,0dch,000h	; cac8  ........
	defb 093h,0c6h,000h,0c9h,0e8h,0dah,0cbh,001h	; cad0  ........
	defb 000h,07eh,05ah,07eh,07eh,05ah,07eh,000h	; cad8  .~Z~~Z~.
	defb 000h,018h,018h,018h,018h,000h,018h,000h	; cae0  ........
	defb 000h,000h,000h,07eh,000h,000h,000h,000h	; cae8  ...~....
	defb 000h,000h,018h,000h,000h,018h,000h,000h	; caf0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; caf8  ........
	defb 03ch,07eh,0c3h,081h,0c3h,07eh,03ch,07eh	; cb00  <~...~<~
	defb 000h,036h,0b6h,0feh,0feh,0feh,000h,000h	; cb08  .6......
	defb 000h,07eh,03ch,01fh,009h,000h,000h,000h	; cb10  .~<.....
	defb 000h,000h,000h,000h,0c0h,070h,01ch,007h	; cb18  .....p..
	defb 018h,03ch,018h,03ch,07eh,042h,081h,089h	; cb20  .<.<~B..
	defb 099h,099h,052h,03ch,07eh,0ffh,0ffh,000h	; cb28  ..R<~...
	defb 000h,000h,018h,018h,018h,0ffh,0ffh,018h	; cb30  ........
	defb 018h,018h,018h,018h,018h,018h,018h,018h	; cb38  ........
	defb 02ah,014h,028h,008h,005h,002h,000h,000h	; cb40  *.(.....
	defb 000h,038h,07ch,0feh,0feh,0fah,074h,038h	; cb48  .8|...t8
	defb 018h,020h,07eh,0ffh,0beh,0deh,0fch,078h	; cb50  . ~....x
	defb 006h,002h,0feh,0feh,0beh,0deh,07eh,03ch	; cb58  ......~<
	defb 000h,060h,07fh,07fh,062h,001h,000h,000h	; cb60  .`..b...
	defb 000h,01ch,0feh,0feh,078h,0f0h,078h,03ch	; cb68  ....x.x<
	defb 000h,000h,000h,07fh,03fh,000h,000h,000h	; cb70  ....?...
	defb 000h,000h,010h,0e0h,0e0h,010h,000h,000h	; cb78  ........
	defb 07fh,0c4h,084h,084h,084h,087h,084h,084h	; cb80  ........
	defb 0ffh,000h,000h,000h,000h,0ffh,000h,000h	; cb88  ........
	defb 0feh,023h,021h,021h,021h,0e1h,021h,021h	; cb90  .#!!!.!!
	defb 084h,084h,084h,084h,084h,084h,084h,084h	; cb98  ........
	defb 021h,021h,021h,021h,021h,021h,021h,021h	; cba0  !!!!!!!!
	defb 084h,084h,087h,084h,084h,084h,0c4h,07fh	; cba8  ........
	defb 000h,000h,0ffh,000h,000h,000h,000h,0ffh	; cbb0  ........
	defb 021h,021h,0e1h,021h,021h,021h,023h,0feh	; cbb8  !!.!!!#.
	defb 07fh,0c0h,080h,080h,080h,0ffh,084h,084h	; cbc0  ........
	defb 0feh,003h,001h,001h,001h,0ffh,021h,021h	; cbc8  ......!!
	defb 084h,084h,0ffh,080h,080h,080h,0c0h,07fh	; cbd0  ........
	defb 021h,021h,0ffh,001h,001h,001h,003h,0feh	; cbd8  !!......
	defb 000h,04fh,05fh,05fh,00fh,07fh,000h,0c0h	; cbe0  .O__....
	defb 000h,0f2h,0f8h,0fah,0f0h,0feh,000h,003h	; cbe8  ........
	defb 000h,04ch,05eh,05eh,05eh,05eh,05eh,05eh	; cbf0  .L^^^^^^
	defb 05eh,04ch,040h,05eh,040h,05ah,000h,003h	; cbf8  ^L@^@Z..
	defb 0d5h,0eah,0b5h,0eah,0bdh,0eeh,0bbh,0eeh	; cc00  ........
	defb 0bbh,0eeh,0bbh,0eeh,0bbh,0eeh,000h,000h	; cc08  ........
	defb 054h,0a8h,054h,0a8h,054h,0a8h,054h,0a8h	; cc10  T.T.T.T.
	defb 0d4h,0e8h,0b4h,0e8h,0bch,0ech,000h,000h	; cc18  ........
	defb 02ah,015h,02ah,015h,02ah,015h,02ah,015h	; cc20  *.*.*.*.
	defb 02bh,016h,02bh,01eh,03bh,02eh,000h,000h	; cc28  +.+.;...
	defb 0abh,056h,0abh,05eh,0bbh,06eh,0bbh,0eeh	; cc30  .V.^.n..
	defb 000h,000h,088h,022h,088h,022h,088h,022h	; cc38  ..."."."
	defb 089h,022h,08dh,02ah,095h,02ah,0d5h,0aah	; cc40  .".*.*..
	defb 000h,000h,08ch,028h,094h,028h,0d4h,0a8h	; cc48  ...(.(..
	defb 000h,000h,028h,012h,028h,016h,02ah,015h	; cc50  ..(.(.*.
	defb 088h,062h,0a8h,052h,0a8h,056h,0aah,055h	; cc58  .b.R.V.U
	defb 0ffh,0eeh,0bbh,0eeh,0bbh,0eeh,0bbh,0eeh	; cc60  ........
	defb 088h,022h,088h,022h,088h,022h,088h,0ffh	; cc68  ."."."..
	defb 0d5h,0aah,0d5h,0aah,0d5h,0aah,0d5h,0aah	; cc70  ........
	defb 0abh,055h,0abh,055h,0abh,055h,0abh,055h	; cc78  .U.U.U.U
	defb 000h,000h,022h,0ffh,0ffh,0ffh,0ffh,0ffh	; cc80  ..".....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ddh,000h,000h	; cc88  ........
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; cc90  ........
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h	; cc98  ........
	defb 000h,000h,022h,0ffh,0ffh,0ffh,0ffh,0ffh	; cca0  ..".....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ddh,000h,000h	; cca8  ........
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; ccb0  ........
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h	; ccb8  ........
	defb 003h,003h,003h,003h,003h,003h,003h,003h	; ccc0  ........
	defb 000h,000h,06ch,06ch,06ch,06ch,06ch,06ch	; ccc8  ..llllll
	defb 06ch,06ch,06ch,06ch,06ch,06ch,06ch,06ch	; ccd0  llllllll
	defb 06ch,06ch,06ch,06ch,06ch,06ch,000h,000h	; ccd8  llllll..
	defb 000h,000h,03bh,03bh,03bh,03bh,03bh,03bh	; cce0  ..;;;;;;
	defb 03bh,03bh,03bh,03bh,03bh,03bh,03bh,03bh	; cce8  ;;;;;;;;
	defb 03bh,03bh,03bh,03bh,03bh,03bh,000h,000h	; ccf0  ;;;;;;..
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h	; ccf8  ........
	defb 000h,000h,02ah,02ah,000h,02ah,02ah,000h	; cd00  ..**.**.
	defb 000h,000h,0aah,0aah,000h,094h,094h,000h	; cd08  ........
	defb 000h,000h,0d4h,0d4h,000h,0b4h,0b4h,000h	; cd10  ........
	defb 015h,015h,000h,02ah,02ah,02ah,000h,000h	; cd18  ...***..
	defb 056h,056h,000h,0aah,0aah,0aah,000h,000h	; cd20  VV......
	defb 0ach,0ach,000h,0d4h,0d4h,0d4h,000h,000h	; cd28  ........
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; cd30  ........
	defb 000h,000h,036h,036h,036h,036h,036h,036h	; cd38  ..666666
	defb 036h,036h,036h,036h,036h,036h,036h,036h	; cd40  66666666
	defb 036h,036h,036h,036h,036h,036h,000h,000h	; cd48  666666..
	defb 000h,000h,0dch,0dch,0dch,0dch,0dch,0dch	; cd50  ........
	defb 0dch,0dch,0dch,0dch,0dch,0dch,0dch,0dch	; cd58  ........
	defb 0dch,0dch,0dch,0dch,0dch,0dch,000h,000h	; cd60  ........
	defb 000h,000h,0ffh,001h,001h,001h,001h,005h	; cd68  ........
	defb 000h,000h,000h,000h,000h,0ffh,000h,000h	; cd70  ........
	defb 005h,001h,001h,001h,001h,0ffh,000h,000h	; cd78  ........
	defb 000h,000h,0ffh,000h,000h,000h,000h,040h	; cd80  .......@
	defb 040h,000h,000h,000h,000h,0ffh,000h,000h	; cd88  @.......
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh	; cd90  ........
	defb 0ffh,0ffh,001h,001h,001h,001h,001h,001h	; cd98  ........
	defb 000h,000h,0ffh,000h,000h,000h,000h,000h	; cda0  ........
	defb 001h,001h,001h,001h,001h,001h,0ffh,0ffh	; cda8  ........
	defb 001h,001h,001h,001h,001h,001h,001h,001h	; cdb0  ........
	defb 001h,001h,001h,001h,001h,001h,001h,001h	; cdb8  ........
	defb 040h,040h,040h,040h,040h,07fh,000h,0ffh	; cdc0  @@@@@...
	defb 002h,002h,002h,00ah,002h,0feh,000h,0ffh	; cdc8  ........
	defb 000h,03fh,07fh,07fh,07fh,060h,03fh,000h	; cdd0  .?...`?.
	defb 000h,0fch,0feh,0fah,0f2h,006h,0fch,000h	; cdd8  ........
	defb 000h,03eh,03ah,03ah,03ah,022h,03eh,000h	; cde0  .>:::">.
	defb 001h,0fdh,005h,015h,005h,005h,005h,005h	; cde8  ........
	defb 005h,005h,005h,005h,005h,005h,0fdh,001h	; cdf0  ........
	defb 001h,001h,001h,001h,001h,001h,001h,001h	; cdf8  ........
	defb 000h,000h,000h,07eh,000h,07eh,000h,0ffh	; ce00  ...~.~..
	defb 081h,041h,021h,011h,009h,005h,003h,0ffh	; ce08  .A!.....
	defb 000h,03ch,06ah,056h,06ah,056h,03ch,000h	; ce10  .<jVjV<.
	defb 000h,03ch,06eh,046h,046h,05fh,046h,046h	; ce18  .<nFF_FF
	defb 046h,046h,05fh,046h,046h,06eh,03ch,000h	; ce20  FF_FFn<.
	defb 0ffh,0eeh,0bbh,01fh,0f8h,0e0h,0c0h,0c0h	; ce28  ........
	defb 0c0h,0c0h,0c0h,0e0h,0f8h,01fh,000h,000h	; ce30  ........
	defb 0ffh,0eeh,0bbh,0ffh,000h,000h,000h,000h	; ce38  ........
	defb 000h,000h,000h,000h,000h,0ffh,000h,000h	; ce40  ........
	defb 0ffh,0eeh,0bbh,0f8h,01fh,007h,003h,003h	; ce48  ........
	defb 003h,003h,003h,007h,01fh,0f8h,000h,000h	; ce50  ........
	defb 000h,03ch,07eh,05eh,05eh,06ah,03ch,000h	; ce58  .<~^^j<.
	defb 000h,000h,010h,050h,050h,050h,000h,000h	; ce60  ...PPP..
	defb 000h,000h,018h,03ch,034h,018h,000h,000h	; ce68  ...<4...
	defb 088h,022h,088h,022h,088h,022h,088h,022h	; ce70  ."."."."
	defb 03ch,07eh,0ffh,0ffh,0fbh,0e7h,07eh,03ch	; ce78  <~....~<
	defb 001h,001h,002h,006h,00ah,014h,014h,024h	; ce80  .......$
	defb 024h,066h,0ffh,0ffh,0ddh,099h,0ffh,066h	; ce88  $f.....f
	defb 03ch,03ch,03ch,07eh,07eh,0ffh,0e7h,0e7h	; ce90  <<<~~...
	defb 081h,081h,0e7h,0e7h,0ffh,0ffh,0ffh,07eh	; ce98  .......~
	defb 088h,021h,048h,024h,048h,090h,048h,000h	; cea0  .!H$H.H.
	defb 078h,087h,0fdh,0fdh,0ffh,0feh,0fch,078h	; cea8  x......x
	defb 000h,07eh,03ch,01fh,009h,000h,000h,000h	; ceb0  .~<.....
	defb 000h,000h,000h,000h,0c0h,070h,01ch,007h	; ceb8  .....p..
	defb 018h,03ch,018h,03ch,07eh,042h,081h,089h	; cec0  .<.<~B..
	defb 099h,099h,052h,03ch,07eh,0ffh,0ffh,000h	; cec8  ..R<~...
	defb 000h,000h,018h,018h,018h,0ffh,0ffh,018h	; ced0  ........
	defb 018h,018h,018h,018h,018h,018h,018h,018h	; ced8  ........
	defb 02ah,014h,028h,008h,005h,002h,000h,000h	; cee0  *.(.....
	defb 000h,038h,07ch,0feh,0feh,0fah,074h,038h	; cee8  .8|...t8
	defb 018h,020h,07eh,0ffh,0beh,0deh,0fch,078h	; cef0  . ~....x
	defb 006h,002h,0feh,0feh,0beh,0deh,07eh,03ch	; cef8  ......~<
	defb 000h,060h,07fh,07fh,062h,001h,000h,000h	; cf00  .`..b...
	defb 000h,01ch,0feh,0feh,078h,0f0h,078h,03ch	; cf08  ....x.x<
	defb 000h,000h,000h,07fh,03fh,000h,000h,000h	; cf10  ....?...
	defb 000h,000h,010h,0e0h,0e0h,010h,000h,000h	; cf18  ........
	defb 03ch,07eh,0c3h,081h,0c3h,07eh,03ch,07eh	; cf20  <~...~<~
	defb 000h,036h,0b6h,0feh,0feh,0feh,000h,000h	; cf28  .6......
	defb 041h,022h,014h,008h,014h,022h,041h,080h	; cf30  A"..."A.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf38  ........
	defb 0f0h,0f0h,0f0h,0f9h,0f9h,0f9h,0ffh,0ffh	; cf40  ........
	defb 0ffh,0ffh,0f9h,0f9h,0f9h,0f0h,0f0h,0f0h	; cf48  ........
	defb 01fh,003h,003h,01fh,0ffh,0ffh,0ffh,0ffh	; cf50  ........
	defb 0f8h,0c0h,0c0h,0f8h,0ffh,0ffh,0ffh,0ffh	; cf58  ........
	defb 0f9h,0f0h,0f9h,0ffh,0ffh,0ffh,0ffh,0ffh	; cf60  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f9h,0f0h,0f9h	; cf68  ........
	defb 0bfh,01fh,01fh,0bfh,0ffh,0ffh,0ffh,0ffh	; cf70  ........
	defb 0fdh,0f8h,0f8h,0fdh,0ffh,0ffh,0ffh,0ffh	; cf78  ........
	defb 0aah,000h,0aah,000h,0aah,000h,0aah,000h	; cf80  ........
	defb 0aah,014h,0aah,055h,0aah,014h,0aah,000h	; cf88  ...U....
	defb 088h,022h,088h,022h,088h,022h,088h,022h	; cf90  ."."."."
	defb 088h,022h,088h,022h,088h,022h,088h,022h	; cf98  ."."."."
	defb 0ffh,018h,05ah,018h,018h,018h,05ah,018h	; cfa0  ..Z...Z.
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h	; cfa8  ........
	defb 088h,022h,088h,022h,088h,022h,088h,022h	; cfb0  ."."."."
	defb 055h,0aah,055h,0aah,055h,0aah,055h,0aah	; cfb8  U.U.U.U.
	defb 088h,022h,088h,022h,088h,022h,088h,022h	; cfc0  ."."."."
	defb 093h,0c6h,06ch,039h,09ch,036h,063h,0c9h	; cfc8  ..l9.6c.
	defb 0aah,000h,0aah,000h,0aah,000h,0aah,000h	; cfd0  ........
	defb 001h,00ah,015h,02fh,05fh,03fh,07fh,07fh	; cfd8  .../_?..
	defb 0ffh,0ffh,07fh,07fh,03fh,01fh,00fh,001h	; cfe0  ....?...
	defb 080h,050h,0a8h,0f4h,0fah,0fch,0feh,0feh	; cfe8  .P......
	defb 0ffh,0ffh,0feh,0feh,0fch,0f8h,0f0h,080h	; cff0  ........
	defb 05ah,0a5h,05ah,0ffh,0ffh,0ffh,0ffh,0ffh	; cff8  Z.Z.....

; ----------------------------------------------------------------------
; DATOS color_jardin: los colores de las letras del jardin
;   0xd000..0xd800  (2048 bytes)
DATA_color_jardin:
	defb 088h,088h,088h,088h,088h,088h,088h,088h	; d000  ........
	defb 0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h	; d008  ........
	defb 02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch	; d010  ,,,,,,,,
	defb 02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch	; d018  ,,,,,,,,
	defb 023h,02ch,023h,02ch,023h,02ch,023h,02ch	; d020  #,#,#,#,
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; d028  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; d030  ........
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; d038  aaaaaaaa
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; d040  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; d048  ........
	defb 016h,018h,018h,018h,019h,019h,019h,019h	; d050  ........
	defb 016h,018h,018h,018h,019h,019h,019h,019h	; d058  ........
	defb 016h,018h,018h,018h,019h,019h,019h,019h	; d060  ........
	defb 016h,016h,016h,016h,016h,018h,018h,018h	; d068  ........
	defb 018h,018h,018h,016h,016h,016h,016h,016h	; d070  ........
	defb 019h,019h,019h,018h,018h,016h,016h,016h	; d078  ........
	defb 091h,019h,019h,018h,018h,016h,016h,016h	; d080  ........
	defb 018h,018h,018h,018h,016h,016h,016h,016h	; d088  ........
	defb 016h,018h,018h,018h,019h,019h,019h,019h	; d090  ........
	defb 091h,019h,019h,018h,018h,016h,016h,016h	; d098  ........
	defb 018h,018h,018h,018h,016h,016h,016h,016h	; d0a0  ........
	defb 016h,016h,016h,016h,016h,018h,018h,018h	; d0a8  ........
	defb 016h,016h,016h,016h,016h,016h,018h,019h	; d0b0  ........
	defb 018h,018h,018h,016h,016h,016h,016h,016h	; d0b8  ........
	defb 016h,016h,016h,016h,016h,016h,018h,019h	; d0c0  ........
	defb 018h,018h,018h,016h,016h,016h,016h,016h	; d0c8  ........
	defb 0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h	; d0d0  ........
	defb 02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch	; d0d8  ,,,,,,,,
	defb 02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch	; d0e0  ,,,,,,,,
	defb 02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch	; d0e8  ,,,,,,,,
	defb 061h,061h,061h,061h,061h,062h,062h,062h	; d0f0  aaaaabbb
	defb 026h,026h,026h,023h,02ch,023h,02ch,023h	; d0f8  &&&#,#,#
	defb 06ch,06ch,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h	; d100  ll......
	defb 016h,016h,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h	; d108  ........
	defb 016h,016h,026h,026h,026h,026h,02ch,026h	; d110  ..&&&&,&
	defb 06ch,06ch,06ch,06ch,06ch,06ch,06ch,06ch	; d118  llllllll
	defb 026h,026h,026h,026h,026h,026h,026h,026h	; d120  &&&&&&&&
	defb 026h,026h,026h,026h,026h,026h,023h,023h	; d128  &&&&&&##
	defb 026h,026h,026h,026h,026h,026h,023h,023h	; d130  &&&&&&##
	defb 02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch	; d138  ,,,,,,,,
	defb 026h,026h,026h,026h,026h,026h,026h,026h	; d140  &&&&&&&&
	defb 026h,026h,026h,026h,026h,026h,026h,026h	; d148  &&&&&&&&
	defb 0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h	; d150  ........
	defb 06ch,06ch,06ch,06ch,06ch,06ch,06ch,06ch	; d158  llllllll
	defb 0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h	; d160  ........
	defb 06ch,06ch,06ch,06ch,02ch,02ch,02ch,02ch	; d168  llll,,,,
	defb 06ch,06ch,0c6h,0c6h,0c6h,0c6h,0c2h,0c2h	; d170  ll......
	defb 06ch,06ch,06ch,06ch,06ch,06ch,02ch,02ch	; d178  llllll,,
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; d180  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; d188  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; d190  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; d198  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; d1a0  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; d1a8  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; d1b0  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; d1b8  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; d1c0  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; d1c8  ........
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; d1d0  @@@@@@@@
	defb 019h,019h,019h,019h,019h,019h,019h,019h	; d1d8  ........
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; d1e0  ........
	defb 091h,091h,091h,091h,091h,091h,091h,091h	; d1e8  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d1f0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d1f8  ........
	defb 015h,015h,015h,015h,015h,015h,015h,015h	; d200  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d208  ........
	defb 0a1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d210  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d218  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d220  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d228  ........
	defb 0a1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d230  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d238  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d240  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d248  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d250  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d258  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d260  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d268  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d270  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d278  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d280  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d288  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d290  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d298  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d2a0  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d2a8  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d2b0  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d2b8  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d2c0  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d2c8  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d2d0  ........
	defb 0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; d2d8  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d2e0  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d2e8  ........
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; d2f0  ........
	defb 0b1h,0f1h,0f1h,0b1h,0b1h,0a1h,0a1h,0a1h	; d2f8  ........
	defb 0afh,0afh,0a1h,0a1h,0a1h,0a1h,0a1h,01fh	; d300  ........
	defb 0afh,0afh,0a1h,0a1h,0a1h,011h,0afh,0afh	; d308  ........
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; d310  ........
	defb 06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh	; d318  oooooooo
	defb 0afh,0afh,0afh,06fh,0afh,08fh,08fh,08fh	; d320  ...o....
	defb 08fh,08fh,08fh,0afh,0afh,06fh,01fh,0bfh	; d328  .....o..
	defb 0efh,0efh,0efh,0efh,0efh,0efh,0efh,0e1h	; d330  ........
	defb 0e1h,0efh,0efh,0efh,0efh,0efh,01fh,01fh	; d338  ........
	defb 09fh,09fh,09fh,0efh,0efh,0efh,01fh,01fh	; d340  ........
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; d348  ........
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; d350  ........
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; d358  ........
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; d360  ........
	defb 01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; d368  ........
	defb 07fh,07fh,07fh,04fh,07fh,07fh,07fh,07fh	; d370  ...O....
	defb 07fh,07fh,01fh,041h,071h,01fh,07fh,07fh	; d378  ...Aq...
	defb 018h,019h,019h,018h,018h,018h,018h,018h	; d380  ........
	defb 018h,018h,018h,018h,018h,018h,018h,018h	; d388  ........
	defb 019h,019h,019h,019h,019h,019h,019h,019h	; d390  ........
	defb 019h,019h,019h,019h,019h,019h,019h,019h	; d398  ........
	defb 019h,019h,019h,019h,019h,019h,019h,019h	; d3a0  ........
	defb 019h,019h,019h,018h,018h,018h,018h,018h	; d3a8  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; d3b0  ........
	defb 019h,019h,019h,019h,019h,019h,019h,019h	; d3b8  ........
	defb 019h,019h,019h,019h,019h,019h,019h,019h	; d3c0  ........
	defb 019h,019h,019h,019h,019h,019h,019h,019h	; d3c8  ........
	defb 019h,019h,019h,018h,018h,018h,018h,018h	; d3d0  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; d3d8  ........
	defb 019h,019h,019h,019h,019h,019h,019h,019h	; d3e0  ........
	defb 019h,019h,019h,019h,019h,019h,019h,019h	; d3e8  ........
	defb 019h,019h,019h,018h,018h,018h,018h,018h	; d3f0  ........
	defb 018h,018h,018h,018h,018h,018h,018h,018h	; d3f8  ........
	defb 016h,056h,056h,057h,057h,057h,057h,057h	; d400  .VVWWWWW
	defb 016h,056h,016h,056h,056h,056h,056h,056h	; d408  .V.VVVVV
	defb 065h,065h,065h,065h,065h,065h,065h,065h	; d410  eeeeeeee
	defb 061h,065h,065h,065h,065h,075h,075h,075h	; d418  aeeeeuuu
	defb 061h,061h,065h,061h,065h,065h,065h,065h	; d420  aaeaeeee
	defb 057h,067h,067h,067h,061h,067h,061h,061h	; d428  Wgggagaa
	defb 057h,057h,057h,067h,067h,067h,067h,061h	; d430  WWWgggga
	defb 067h,067h,067h,067h,067h,067h,067h,067h	; d438  gggggggg
	defb 076h,076h,076h,076h,076h,016h,016h,016h	; d440  vvvvv...
	defb 075h,075h,075h,075h,075h,076h,076h,016h	; d448  uuuuuvv.
	defb 061h,061h,061h,061h,061h,065h,065h,065h	; d450  aaaaaeee
	defb 061h,065h,065h,065h,065h,065h,075h,075h	; d458  aeeeeeuu
	defb 065h,065h,065h,065h,065h,065h,065h,065h	; d460  eeeeeeee
	defb 016h,056h,016h,056h,056h,056h,056h,056h	; d468  .V.VVVVV
	defb 016h,056h,056h,056h,056h,057h,057h,057h	; d470  .VVVVWWW
	defb 075h,075h,075h,075h,075h,076h,076h,016h	; d478  uuuuuvv.
	defb 076h,076h,076h,076h,076h,016h,016h,016h	; d480  vvvvv...
	defb 067h,067h,067h,067h,067h,067h,067h,061h	; d488  ggggggga
	defb 057h,057h,057h,067h,067h,067h,067h,061h	; d490  WWWgggga
	defb 057h,067h,067h,061h,061h,061h,061h,061h	; d498  Wggaaaaa
	defb 065h,075h,075h,075h,075h,075h,075h,075h	; d4a0  euuuuuuu
	defb 057h,057h,057h,057h,057h,057h,057h,067h	; d4a8  WWWWWWWg
	defb 057h,057h,057h,057h,057h,057h,057h,057h	; d4b0  WWWWWWWW
	defb 075h,075h,075h,075h,075h,075h,075h,075h	; d4b8  uuuuuuuu
	defb 075h,075h,075h,075h,075h,075h,075h,075h	; d4c0  uuuuuuuu
	defb 075h,075h,075h,075h,075h,075h,075h,075h	; d4c8  uuuuuuuu
	defb 057h,057h,057h,057h,057h,057h,057h,057h	; d4d0  WWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h	; d4d8  WWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h	; d4e0  WWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h	; d4e8  WWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h	; d4f0  WWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h	; d4f8  WWWWWWWW
	defb 075h,075h,075h,075h,075h,075h,075h,075h	; d500  uuuuuuuu
	defb 075h,075h,075h,075h,075h,075h,075h,075h	; d508  uuuuuuuu
	defb 075h,075h,075h,075h,075h,075h,075h,075h	; d510  uuuuuuuu
	defb 057h,057h,057h,057h,057h,057h,057h,057h	; d518  WWWWWWWW
	defb 057h,057h,057h,057h,057h,057h,057h,057h	; d520  WWWWWWWW
	defb 075h,075h,075h,075h,075h,075h,075h,075h	; d528  uuuuuuuu
	defb 016h,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; d530  ........
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; d538  ........
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; d540  ........
	defb 01eh,01eh,01eh,01eh,01eh,01eh,016h,016h	; d548  ........
	defb 019h,019h,019h,019h,019h,019h,019h,019h	; d550  ........
	defb 019h,019h,019h,019h,019h,019h,019h,019h	; d558  ........
	defb 019h,019h,019h,018h,018h,018h,018h,018h	; d560  ........
	defb 018h,018h,018h,018h,018h,018h,018h,018h	; d568  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; d570  ........
	defb 018h,018h,018h,018h,018h,018h,018h,018h	; d578  ........
	defb 018h,019h,019h,018h,018h,018h,018h,018h	; d580  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; d588  ........
	defb 018h,018h,018h,018h,018h,018h,018h,018h	; d590  ........
	defb 018h,019h,019h,018h,018h,018h,018h,018h	; d598  ........
	defb 019h,019h,019h,019h,019h,019h,019h,019h	; d5a0  ........
	defb 018h,018h,016h,016h,016h,016h,016h,016h	; d5a8  ........
	defb 019h,019h,019h,019h,019h,019h,019h,019h	; d5b0  ........
	defb 018h,018h,016h,016h,016h,016h,016h,016h	; d5b8  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; d5c0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d5c8  ........
	defb 02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch	; d5d0  ,,,,,,,,
	defb 026h,026h,026h,026h,026h,026h,026h,026h	; d5d8  &&&&&&&&
	defb 023h,02ch,023h,023h,02ch,02ch,02ch,02ch	; d5e0  #,##,,,,
	defb 023h,02ch,02ch,02ch,0c2h,0c2h,0c2h,0c1h	; d5e8  #,,,....
	defb 0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h	; d5f0  ........
	defb 0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c1h	; d5f8  ........
	defb 0c2h,0c2h,0c2h,0c2h,0c2h,0c6h,0c6h,0c6h	; d600  ........
	defb 0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h	; d608  ........
	defb 02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch	; d610  ,,,,,,,,
	defb 02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch	; d618  ,,,,,,,,
	defb 0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h	; d620  ........
	defb 032h,032h,032h,032h,0c2h,0c2h,0c2h,0c2h	; d628  2222....
	defb 0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h	; d630  ........
	defb 02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch	; d638  ,,,,,,,,
	defb 02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch	; d640  ,,,,,,,,
	defb 02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch	; d648  ,,,,,,,,
	defb 0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h	; d650  ........
	defb 02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch	; d658  ,,,,,,,,
	defb 032h,032h,032h,032h,032h,032h,032h,032h	; d660  22222222
	defb 036h,036h,036h,036h,036h,036h,036h,036h	; d668  66666666
	defb 0c2h,0c2h,0c2h,032h,032h,032h,032h,032h	; d670  ...22222
	defb 023h,023h,023h,023h,023h,063h,063h,063h	; d678  #####ccc
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; d680  ........
	defb 0c0h,080h,080h,080h,08fh,08fh,080h,080h	; d688  ........
	defb 060h,0f0h,0f0h,0f0h,0f0h,0f8h,0f8h,0f8h	; d690  `.......
	defb 0f8h,0f8h,0f8h,0f8h,0f0h,0f0h,0f0h,0f0h	; d698  ........
	defb 0e0h,0e0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; d6a0  ........
	defb 010h,01fh,010h,010h,010h,010h,010h,010h	; d6a8  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; d6b0  ........
	defb 060h,060h,060h,060h,060h,060h,060h,060h	; d6b8  ````````
	defb 0a0h,0a0h,0a0h,060h,0a0h,08fh,08fh,08fh	; d6c0  ...`....
	defb 08fh,08fh,08fh,0a0h,0a0h,060h,010h,0b0h	; d6c8  .....`..
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f1h	; d6d0  ........
	defb 0f1h,0f0h,0f0h,0f0h,0f0h,0f0h,010h,010h	; d6d8  ........
	defb 090h,090h,090h,010h,010h,010h,010h,010h	; d6e0  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; d6e8  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; d6f0  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; d6f8  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; d700  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; d708  ........
	defb 070h,070h,07fh,04fh,07fh,07fh,070h,070h	; d710  pp.O..pp
	defb 070h,070h,01fh,041h,071h,01fh,070h,070h	; d718  pp.Aq.pp
	defb 0a0h,0a0h,0a1h,0a1h,0a1h,0a1h,0a1h,010h	; d720  ........
	defb 0a0h,0a0h,0a1h,0a1h,0a1h,011h,0a0h,0a0h	; d728  ........
	defb 06eh,09eh,08eh,06eh,08eh,06eh,09eh,06eh	; d730  n..n.n.n
	defb 04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh	; d738  NNNNNNNN
	defb 041h,041h,041h,041h,041h,041h,041h,041h	; d740  AAAAAAAA
	defb 041h,041h,041h,041h,041h,041h,041h,041h	; d748  AAAAAAAA
	defb 041h,041h,041h,041h,041h,041h,041h,041h	; d750  AAAAAAAA
	defb 041h,041h,041h,041h,041h,041h,041h,041h	; d758  AAAAAAAA
	defb 04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh	; d760  NNNNNNNN
	defb 04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh	; d768  NNNNNNNN
	defb 04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh	; d770  NNNNNNNN
	defb 04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh	; d778  NNNNNNNN
	defb 061h,069h,061h,061h,069h,061h,061h,061h	; d780  aiaaiaaa
	defb 061h,06ah,061h,061h,069h,061h,06ah,061h	; d788  ajaaiaja
	defb 06ah,061h,061h,061h,061h,061h,061h,061h	; d790  jaaaaaaa
	defb 061h,061h,061h,061h,061h,061h,061h,061h	; d798  aaaaaaaa
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; d7a0  ........
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; d7a8  ........
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh	; d7b0  ........
	defb 01eh,01eh,01eh,01eh,016h,016h,016h,016h	; d7b8  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; d7c0  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; d7c8  ........
	defb 011h,011h,011h,011h,011h,011h,011h,011h	; d7d0  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; d7d8  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; d7e0  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; d7e8  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; d7f0  ........
	defb 016h,016h,016h,016h,016h,016h,016h,016h	; d7f8  ........

; ----------------------------------------------------------------------
; DATOS dibujo_jardin: sus dibujos
;   0xd800..0xe000  (2048 bytes)
DATA_dibujo_jardin:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d800  ........
	defb 037h,05fh,016h,02fh,015h,03fh,05bh,03eh	; d808  7_./.?[>
	defb 00fh,055h,007h,02ah,002h,045h,001h,024h	; d810  .U.*.E.$
	defb 0afh,0eeh,0d7h,0dfh,0bfh,0bbh,05fh,0f7h	; d818  ......_.
	defb 0dbh,0f7h,06ah,0ddh,0b6h,0fbh,0edh,0bfh	; d820  ..j.....
	defb 03fh,017h,053h,018h,011h,014h,09ah,00fh	; d828  ?.S.....
	defb 0f8h,0f0h,0f2h,0f0h,010h,010h,031h,0e0h	; d830  ......1.
	defb 0f8h,060h,083h,09fh,09dh,01eh,038h,033h	; d838  .`....83
	defb 0feh,0dfh,083h,001h,060h,0c0h,088h,081h	; d840  ....`...
	defb 000h,0f0h,0b8h,00ch,006h,086h,082h,006h	; d848  ........
	defb 007h,04fh,00ch,038h,078h,0e4h,0cdh,0d9h	; d850  .O.8x...
	defb 0cdh,088h,008h,000h,0c7h,08ch,08ch,000h	; d858  ........
	defb 018h,000h,000h,003h,000h,000h,000h,00eh	; d860  ........
	defb 006h,00eh,00ch,086h,0c6h,0e3h,063h,073h	; d868  ......cs
	defb 098h,09ch,08dh,0efh,0fbh,038h,01eh,007h	; d870  .....8..
	defb 018h,00fh,0c3h,0f0h,083h,031h,0f8h,0efh	; d878  .....1..
	defb 0fdh,080h,0b0h,03eh,00ch,000h,0f0h,0dfh	; d880  ...>....
	defb 031h,001h,067h,067h,0c6h,09ch,078h,0e0h	; d888  1.gg..x.
	defb 007h,008h,050h,013h,010h,020h,060h,0ceh	; d890  ..P.. `.
	defb 07dh,0c0h,090h,0aeh,0d4h,06dh,032h,01fh	; d898  }....m2.
	defb 031h,085h,073h,04bh,0a7h,01eh,0fch,0f0h	; d8a0  1.sK....
	defb 0e2h,030h,019h,08ch,006h,063h,02bh,073h	; d8a8  .0...c+s
	defb 000h,00eh,01bh,030h,020h,034h,060h,06eh	; d8b0  ...0 4`n
	defb 078h,070h,074h,060h,079h,03fh,00fh,000h	; d8b8  xpt`y?..
	defb 000h,0c0h,0b0h,008h,00ch,006h,042h,002h	; d8c0  ......B.
	defb 002h,0c6h,022h,002h,016h,05ch,0f8h,000h	; d8c8  .."..\..
	defb 01bh,036h,09bh,02fh,07dh,0beh,0edh,078h	; d8d0  .6./}..x
	defb 050h,08fh,03dh,05fh,0fbh,0ffh,0feh,0efh	; d8d8  P.=_....
	defb 00eh,0c3h,0f0h,0c8h,0fah,0b4h,0fdh,0eah	; d8e0  ........
	defb 0efh,0ffh,0dbh,07fh,03dh,01eh,014h,04ah	; d8e8  ....=..J
	defb 0ffh,0beh,0fbh,0ffh,0dfh,0fch,0fah,0f0h	; d8f0  ........
	defb 00fh,0ffh,0ffh,0deh,0fbh,077h,0feh,0efh	; d8f8  .....w..
	defb 00fh,001h,016h,02fh,015h,00fh,05ah,03fh	; d900  .../..Z?
	defb 010h,002h,0e0h,0f0h,0f8h,0fch,0feh,0feh	; d908  ........
	defb 004h,040h,007h,01fh,03fh,07fh,0fbh,0ffh	; d910  .@..?...
	defb 0ffh,0ffh,07fh,01fh,00fh,017h,007h,003h	; d918  ........
	defb 00fh,00fh,017h,01fh,03fh,03fh,05fh,0ffh	; d920  ....??_.
	defb 003h,00fh,01fh,03fh,07fh,07fh,0feh,0f7h	; d928  ...?....
	defb 003h,00fh,01fh,03fh,07fh,07fh,0f6h,0ddh	; d930  ...?....
	defb 0f7h,07dh,0ffh,0f6h,0dfh,0feh,07fh,0f6h	; d938  .}......
	defb 07fh,07fh,07fh,03fh,03dh,03bh,017h,00fh	; d940  ...?=;..
	defb 01fh,01fh,03fh,03fh,03fh,07fh,07fh,07fh	; d948  ..???...
	defb 053h,0feh,0e7h,07dh,0fbh,0deh,0ffh,077h	; d950  S..}...w
	defb 001h,001h,001h,003h,043h,023h,017h,00fh	; d958  ....C#..
	defb 0f8h,0f8h,0fch,0fch,0fch,0feh,0feh,0feh	; d960  ........
	defb 003h,005h,001h,001h,040h,010h,001h,044h	; d968  ....@..D
	defb 03fh,00fh,0f8h,0fch,0feh,0feh,05fh,03fh	; d970  ?....._?
	defb 03fh,00fh,007h,003h,001h,001h,040h,014h	; d978  ?.....@.
	defb 000h,03ch,066h,066h,066h,066h,03ch,000h	; d980  .<ffff<.
	defb 000h,038h,018h,018h,018h,018h,018h,000h	; d988  .8......
	defb 000h,07ch,006h,03ch,060h,060h,07eh,000h	; d990  .|.<``~.
	defb 000h,07ch,006h,03ch,006h,006h,07ch,000h	; d998  .|.<..|.
	defb 000h,006h,066h,066h,07eh,006h,006h,000h	; d9a0  ..ff~...
	defb 000h,07ch,060h,07ch,006h,006h,07ch,000h	; d9a8  .|`|..|.
	defb 000h,03ch,060h,07ch,066h,066h,03ch,000h	; d9b0  .<`|ff<.
	defb 000h,07eh,006h,00ch,018h,018h,018h,000h	; d9b8  .~......
	defb 000h,03ch,066h,03ch,066h,066h,03ch,000h	; d9c0  .<f<ff<.
	defb 000h,03ch,066h,066h,03eh,006h,03ch,000h	; d9c8  .<ff>.<.
	defb 088h,022h,088h,022h,088h,022h,088h,022h	; d9d0  ."."."."
	defb 001h,083h,045h,0abh,055h,0bbh,07dh,0ffh	; d9d8  ..E.U.}.
	defb 000h,000h,038h,07ch,05ch,04ch,038h,000h	; d9e0  ..8|\L8.
	defb 000h,038h,044h,092h,0beh,092h,044h,038h	; d9e8  .8D...D8
	defb 000h,03ch,066h,00ch,018h,000h,018h,000h	; d9f0  .<f.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d9f8  ........
	defb 001h,083h,045h,0abh,055h,0bbh,07dh,0ffh	; da00  ..E.U.}.
	defb 000h,03ch,066h,066h,066h,07eh,066h,000h	; da08  .<fff~f.
	defb 000h,07ch,066h,07ch,066h,066h,07ch,000h	; da10  .|f|ff|.
	defb 000h,03eh,060h,060h,060h,060h,03eh,000h	; da18  .>````>.
	defb 000h,078h,06ch,066h,066h,06ch,078h,000h	; da20  .xlfflx.
	defb 000h,07eh,060h,07eh,060h,060h,07eh,000h	; da28  .~`~``~.
	defb 000h,07eh,060h,060h,07ch,060h,060h,000h	; da30  .~``|``.
	defb 000h,03ch,060h,06eh,066h,066h,03eh,000h	; da38  .<`nff>.
	defb 000h,066h,066h,07eh,066h,066h,066h,000h	; da40  .ff~fff.
	defb 000h,018h,018h,018h,018h,018h,018h,000h	; da48  ........
	defb 000h,018h,018h,018h,018h,038h,070h,000h	; da50  .....8p.
	defb 000h,066h,066h,07ch,06ch,066h,066h,000h	; da58  .ff|lff.
	defb 000h,060h,060h,060h,060h,060h,07eh,000h	; da60  .`````~.
	defb 000h,046h,06eh,07eh,056h,046h,046h,000h	; da68  .Fn~VFF.
	defb 000h,066h,076h,07eh,06eh,066h,066h,000h	; da70  .fv~nff.
	defb 000h,03ch,066h,066h,066h,066h,03ch,000h	; da78  .<ffff<.
	defb 000h,07ch,066h,066h,07ch,060h,060h,000h	; da80  .|ff|``.
	defb 000h,03ch,066h,066h,07eh,066h,03fh,000h	; da88  .<ff~f?.
	defb 000h,07ch,066h,066h,07ch,066h,066h,000h	; da90  .|ff|ff.
	defb 000h,03eh,060h,03ch,00eh,00eh,07ch,000h	; da98  .>`<..|.
	defb 000h,07eh,018h,018h,018h,018h,018h,000h	; daa0  .~......
	defb 000h,066h,066h,066h,066h,066h,03ch,000h	; daa8  .fffff<.
	defb 000h,066h,066h,066h,066h,03ch,018h,000h	; dab0  .ffff<..
	defb 000h,056h,056h,056h,056h,07eh,02ch,000h	; dab8  .VVVV~,.
	defb 000h,0c6h,06ch,038h,038h,06ch,0c6h,000h	; dac0  ..l88l..
	defb 000h,066h,066h,03ch,018h,018h,018h,000h	; dac8  .ff<....
	defb 000h,07eh,00ch,018h,030h,060h,07eh,000h	; dad0  .~..0`~.
	defb 000h,03ch,066h,00ch,018h,000h,018h,000h	; dad8  .<f.....
	defb 000h,018h,018h,018h,018h,000h,018h,000h	; dae0  ........
	defb 000h,000h,000h,07eh,000h,000h,000h,000h	; dae8  ...~....
	defb 000h,000h,018h,000h,000h,018h,000h,000h	; daf0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; daf8  ........
	defb 03ch,07eh,0c3h,081h,0c3h,07eh,03ch,07eh	; db00  <~...~<~
	defb 000h,036h,0b6h,0feh,0feh,0feh,000h,000h	; db08  .6......
	defb 000h,07eh,03ch,01fh,009h,000h,000h,000h	; db10  .~<.....
	defb 000h,000h,000h,000h,0c0h,070h,01ch,007h	; db18  .....p..
	defb 018h,03ch,018h,03ch,07eh,042h,081h,089h	; db20  .<.<~B..
	defb 099h,099h,052h,03ch,07eh,0ffh,0ffh,000h	; db28  ..R<~...
	defb 000h,000h,018h,018h,018h,0ffh,0ffh,018h	; db30  ........
	defb 018h,018h,018h,018h,018h,018h,018h,018h	; db38  ........
	defb 02ah,014h,028h,008h,005h,002h,000h,000h	; db40  *.(.....
	defb 000h,038h,07ch,0feh,0feh,0fah,074h,038h	; db48  .8|...t8
	defb 018h,020h,07eh,0ffh,0beh,0deh,0fch,078h	; db50  . ~....x
	defb 006h,002h,0feh,0feh,0beh,0deh,07eh,03ch	; db58  ......~<
	defb 000h,060h,07fh,07fh,062h,001h,000h,000h	; db60  .`..b...
	defb 000h,01ch,0feh,0feh,078h,0f0h,078h,03ch	; db68  ....x.x<
	defb 000h,000h,000h,07fh,03fh,000h,000h,000h	; db70  ....?...
	defb 000h,000h,010h,0e0h,0e0h,010h,000h,000h	; db78  ........
	defb 0ffh,000h,000h,0ffh,022h,022h,0ffh,088h	; db80  ....""..
	defb 088h,0ffh,022h,022h,0ffh,088h,088h,0ffh	; db88  ..""....
	defb 0f2h,018h,018h,09ah,098h,094h,094h,094h	; db90  ........
	defb 09ch,096h,096h,096h,09eh,095h,097h,095h	; db98  ........
	defb 09dh,095h,097h,095h,09dh,095h,097h,095h	; dba0  ........
	defb 09fh,080h,080h,0ffh,0a2h,042h,07fh,028h	; dba8  .....B.(
	defb 010h,01fh,04ah,004h,007h,022h,001h,009h	; dbb0  ..J.."..
	defb 00fh,058h,018h,019h,099h,029h,029h,029h	; dbb8  .X...)))
	defb 039h,069h,069h,069h,079h,0a9h,0e9h,0a9h	; dbc0  9iiiy...
	defb 0b9h,0a9h,0e9h,0a9h,0b9h,0a9h,0e9h,0a9h	; dbc8  ........
	defb 0f9h,001h,001h,0ffh,023h,022h,0feh,08ch	; dbd0  ....#"..
	defb 088h,0fah,010h,028h,0e0h,042h,088h,080h	; dbd8  ...(.B..
	defb 0ffh,080h,080h,09fh,09ch,094h,097h,094h	; dbe0  ........
	defb 09eh,097h,096h,097h,09dh,095h,097h,095h	; dbe8  ........
	defb 09dh,015h,017h,0f5h,03dh,015h,0ffh,08dh	; dbf0  ....=...
	defb 085h,0fdh,027h,025h,0ffh,08bh,08bh,0ffh	; dbf8  ..'%....
	defb 004h,0e0h,0fch,0ffh,0ffh,07fh,0dfh,0fbh	; dc00  ........
	defb 088h,000h,022h,080h,0e0h,0f8h,0fch,0feh	; dc08  ..".....
	defb 0ffh,07fh,03fh,01fh,00fh,007h,003h,001h	; dc10  ..?.....
	defb 0f7h,07fh,03fh,00fh,003h,000h,080h,012h	; dc18  ..?.....
	defb 0f7h,0bfh,0ffh,0eeh,0ffh,07fh,00fh,000h	; dc20  ........
	defb 005h,0f0h,0feh,0ffh,077h,0ffh,0dfh,0fdh	; dc28  ....w...
	defb 000h,092h,005h,0c0h,0f0h,0fch,0feh,0efh	; dc30  ........
	defb 080h,0c0h,0e0h,0f0h,0f8h,0fch,0feh,0ffh	; dc38  ........
	defb 07fh,03fh,01fh,007h,001h,044h,000h,011h	; dc40  .?...D..
	defb 06dh,0bah,0efh,07dh,0f6h,03fh,007h,010h	; dc48  m..}.?..
	defb 0efh,0fdh,0ffh,077h,0ffh,0feh,0f0h,000h	; dc50  ...w....
	defb 0efh,0feh,0fch,0f0h,0c0h,000h,001h,004h	; dc58  ........
	defb 0ffh,0feh,0fch,0f8h,0f0h,0e0h,0c0h,080h	; dc60  ........
	defb 011h,000h,044h,001h,007h,01fh,03fh,07fh	; dc68  ..D...?.
	defb 010h,007h,03fh,0ffh,0ffh,0fdh,0efh,0bbh	; dc70  ..?.....
	defb 0ffh,056h,0fbh,0afh,077h,0fch,0e0h,002h	; dc78  .V..w...
	defb 0feh,0fch,0f8h,0e0h,080h,022h,000h,088h	; dc80  ....."..
	defb 001h,003h,007h,00fh,01fh,03fh,07fh,0edh	; dc88  .....?..
	defb 091h,004h,050h,003h,00fh,03fh,07fh,0f7h	; dc90  ..P..?..
	defb 040h,00fh,07fh,0ffh,0eeh,0ffh,0fbh,0bfh	; dc98  @.......
	defb 0aah,000h,000h,000h,081h,010h,002h,048h	; dca0  .......H
	defb 092h,000h,024h,001h,090h,004h,011h,0aah	; dca8  ..$.....
	defb 059h,084h,029h,0c6h,018h,063h,00ch,0d2h	; dcb0  Y.)..c..
	defb 05bh,0e6h,05dh,0b3h,0ddh,066h,0bbh,055h	; dcb8  [.]..f.U
	defb 044h,0e8h,0ddh,0b6h,0ffh,06bh,0deh,0fbh	; dcc0  D....k..
	defb 088h,000h,022h,090h,0e4h,05ah,0f4h,06eh	; dcc8  .."..Z.n
	defb 0fbh,05fh,035h,0afh,01bh,056h,00fh,0a1h	; dcd0  ._5..V..
	defb 0dbh,06eh,09bh,027h,08ah,020h,011h,042h	; dcd8  .n.'. .B
	defb 0ffh,0bfh,0feh,0ebh,0beh,057h,00dh,0a2h	; dce0  .....W..
	defb 0ffh,0ffh,0feh,0dbh,07fh,0eah,0b1h,024h	; dce8  .......$
	defb 0fdh,0b6h,0fch,051h,0e8h,005h,020h,08ah	; dcf0  ...Q.. .
	defb 0f5h,0beh,0edh,0feh,0d4h,069h,0c4h,0b2h	; dcf8  .....i..
	defb 011h,000h,044h,011h,02bh,096h,03fh,06dh	; dd00  ..D.+.?m
	defb 012h,047h,03ah,0efh,07fh,0ddh,0efh,0bbh	; dd08  .G:.....
	defb 082h,008h,020h,009h,040h,004h,011h,040h	; dd10  .. .@..@
	defb 0fbh,0deh,074h,0d1h,0a4h,0d1h,0c8h,0a2h	; dd18  ..t.....
	defb 0c9h,0a0h,0c0h,0d2h,0c0h,069h,0e0h,0f2h	; dd20  .....i..
	defb 02eh,00bh,047h,00dh,087h,012h,001h,008h	; dd28  ..G.....
	defb 07eh,0c3h,081h,081h,0c3h,0bdh,083h,0bdh	; dd30  ~.......
	defb 0c3h,081h,083h,081h,083h,081h,083h,081h	; dd38  ........
	defb 083h,081h,083h,0ffh,0c3h,081h,081h,0c3h	; dd40  ........
	defb 0bdh,083h,081h,083h,081h,0c7h,07eh,03ch	; dd48  ......~<
	defb 0ffh,001h,001h,0f9h,019h,039h,0e9h,029h	; dd50  .....9.)
	defb 079h,0e9h,069h,069h,0b9h,0a9h,0e9h,0a9h	; dd58  y.ii....
	defb 0b9h,0a8h,0e8h,0afh,0bah,0aah,0ffh,0b8h	; dd60  ........
	defb 0a8h,0bfh,0e2h,0a2h,0bfh,0c8h,0c8h,0ffh	; dd68  ........
	defb 0f0h,03ah,028h,0e9h,028h,014h,0f4h,094h	; dd70  .:(.(...
	defb 094h,0fah,02ah,02ah,0fah,085h,083h,0feh	; dd78  ..**....
	defb 0ffh,080h,080h,0ffh,082h,042h,07fh,020h	; dd80  .....B. 
	defb 00fh,05ch,014h,017h,016h,0aah,02fh,028h	; dd88  .\..../(
	defb 028h,05fh,052h,052h,05fh,0a8h,0c8h,07fh	; dd90  (_RR_...
	defb 0ffh,001h,001h,0ffh,021h,022h,0feh,084h	; dd98  ....!"..
	defb 09dh,095h,097h,0f5h,09dh,04dh,04fh,025h	; dda0  .....MO%
	defb 025h,025h,013h,053h,013h,009h,049h,00fh	; dda8  %%.S..I.
	defb 0b9h,0a9h,0e9h,0afh,0b9h,0b2h,0f2h,0a4h	; ddb0  ........
	defb 0a4h,0a4h,0c8h,0cah,0c8h,090h,092h,0f0h	; ddb8  ........
	defb 000h,044h,000h,000h,008h,000h,042h,000h	; ddc0  .D....B.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ddc8  ........
	defb 0f7h,0ffh,0dfh,0ffh,0fbh,07fh,0ffh,07fh	; ddd0  ........
	defb 07fh,07fh,07fh,03fh,03fh,01fh,00fh,003h	; ddd8  ...??...
	defb 0f7h,07dh,0dfh,0feh,0fbh,0bfh,0ffh,0eeh	; dde0  .}......
	defb 0f7h,07fh,0deh,0fch,0afh,07ah,0ffh,0f4h	; dde8  .....z..
	defb 01bh,036h,09bh,02fh,07dh,0beh,0efh,0fbh	; ddf0  .6./}...
	defb 0f7h,07dh,0dfh,0feh,0fbh,0bfh,0ffh,08fh	; ddf8  .}......
	defb 0ffh,0dfh,0fdh,0ffh,0efh,0feh,0feh,0feh	; de00  ........
	defb 0feh,0feh,0feh,0fch,0fch,0f8h,0f0h,0c0h	; de08  ........
	defb 01fh,01bh,03fh,03eh,037h,07fh,05dh,07fh	; de10  ..?>7.].
	defb 008h,054h,004h,02ah,002h,045h,001h,024h	; de18  .T.*.E.$
	defb 022h,000h,004h,080h,010h,002h,040h,008h	; de20  ".....@.
	defb 04eh,015h,001h,064h,000h,090h,000h,026h	; de28  N..d...&
	defb 000h,080h,060h,0d0h,0b8h,0e4h,07ch,0cah	; de30  ..`...|.
	defb 001h,013h,089h,000h,025h,080h,012h,041h	; de38  ....%..A
	defb 097h,021h,004h,081h,050h,002h,0a0h,00ch	; de40  .!..P...
	defb 001h,012h,080h,025h,000h,088h,012h,001h	; de48  ...%....
	defb 0cah,07ch,0e4h,0b8h,0d0h,060h,080h,000h	; de50  .|...`..
	defb 00ch,0a0h,002h,050h,081h,004h,021h,097h	; de58  ...P..!.
	defb 010h,04dh,003h,09fh,04bh,03fh,06fh,0ffh	; de60  .M..K?o.
	defb 0fdh,0deh,0f4h,0f8h,0b0h,0c0h,000h,000h	; de68  ........
	defb 026h,000h,090h,000h,064h,001h,015h,04eh	; de70  &...d..N
	defb 00ch,0a0h,002h,050h,080h,002h,001h,02fh	; de78  ...P.../
	defb 001h,001h,002h,006h,00ah,014h,014h,024h	; de80  .......$
	defb 024h,066h,0ffh,0ffh,0ddh,099h,0ffh,066h	; de88  $f.....f
	defb 03ch,03ch,03ch,07eh,07eh,0ffh,0e7h,0e7h	; de90  <<<~~...
	defb 081h,081h,0e7h,0e7h,0ffh,0ffh,0ffh,07eh	; de98  .......~
	defb 088h,021h,048h,024h,048h,090h,048h,000h	; dea0  .!H$H.H.
	defb 078h,087h,0fdh,0fdh,0ffh,0feh,0fch,078h	; dea8  x......x
	defb 000h,07eh,03ch,01fh,009h,000h,000h,000h	; deb0  .~<.....
	defb 000h,000h,000h,000h,0c0h,070h,01ch,007h	; deb8  .....p..
	defb 018h,03ch,018h,03ch,07eh,042h,081h,089h	; dec0  .<.<~B..
	defb 099h,099h,052h,03ch,07eh,0ffh,0ffh,000h	; dec8  ..R<~...
	defb 000h,000h,018h,018h,018h,0ffh,0ffh,018h	; ded0  ........
	defb 018h,018h,018h,018h,018h,018h,018h,018h	; ded8  ........
	defb 02ah,014h,028h,008h,005h,002h,000h,000h	; dee0  *.(.....
	defb 000h,038h,07ch,0feh,0feh,0fah,074h,038h	; dee8  .8|...t8
	defb 018h,020h,07eh,0ffh,0beh,0deh,0fch,078h	; def0  . ~....x
	defb 006h,002h,0feh,0feh,0beh,0deh,07eh,03ch	; def8  ......~<
	defb 000h,060h,07fh,07fh,062h,001h,000h,000h	; df00  .`..b...
	defb 000h,01ch,0feh,0feh,078h,0f0h,078h,03ch	; df08  ....x.x<
	defb 000h,000h,000h,07fh,03fh,000h,000h,000h	; df10  ....?...
	defb 000h,000h,010h,0e0h,0e0h,010h,000h,000h	; df18  ........
	defb 03ch,07eh,0c3h,081h,0c3h,07eh,03ch,07eh	; df20  <~...~<~
	defb 000h,036h,0b6h,0feh,0feh,0feh,000h,000h	; df28  .6......
	defb 093h,06dh,030h,0cdh,0a2h,035h,0ach,053h	; df30  .m0..5.S
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; df38  ........
	defb 0f0h,0f0h,0f0h,0f9h,0f9h,0f9h,0ffh,0ffh	; df40  ........
	defb 0ffh,0ffh,0f9h,0f9h,0f9h,0f0h,0f0h,0f0h	; df48  ........
	defb 01fh,003h,003h,01fh,0ffh,0ffh,0ffh,0ffh	; df50  ........
	defb 0f8h,0c0h,0c0h,0f8h,0ffh,0ffh,0ffh,0ffh	; df58  ........
	defb 0f9h,0f0h,0f9h,0ffh,0ffh,0ffh,0ffh,0ffh	; df60  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f9h,0f0h,0f9h	; df68  ........
	defb 0bfh,01fh,01fh,0bfh,0ffh,0ffh,0ffh,0ffh	; df70  ........
	defb 0fdh,0f8h,0f8h,0fdh,0ffh,0ffh,0ffh,0ffh	; df78  ........
	defb 0efh,07fh,0fdh,0dfh,0fdh,0ffh,0fbh,0ffh	; df80  ........
	defb 0ddh,0ffh,07fh,0f7h,0feh,07fh,0efh,0f7h	; df88  ........
	defb 0feh,0bfh,0f1h,0eeh,0deh,0d6h,0c8h,0e1h	; df90  ........
	defb 0feh,047h,0dbh,0bdh,099h,0c3h,0a7h,0fdh	; df98  .G......
	defb 0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh	; dfa0  ........
	defb 000h,000h,0ffh,000h,000h,000h,0ffh,000h	; dfa8  ........
	defb 000h,000h,0ffh,000h,000h,000h,0ffh,000h	; dfb0  ........
	defb 000h,000h,000h,0ffh,000h,044h,001h,010h	; dfb8  .....D..
	defb 000h,040h,004h,000h,020h,000h,002h,000h	; dfc0  .@.. ...
	defb 000h,042h,000h,010h,000h,004h,020h,000h	; dfc8  .B.... .
	defb 000h,044h,000h,000h,008h,000h,042h,000h	; dfd0  .D....B.
	defb 001h,00ah,015h,02fh,05fh,03fh,07fh,07fh	; dfd8  .../_?..
	defb 05ah,0a5h,05ah,0ffh,0ffh,0ffh,0ffh,0ffh	; dfe0  Z.Z.....
	defb 080h,050h,0a8h,0f4h,0fah,0fch,0feh,0feh	; dfe8  .P......
	defb 0ffh,0ffh,07fh,07fh,03fh,01fh,00fh,001h	; dff0  ....?...
	defb 0ffh,0ffh,0feh,0feh,0fch,0f8h,0f0h,080h	; dff8  ........

; ----------------------------------------------------------------------
; DATOS sprites_chico: el chico: cuatro pasos por direccion y tres colores
;   0xe000..0xe500  (1280 bytes)
DATA_sprites_chico:
	defb 000h,000h,000h,000h,008h,008h,004h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,010h,020h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; e000  ...................... .........
	defb 003h,007h,00fh,00fh,007h,007h,003h,000h,000h,008h,004h,003h,000h,000h,000h,000h,0c0h,0e0h,0f0h,0f0h,0e0h,0e0h,0c0h,000h,000h,010h,020h,0c0h,000h,000h,090h,060h	; e020  .......................... ....`
	defb 000h,000h,000h,000h,030h,070h,0f8h,0fch,07fh,037h,00bh,004h,003h,000h,000h,000h,000h,000h,000h,00ch,00eh,00fh,01fh,03eh,0fch,0e0h,0d0h,030h,0f0h,0f0h,060h,000h	; e040  ....0p...7.............>...0..`.
	defb 003h,007h,00fh,00fh,007h,007h,003h,000h,000h,008h,004h,003h,000h,000h,009h,006h,0c0h,0e0h,0f0h,0f0h,0e0h,0e0h,0c0h,000h,000h,010h,020h,0c0h,000h,000h,000h,000h	; e060  .......................... .....
	defb 000h,000h,000h,030h,070h,0f0h,0f8h,07ch,03fh,017h,00bh,00ch,00fh,00fh,006h,000h,000h,000h,000h,000h,00ch,00eh,01fh,03fh,0feh,0ech,0d0h,020h,0c0h,000h,000h,000h	; e080  ...0p..|?..............?... ....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,063h,077h,020h,000h,000h,000h,000h,000h,000h,000h,000h	; e0a0  .....................cw ........
	defb 000h,003h,007h,00fh,00fh,00fh,00fh,007h,003h,000h,008h,007h,000h,000h,060h,078h,000h,0c0h,0e0h,0f0h,0e0h,090h,080h,0c0h,0c0h,000h,010h,0e0h,002h,00eh,000h,000h	; e0c0  ..............`x................
	defb 000h,000h,000h,000h,000h,000h,010h,038h,07ch,07fh,077h,038h,01fh,03fh,01eh,000h,000h,000h,000h,000h,000h,000h,000h,01fh,03fh,0feh,0e8h,01ch,0fch,080h,000h,000h	; e0e0  .......8|.w8.?..........?.......
	defb 000h,003h,007h,00fh,00fh,00fh,00fh,007h,003h,000h,008h,007h,000h,000h,006h,007h,000h,0c0h,0e0h,0f0h,0e0h,090h,080h,0c0h,0c0h,000h,010h,0e0h,000h,000h,000h,080h	; e100  ................................
	defb 000h,000h,000h,000h,010h,030h,070h,078h,07ch,03fh,017h,018h,00fh,007h,001h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,03fh,0feh,0e8h,010h,0e0h,0c0h,080h,000h	; e120  .....0px|?..............?.......
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,018h,058h,0d0h,060h,0e0h,0a0h,0c0h,080h,000h,008h,01ch,01ch,000h,000h	; e140  ...................X.`..........
	defb 000h,000h,007h,00fh,01fh,01fh,01fh,01eh,00eh,007h,000h,000h,000h,000h,000h,000h,000h,000h,080h,080h,020h,080h,000h,040h,000h,010h,010h,010h,000h,000h,000h,000h	; e160  .................... ..@........
	defb 001h,007h,018h,030h,020h,020h,020h,020h,030h,038h,01fh,01fh,01fh,00fh,00fh,007h,0e0h,0f0h,060h,020h,000h,000h,000h,000h,020h,060h,0e0h,0e0h,0e0h,0f8h,0e0h,080h	; e180  ...0    08........` .... `......
	defb 000h,000h,007h,00fh,01fh,01fh,01fh,01fh,00eh,007h,000h,000h,000h,000h,000h,000h,000h,000h,080h,080h,020h,080h,010h,050h,010h,000h,000h,000h,000h,000h,000h,000h	; e1a0  .................... ..P........
	defb 007h,00fh,018h,030h,020h,020h,020h,020h,030h,038h,01fh,01fh,00fh,00fh,007h,001h,080h,0f0h,060h,020h,000h,000h,000h,000h,020h,060h,0e0h,0e0h,0e0h,0e0h,0f8h,0e0h	; e1c0  ...0    08........` .... `......
	defb 000h,000h,000h,000h,000h,000h,007h,006h,003h,000h,000h,001h,001h,001h,000h,000h,000h,000h,000h,000h,000h,0a0h,0c0h,0eeh,0c6h,000h,000h,000h,080h,080h,000h,000h	; e1e0  ................................
	defb 000h,007h,00fh,01fh,01fh,01fh,018h,009h,000h,000h,000h,000h,020h,038h,000h,000h,000h,080h,0c0h,0e0h,0e0h,040h,020h,000h,000h,000h,020h,0c0h,000h,000h,004h,03ch	; e200  ............ 8.......@ ... ....<
	defb 000h,000h,000h,000h,000h,020h,060h,0f0h,0fch,0ffh,07fh,03eh,01eh,006h,000h,000h,000h,000h,000h,018h,01ch,01eh,01eh,010h,038h,0f0h,0c0h,030h,078h,078h,078h,000h	; e220  ..... `....>............8..0xxx.
	defb 000h,007h,00fh,01fh,01fh,01fh,018h,009h,000h,000h,000h,000h,000h,008h,000h,003h,000h,080h,0c0h,0e0h,0e0h,040h,020h,000h,000h,000h,020h,0c0h,000h,000h,040h,0c0h	; e240  .....................@ ... ...@.
	defb 000h,000h,000h,000h,000h,020h,060h,0f0h,0fch,0ffh,07fh,03eh,01eh,006h,003h,000h,000h,000h,000h,000h,010h,018h,01ch,01eh,03eh,0f0h,0c0h,020h,060h,060h,080h,000h	; e260  ..... `....>............>.. ``..
	defb 000h,000h,000h,000h,00ah,00fh,005h,003h,000h,030h,038h,030h,000h,000h,000h,000h,000h,000h,000h,000h,090h,0f0h,0a0h,0c4h,00ch,00ch,000h,000h,000h,000h,000h,000h	; e280  .........080....................
	defb 003h,007h,00fh,00fh,005h,000h,002h,000h,000h,008h,004h,003h,000h,000h,000h,000h,0c0h,0e0h,0f0h,0f0h,060h,000h,040h,000h,000h,010h,020h,0c0h,000h,000h,090h,060h	; e2a0  ....................`.@... ....`
	defb 000h,000h,000h,000h,030h,070h,0f8h,0fch,0ffh,0c7h,043h,00ch,003h,000h,000h,000h,000h,000h,000h,00ch,00eh,00fh,01fh,03bh,0f2h,0e0h,0d0h,030h,0f0h,0f0h,060h,000h	; e2c0  ....0p....C............;...0..`.
	defb 003h,007h,00fh,00fh,005h,000h,002h,000h,000h,008h,004h,003h,000h,000h,009h,006h,0c0h,0e0h,0f0h,0f0h,060h,000h,040h,000h,000h,010h,020h,0c0h,000h,000h,000h,000h	; e2e0  ....................`.@... .....
	defb 000h,000h,000h,030h,070h,0f0h,0f8h,0fch,0ffh,047h,003h,00ch,00fh,00fh,006h,000h,000h,000h,000h,000h,00ch,00eh,01fh,03bh,0f3h,0e2h,0d0h,020h,0c0h,000h,000h,000h	; e300  ...0p....G.............;... ....
	defb 000h,000h,000h,000h,000h,005h,003h,007h,063h,070h,060h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0e0h,060h,0c0h,010h,030h,030h,000h,000h,000h,000h	; e320  ........cp`............`..00....
	defb 000h,001h,003h,007h,007h,002h,004h,000h,000h,000h,004h,003h,000h,000h,020h,03ch,000h,0e0h,0f0h,0f8h,0f8h,0f8h,018h,090h,000h,000h,000h,0c0h,004h,01ch,000h,000h	; e340  .............. <................
	defb 000h,000h,000h,000h,000h,018h,078h,0f8h,09ch,08fh,003h,00ch,01fh,01fh,01eh,000h,000h,000h,000h,000h,000h,004h,006h,00fh,03fh,0efh,0ceh,00ch,0f8h,0c0h,000h,000h	; e360  ......x.................?.......
	defb 000h,001h,003h,007h,007h,002h,004h,000h,000h,000h,004h,003h,000h,000h,002h,003h,000h,0e0h,0f0h,0f8h,0f8h,0f8h,018h,090h,000h,000h,000h,0c0h,010h,010h,000h,080h	; e380  ................................
	defb 000h,000h,000h,000h,018h,038h,078h,0f8h,09ch,08fh,003h,004h,007h,007h,001h,000h,000h,000h,000h,000h,000h,000h,004h,00eh,03fh,0efh,0cfh,00eh,0e0h,0e0h,0c0h,000h	; e3a0  .....8x.................?.......
	defb 000h,000h,038h,03ah,013h,006h,007h,005h,003h,001h,008h,018h,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,080h,000h,000h,000h,000h,000h,000h,000h	; e3c0  ..8:............................
	defb 000h,000h,001h,001h,004h,001h,000h,002h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,0e0h,0f0h,0f8h,0f8h,0f8h,078h,070h,0e0h,000h,000h,000h,000h,000h,000h	; e3e0  .......................xp.......
	defb 007h,01fh,006h,004h,000h,000h,000h,000h,004h,006h,007h,007h,007h,00fh,007h,000h,080h,0e0h,018h,00ch,004h,004h,004h,004h,00ch,01ch,0f8h,0f8h,0f8h,0f0h,0f0h,0e0h	; e400  ................................
	defb 000h,000h,001h,001h,004h,001h,008h,00ah,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0e0h,0f0h,0f8h,0f8h,0f8h,0f8h,070h,0e0h,004h,004h,008h,000h,000h,000h	; e420  ........................p.......
	defb 001h,00fh,006h,004h,000h,000h,000h,000h,004h,006h,007h,007h,007h,00fh,007h,003h,0e0h,0f0h,018h,00ch,004h,004h,004h,004h,00ch,01ch,0f8h,0f8h,0f0h,0f0h,0e0h,080h	; e440  ................................
	defb 000h,000h,000h,000h,008h,006h,00eh,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e460  ................................
	defb 000h,003h,007h,00fh,007h,009h,001h,003h,003h,000h,008h,007h,040h,070h,000h,000h,000h,0c0h,0e0h,0f0h,0f0h,0f0h,0f0h,0e0h,0c0h,000h,010h,0e0h,000h,000h,006h,01eh	; e480  ............@p..................
	defb 000h,000h,000h,000h,010h,070h,0f8h,0fch,0ffh,07fh,017h,038h,03fh,001h,000h,000h,000h,000h,000h,000h,000h,000h,018h,03ch,0feh,0feh,0eeh,01ch,0f8h,0fch,078h,000h	; e4a0  .....p.....8?..........<......x.
	defb 000h,003h,007h,00fh,007h,009h,001h,003h,003h,000h,008h,007h,000h,000h,000h,001h,000h,0c0h,0e0h,0f0h,0f0h,0f0h,0f0h,0e0h,0c0h,000h,010h,0e0h,000h,000h,060h,0e0h	; e4c0  ..............................`.
	defb 000h,000h,000h,000h,000h,010h,030h,078h,07ch,07fh,037h,008h,007h,003h,001h,000h,000h,000h,000h,000h,008h,00ch,00eh,01eh,03eh,0fch,0e8h,018h,0f0h,0e0h,080h,000h	; e4e0  ......0x|.7.............>.......

; ----------------------------------------------------------------------
; DATOS sprites_brazo: lo que se superpone al chico segun el arma que lleva
;   (0x4C1A): ocho direcciones de tres dibujos
;   0xe500..0xe800  (768 bytes)
DATA_sprites_brazo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e500  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e520  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00eh,000h,000h,000h	; e540  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,040h,000h,000h	; e560  .............................@..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,010h,010h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e580  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,010h,028h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e5a0  .........(@.....................
	defb 000h,000h,000h,070h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e5c0  ...p............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e5e0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,008h,008h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e600  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,004h,008h,000h,000h,000h,000h,000h,000h,000h,000h	; e620  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h	; e640  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,006h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,040h,020h,010h	; e660  .............................@ .
	defb 000h,000h,000h,000h,000h,000h,000h,010h,010h,010h,010h,010h,010h,010h,010h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e680  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,008h,018h,020h,040h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e6a0  ......... @.....................
	defb 000h,000h,000h,000h,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e6c0  ................................
	defb 008h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e6e0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01ch,01ch,00ch,00ch,00ch,00ch,01ch,01ch,01ch,01ch,01ch,000h,000h,000h,000h,000h	; e700  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h,000h,000h,000h,000h,000h,000h,002h,007h,00fh,00fh,01eh,03ch,0f8h,0f0h,0e0h,0c0h,000h,000h,000h	; e720  ........................<.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,00fh,00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0feh,0feh,0feh,000h,000h	; e740  ................................
	defb 000h,000h,000h,000h,000h,020h,060h,070h,03ch,01fh,00fh,007h,003h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,0c0h,0e0h,0e0h,0c0h,000h	; e760  ..... `p<.......................
	defb 000h,000h,030h,030h,030h,030h,038h,038h,038h,038h,038h,038h,038h,038h,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e780  ..0000888888888.................
	defb 000h,000h,000h,000h,000h,008h,018h,038h,07ch,0f8h,0f0h,060h,000h,000h,000h,000h,060h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e7a0  .......8|..`....`...............
	defb 000h,000h,07eh,07ch,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01ch,00ch,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e7c0  ..~|x...........................
	defb 006h,00ch,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,01ch,03eh,01eh,00ch,000h,000h,000h,000h,000h	; e7e0  ........................>.......

; ----------------------------------------------------------------------
; DATOS sprites_enemigos: los dibujos de todos los enemigos (tabla en 0x447D)
;   0xe800..0xf8c0  (4288 bytes)
DATA_sprites_enemigos:
	defb 060h,0f0h,0f0h,060h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e800  `..`............................
	defb 038h,07ch,0feh,0feh,0f6h,07ch,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e820  8|...|8.........................
	defb 00ch,01eh,05eh,07eh,03fh,03fh,03fh,07fh,0ffh,03eh,00ch,004h,002h,002h,004h,008h,000h,000h,000h,080h,080h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; e840  ..^~???..>......................
	defb 00ch,01eh,01eh,05fh,07fh,03fh,03fh,07fh,03fh,01fh,00ch,008h,010h,010h,008h,004h,000h,000h,080h,080h,000h,000h,000h,080h,0c0h,000h,000h,000h,000h,000h,000h,000h	; e860  ..._.??.?.......................
	defb 001h,001h,003h,003h,087h,04fh,033h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0cch,0f8h,0feh,0ffh,0ffh,0feh,0f0h,098h,000h,000h,000h,000h,000h,000h,000h	; e880  .....O3.........................
	defb 000h,000h,001h,033h,04fh,087h,003h,003h,001h,001h,000h,000h,000h,000h,000h,000h,000h,098h,0f0h,0feh,0ffh,0ffh,0feh,0f8h,0cch,000h,000h,000h,000h,000h,000h,000h	; e8a0  ...3O...........................
	defb 004h,008h,010h,010h,008h,00ch,01fh,03fh,07fh,03fh,03fh,07fh,05fh,01eh,01eh,00ch,000h,000h,000h,000h,000h,000h,000h,0c0h,080h,000h,000h,000h,080h,080h,000h,000h	; e8c0  .......?.??._...................
	defb 008h,004h,002h,002h,004h,00ch,03eh,0ffh,07fh,03fh,03fh,03fh,07eh,05eh,01eh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,080h,080h,000h,000h,000h	; e8e0  ......>..???~^..................
	defb 000h,019h,00fh,07fh,0ffh,0ffh,07fh,01fh,031h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,0cch,0f2h,0e1h,0c0h,0c0h,080h,080h,000h,000h,000h,000h,000h,000h	; e900  ........1.......................
	defb 000h,031h,01fh,07fh,0ffh,0ffh,07fh,00fh,019h,000h,000h,000h,000h,000h,000h,000h,080h,080h,0c0h,0c0h,0e1h,0f2h,0cch,080h,000h,000h,000h,000h,000h,000h,000h,000h	; e920  .1..............................
	defb 009h,016h,03fh,07fh,0ffh,0efh,0cfh,089h,080h,080h,000h,000h,000h,000h,000h,000h,000h,080h,0c0h,0e0h,0f0h,070h,030h,010h,010h,010h,000h,000h,000h,000h,000h,000h	; e940  ..?..................p0.........
	defb 040h,040h,0e0h,0e9h,0f6h,0bfh,09fh,08fh,00fh,009h,000h,000h,000h,000h,000h,000h,020h,020h,070h,070h,0f0h,0d0h,090h,010h,000h,000h,000h,000h,000h,000h,000h,000h	; e960  @@..............  pp............
	defb 000h,000h,000h,000h,000h,000h,001h,006h,00fh,01fh,033h,044h,080h,000h,000h,000h,000h,002h,00ah,00ah,00ah,07fh,0efh,0dch,0c0h,080h,000h,000h,000h,000h,000h,000h	; e980  ..........3D....................
	defb 000h,000h,000h,0a0h,0a0h,0f8h,0fch,01eh,007h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,09ch,0f8h,070h,060h,070h,030h,018h	; e9a0  ...........................p`p0.
	defb 000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,005h,015h,015h,000h,010h,023h,03fh,07fh,0e0h,000h,000h,000h,000h,000h	; e9c0  .......................#?.......
	defb 000h,000h,040h,040h,040h,000h,000h,0e0h,0f8h,0feh,01fh,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h	; e9e0  ..@@@...........................
	defb 000h,000h,000h,000h,080h,040h,030h,01eh,00fh,007h,001h,007h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,00ah,00ah,0ffh,077h,0efh,0c0h,000h,000h,000h,000h	; ea00  .....@0..................w......
	defb 000h,000h,000h,000h,000h,000h,0a0h,0a3h,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,002h,004h,004h,00ch,00ch,01eh,07eh,0f3h,0e0h,0c0h,000h,000h,000h,000h,000h,000h	; ea20  ......................~.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,005h,015h,080h,008h,010h,03fh,0ffh,01fh,000h,000h	; ea40  ...........................?....
	defb 000h,000h,000h,000h,000h,040h,040h,040h,000h,000h,003h,0ffh,0f8h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,010h,020h,0c0h,000h,000h,000h,000h,000h	; ea60  .....@@@................. ......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,004h,008h,010h,020h,000h,000h,000h,000h,014h,038h,07ch,0ffh,07fh,0beh,01ch,018h,000h,000h,000h,000h,000h,000h	; ea80  ............. .....8|...........
	defb 000h,000h,020h,010h,008h,004h,002h,001h,000h,000h,000h,003h,003h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0a0h,070h,0f8h,0fch,0f8h,0f4h,0e0h,060h	; eaa0  .. ......................p.....`
	defb 000h,000h,000h,000h,000h,000h,018h,038h,07dh,0feh,0ffh,03eh,01ch,028h,000h,000h,000h,000h,004h,008h,010h,020h,040h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; eac0  .......8}..>.(....... @.........
	defb 006h,007h,02fh,01fh,03fh,01fh,00eh,005h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,0c0h,0c0h,000h,000h,000h,080h,040h,020h,010h,008h,004h,000h,000h	; eae0  ../.?....................@ .....
	defb 080h,0c0h,0e1h,073h,03fh,00ch,01eh,0f3h,0b3h,0a1h,0c0h,000h,000h,000h,000h,000h,040h,0c0h,0c0h,080h,000h,000h,000h,0c0h,040h,040h,0c0h,000h,000h,000h,000h,000h	; eb00  ...s?...........@.......@@......
	defb 0f0h,091h,073h,03bh,00eh,00eh,03bh,073h,091h,0f0h,000h,000h,000h,000h,000h,000h,0e0h,0c0h,080h,000h,000h,000h,000h,080h,0c0h,0e0h,000h,000h,000h,000h,000h,000h	; eb20  ..s;..;s........................
	defb 0c0h,0a1h,0b3h,0f3h,01eh,00ch,03fh,073h,0e1h,0c0h,080h,000h,000h,000h,000h,000h,0c0h,040h,040h,0c0h,000h,000h,000h,080h,0c0h,0c0h,040h,000h,000h,000h,000h,000h	; eb40  ......?s.........@@.......@.....
	defb 0e1h,071h,039h,01bh,00eh,00eh,01bh,039h,071h,0e1h,000h,000h,000h,000h,000h,000h,0e0h,020h,0c0h,080h,000h,000h,080h,0c0h,020h,0e0h,000h,000h,000h,000h,000h,000h	; eb60  .q9....9q........ ...... .......
	defb 001h,003h,007h,025h,037h,073h,07dh,0efh,0a1h,0afh,0a1h,0a7h,081h,087h,08ch,014h,080h,0c0h,0e0h,0a4h,0ech,0ceh,0beh,0f7h,085h,0f5h,085h,0e5h,081h,0e1h,031h,028h	; eb80  ...%7s}.......................1(
	defb 000h,000h,000h,000h,000h,000h,002h,010h,05eh,050h,05eh,050h,046h,040h,000h,000h,000h,000h,000h,000h,000h,000h,040h,008h,07ah,00ah,07ah,00ah,062h,002h,000h,000h	; eba0  ........^P^PF@........@.z.z.b...
	defb 000h,021h,063h,067h,0f5h,0b7h,0bfh,0abh,0afh,0a1h,08fh,081h,007h,007h,00ch,014h,000h,084h,0c6h,0e6h,0afh,0edh,0fdh,0d5h,0f5h,085h,0f1h,081h,0e0h,0e0h,030h,028h	; ebc0  .!cg..........................0(
	defb 000h,000h,000h,000h,000h,040h,040h,054h,050h,05eh,040h,00eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,002h,02ah,00ah,07ah,002h,070h,000h,000h,000h,000h	; ebe0  .....@@TP^@............*.z.p....
	defb 015h,006h,00bh,00fh,00fh,01fh,01fh,01fh,03bh,079h,06fh,063h,030h,010h,000h,000h,040h,0a0h,060h,0f0h,0f0h,0f8h,0f8h,0f8h,0dch,09eh,0f6h,0c6h,00ch,008h,000h,000h	; ec00  ........;yoc0...@.`.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,0efh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,000h,0f7h,01eh,03fh	; ec20  ......................... .....?
	defb 00ah,00fh,007h,00fh,00fh,01fh,01fh,03fh,07bh,069h,06fh,033h,010h,000h,000h,000h,050h,0e8h,0f0h,0f8h,0f0h,0f8h,0f8h,0fch,0deh,096h,0f6h,0cch,008h,000h,000h,000h	; ec40  .......?{io3....P...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,000h,000h,0efh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,000h,000h,0f7h,01eh,03fh,000h	; ec60  .........................@....?.
	defb 005h,007h,00fh,00fh,00fh,01fh,01bh,039h,07dh,06fh,072h,030h,000h,000h,000h,000h,0b0h,060h,0f0h,0f0h,0f0h,0f8h,0d8h,09ch,0beh,0f6h,04eh,00ch,000h,000h,000h,000h	; ec80  .......9}or0.....`........N.....
	defb 000h,000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,00ch,006h,001h,00eh,018h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,000h,030h,060h,080h,070h,018h	; eca0  ....................... ...0`.p.
	defb 003h,005h,00bh,00fh,00fh,01fh,03bh,079h,07dh,07fh,032h,000h,000h,000h,000h,000h,06ch,0d0h,0f8h,0f0h,0f8h,0f8h,0dch,09eh,0beh,0feh,04ch,000h,000h,000h,000h,000h	; ecc0  ......;y}.2.....l.........L.....
	defb 000h,000h,000h,000h,000h,000h,000h,004h,000h,000h,006h,002h,001h,002h,006h,004h,000h,000h,000h,000h,000h,000h,000h,040h,000h,000h,060h,040h,080h,040h,060h,020h	; ece0  .......................@..`@.@` 
	defb 000h,003h,006h,006h,00dh,00fh,007h,007h,001h,009h,00eh,003h,004h,007h,003h,000h,000h,040h,0e0h,0e0h,070h,0b0h,0e0h,0e0h,080h,090h,070h,0c0h,020h,0e0h,0c0h,000h	; ed00  .................@..p.....p. ...
	defb 003h,004h,009h,019h,012h,010h,018h,018h,01eh,016h,011h,00ch,00bh,008h,004h,003h,0c0h,0a0h,010h,018h,088h,048h,018h,018h,078h,068h,088h,030h,0d0h,010h,020h,0c0h	; ed20  .....................H..xh.0.. .
	defb 000h,003h,006h,006h,00dh,00fh,007h,007h,001h,00eh,00fh,004h,004h,004h,002h,001h,000h,040h,0e0h,0e0h,070h,0b0h,0e0h,0e0h,080h,070h,0f0h,020h,020h,020h,040h,080h	; ed40  .................@..p....p.   @.
	defb 003h,004h,009h,019h,012h,010h,018h,018h,01eh,011h,010h,00bh,00bh,00bh,005h,002h,0c0h,0a0h,010h,018h,088h,048h,018h,018h,078h,088h,008h,0d0h,0d0h,0d0h,0a0h,040h	; ed60  .....................H..x......@
	defb 001h,007h,01fh,03fh,03fh,01fh,00fh,003h,000h,000h,000h,008h,008h,008h,000h,00eh,080h,0e0h,0f8h,0fch,0fch,0f8h,0f0h,0c0h,000h,000h,000h,000h,070h,000h,000h,000h	; ed80  ...??.......................p...
	defb 000h,000h,000h,000h,000h,000h,000h,004h,007h,000h,018h,016h,006h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,0e0h,000h,000h,000h,000h,000h,000h,000h	; eda0  ....................... ........
	defb 000h,000h,000h,000h,000h,000h,030h,078h,0f8h,07fh,027h,001h,001h,006h,00eh,000h,000h,000h,000h,000h,000h,000h,00ch,01eh,01eh,0feh,0fch,0f8h,080h,000h,000h,000h	; edc0  ......0x..'.....................
	defb 001h,007h,01fh,03fh,03fh,01fh,00fh,003h,000h,000h,000h,008h,008h,008h,000h,000h,080h,0e0h,0f8h,0fch,0fch,0f8h,0f0h,0c0h,000h,000h,000h,000h,000h,000h,000h,070h	; ede0  ...??..........................p
	defb 000h,000h,000h,000h,000h,000h,000h,004h,007h,000h,018h,016h,006h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,0e0h,000h,000h,000h,000h,000h,000h,000h	; ee00  ....................... ........
	defb 000h,000h,000h,000h,000h,000h,030h,078h,0f8h,07fh,027h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ch,01eh,01eh,0feh,0fch,0f8h,0f0h,070h,070h,000h	; ee20  ......0x..'..................pp.
	defb 050h,071h,00bh,020h,01bh,000h,001h,004h,088h,090h,080h,0c0h,0c1h,067h,07eh,018h,0c0h,0f5h,0ffh,008h,0feh,019h,0f2h,03ch,0e0h,060h,0c0h,0c0h,080h,080h,000h,000h	; ee40  Pq. .........g~........<.`......
	defb 001h,002h,004h,007h,004h,007h,002h,003h,001h,001h,000h,000h,000h,000h,000h,000h,020h,000h,000h,0f0h,000h,0e0h,000h,0c0h,000h,080h,000h,000h,000h,000h,000h,000h	; ee60  ................ ...............
	defb 000h,051h,07bh,000h,01bh,020h,091h,08ch,080h,0c0h,060h,071h,03fh,00eh,000h,000h,0c5h,0f7h,0fch,009h,0feh,018h,0f0h,038h,0e4h,062h,0c0h,0c0h,080h,000h,000h,000h	; ee80  .Q{.. ....`q?..........8.b......
	defb 001h,002h,004h,007h,004h,007h,002h,003h,001h,001h,000h,000h,000h,000h,000h,000h,020h,000h,000h,0f0h,000h,0e0h,000h,0c0h,000h,080h,000h,000h,000h,000h,000h,000h	; eea0  ................ ...............
	defb 018h,07eh,067h,0c1h,0c0h,080h,080h,080h,00ch,011h,020h,01bh,000h,07bh,051h,000h,000h,000h,080h,080h,0c0h,0c0h,062h,0e4h,038h,0f0h,018h,0feh,009h,0fch,0f7h,0c5h	; eec0  .~g....... ..{Q.......b.8.......
	defb 000h,000h,000h,000h,000h,000h,001h,001h,003h,002h,007h,004h,007h,004h,002h,001h,000h,000h,000h,000h,000h,000h,080h,000h,0c0h,000h,0e0h,000h,0f0h,000h,000h,020h	; eee0  ............................... 
	defb 000h,000h,01eh,033h,061h,0c0h,0d0h,088h,084h,081h,000h,01bh,020h,00bh,071h,050h,000h,000h,000h,080h,0c0h,0c0h,0e0h,0e0h,03ch,0f2h,019h,0feh,008h,0ffh,0f5h,0c0h	; ef00  ...3a....... .qP........<.......
	defb 000h,000h,000h,000h,000h,000h,001h,001h,003h,002h,007h,004h,007h,004h,002h,001h,000h,000h,000h,000h,000h,000h,080h,000h,0c0h,000h,0e0h,000h,0f0h,000h,000h,020h	; ef20  ............................... 
	defb 000h,000h,010h,022h,0a3h,09bh,0b0h,04fh,030h,04fh,090h,0a1h,0a0h,020h,020h,010h,008h,004h,004h,044h,0c9h,0f6h,018h,0feh,011h,0fdh,022h,081h,001h,002h,000h,000h	; ef40  ..."...O0O...  ....D......".....
	defb 000h,000h,000h,000h,000h,000h,007h,000h,007h,000h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0e0h,000h,0e0h,000h,0c0h,000h,000h,000h,000h,000h	; ef60  ................................
	defb 010h,020h,020h,022h,093h,06bh,018h,067h,098h,0a7h,040h,081h,080h,040h,000h,000h,000h,000h,008h,044h,0c5h,0d9h,01dh,0f2h,01ch,0f2h,029h,085h,005h,004h,004h,008h	; ef80  .  ".k.g..@..@.....D......).....
	defb 000h,000h,000h,000h,000h,000h,007h,000h,007h,000h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0e0h,000h,0e0h,000h,0c0h,000h,000h,000h,000h,000h	; efa0  ................................
	defb 010h,014h,054h,054h,05ch,07dh,07eh,07eh,07fh,07eh,0fch,0f0h,0a0h,000h,040h,000h,000h,000h,000h,000h,080h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; efc0  ..TT\}~~.~....@.................
	defb 001h,002h,007h,00fh,01fh,03fh,01fh,09fh,030h,000h,000h,000h,000h,000h,000h,000h,020h,040h,080h,0f8h,0c0h,0fch,080h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; efe0  .....?..0....... @..............
	defb 000h,040h,000h,0a0h,0f0h,0fch,07eh,07fh,07eh,07eh,07dh,05ch,054h,054h,014h,010h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,080h,000h,000h,000h,000h	; f000  .@....~.~~}\TT..................
	defb 012h,009h,007h,07fh,00fh,0ffh,007h,03fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,0c0h,0e0h,0e0h,0f0h,0e4h,030h,000h,000h,000h,000h,000h,000h,000h	; f020  .......?................0.......
	defb 001h,007h,00fh,01fh,01fh,01fh,01fh,01fh,01fh,00fh,000h,000h,000h,000h,000h,000h,080h,0e0h,0f0h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f0h,000h,000h,000h,000h,000h,000h	; f040  ................................
	defb 000h,000h,000h,000h,000h,020h,060h,0c0h,0c0h,000h,000h,010h,01ch,00ch,00ch,000h,000h,000h,000h,000h,004h,006h,003h,000h,000h,000h,000h,008h,030h,000h,000h,000h	; f060  ..... `.....................0...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,020h,030h,01fh,00fh,003h,000h,000h,00ch,000h,000h,000h,000h,000h,000h,004h,004h,004h,00ch,0f8h,0f0h,0c0h,030h,000h,000h	; f080  ........ 0...................0..
	defb 000h,000h,000h,000h,020h,060h,040h,000h,000h,000h,000h,010h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,004h,006h,003h,003h,000h,000h,008h,038h,030h,030h,000h	; f0a0  .... `@.....................800.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,038h,03ch,01fh,00fh,003h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,004h,00ch,01ch,03ch,0f8h,0f0h,0c0h,000h,000h,030h	; f0c0  ........8<...............<.....0
	defb 001h,007h,00fh,01fh,01fh,01ch,018h,012h,002h,000h,000h,000h,000h,000h,000h,000h,080h,0e0h,0f0h,0f8h,0f8h,038h,018h,050h,040h,000h,000h,000h,000h,000h,000h,000h	; f0e0  .....................8.P@.......
	defb 000h,000h,000h,000h,000h,023h,067h,0cdh,0c5h,003h,000h,010h,01ch,00ch,00ch,000h,000h,000h,000h,000h,004h,0c6h,0e3h,0a3h,0a0h,0c0h,000h,008h,030h,000h,000h,000h	; f100  .....#g.....................0...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,038h,03ch,01fh,00fh,003h,000h,000h,00ch,000h,000h,000h,000h,000h,000h,004h,00ch,01ch,03ch,0f8h,0f0h,0c0h,030h,000h,000h	; f120  ........8<...............<...0..
	defb 000h,000h,000h,000h,020h,063h,047h,00dh,005h,003h,000h,010h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,0c4h,0e6h,0a3h,0a3h,0c0h,000h,008h,038h,030h,030h,000h	; f140  .... cG.....................800.
	defb 000h,000h,000h,000h,000h,000h,020h,030h,038h,03ch,01fh,00fh,003h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01ch,03ch,0f8h,0f0h,0c0h,000h,000h,030h	; f160  ...... 08<...............<.....0
	defb 000h,000h,000h,000h,000h,000h,007h,00fh,013h,02dh,03fh,031h,02fh,0d0h,0e8h,0e0h,000h,000h,000h,000h,000h,000h,0c0h,0e0h,090h,068h,0f8h,018h,0e8h,016h,02eh,00eh	; f180  .........-?1/............h......
	defb 010h,01fh,0ffh,0ffh,07fh,03fh,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,0f0h,0feh,0fch,0f8h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f1a0  .....?8.........................
	defb 00ch,012h,000h,004h,010h,00ah,005h,000h,000h,000h,000h,000h,004h,03ch,000h,000h,060h,090h,000h,040h,010h,0a0h,040h,000h,000h,000h,000h,070h,000h,000h,000h,000h	; f1c0  .............<..`..@..@....p....
	defb 010h,01fh,0ffh,07fh,03fh,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,0f0h,0feh,0feh,0fch,0f8h,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f1e0  ....?.................8.........
	defb 00ch,012h,000h,004h,010h,00ah,005h,000h,000h,000h,000h,01ch,000h,000h,000h,000h,060h,090h,000h,040h,010h,0a0h,040h,000h,000h,000h,000h,000h,040h,078h,000h,000h	; f200  ................`..@..@.....@x..
	defb 000h,000h,000h,000h,000h,000h,007h,00fh,01fh,03fh,03fh,03fh,03fh,0d8h,0e0h,080h,000h,000h,000h,000h,000h,000h,0c0h,0e0h,0f0h,0f8h,0f8h,0f8h,0f8h,036h,00eh,000h	; f220  .........????................6..
	defb 01fh,07fh,0ffh,0ffh,07fh,03fh,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f0h,0feh,0feh,0fch,0f8h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f240  .....? .........................
	defb 000h,000h,000h,000h,000h,007h,000h,000h,000h,000h,000h,000h,01ch,03ch,000h,000h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,070h,000h,000h,000h,000h	; f260  .............<.............p....
	defb 01fh,0ffh,0ffh,07fh,03fh,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f0h,0fch,0feh,0feh,0fch,0f8h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f280  ....?...........................
	defb 000h,000h,000h,000h,000h,007h,000h,000h,000h,000h,000h,01ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,000h,070h,078h,000h,000h	; f2a0  ............................px..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,0c0h,0e0h,080h,080h,080h	; f2c0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01ch,00ch,014h,020h,040h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f2e0  ............. @.................
	defb 000h,000h,000h,000h,000h,000h,010h,018h,0fch,018h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f300  ................................
	defb 0a0h,060h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f320  .`..............................
	defb 000h,000h,000h,003h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,080h,080h,0e0h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f340  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,004h,028h,030h,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f360  ...................(08..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,018h,03fh,018h,008h,000h,000h,000h,000h,000h	; f380  ........................?.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,006h,005h	; f3a0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,00fh,00fh,01fh,0f3h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0e0h,0f0h,0f0h,0f8h,0cfh	; f3c0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ch,006h,008h,007h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,030h,060h,010h,0e0h,0c0h	; f3e0  ...........................0`...
	defb 00fh,03fh,07fh,07ch,0f0h,0e0h,0e0h,0e0h,0e0h,070h,07ch,07ah,078h,054h,050h,028h,0f9h,0f7h,0f8h,0fch,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,07fh,0fch,0f8h,070h,000h,000h	; f400  .?.|.....p|zxTP(.............p..
	defb 09fh,0efh,01fh,03fh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,07fh,01fh,03fh,01fh,007h,0e0h,0f8h,0fch,0feh,03fh,00fh,00fh,01eh,07eh,04ah,00ah,014h,000h,080h,0c0h,080h	; f420  ...?.........?......?...~J......
	defb 007h,01fh,03fh,07fh,0fch,0f0h,0f0h,078h,07eh,052h,050h,028h,000h,001h,003h,001h,0f9h,0f7h,0f8h,0fch,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0feh,0f8h,0fch,0f8h,0e0h	; f440  ..?....x~RP(....................
	defb 09fh,0efh,01fh,03fh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0feh,03fh,01fh,00eh,000h,000h,0f0h,0fch,0feh,03eh,00fh,007h,007h,007h,007h,00eh,03eh,05eh,01eh,02ah,00ah,014h	; f460  ...?.......?.......>......>^.*..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,00fh,00fh,01fh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0e0h,0f0h,0f0h,0f8h,0ffh	; f480  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f4a0  ................................
	defb 007h,00fh,01fh,03fh,07fh,0ffh,0f1h,07ch,01eh,06eh,014h,029h,001h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0fch,0f8h,000h,000h,000h	; f4c0  ...?...|.n.)....................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,03fh,01fh,00fh,0f0h,0fch,0feh,07eh,0fch,0f8h,0e0h,050h,000h,080h,080h,080h,000h,080h,0c0h,0c0h	; f4e0  ............??.....~...P........
	defb 00fh,03fh,07fh,07eh,03fh,01fh,007h,00ah,000h,001h,001h,001h,000h,001h,003h,003h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0fch,0f8h,0f0h	; f500  .?.~?...........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,03fh,01fh,000h,000h,000h,0e0h,0f0h,0f8h,0fch,0feh,0ffh,08fh,03eh,078h,076h,028h,094h,080h,000h,000h,000h	; f520  ...........?...........>xv(.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f540  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f560  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,00fh,01fh,03fh,07fh,07fh,0ffh,0ffh,007h,01fh,03fh,03fh,07fh,07fh,0ffh,0ffh,0ffh,0cfh,0c0h,080h,000h,000h,000h,000h	; f580  ...........?......??............
	defb 0e0h,0f8h,0fch,0fch,0feh,0feh,0ffh,0ffh,0ffh,0f3h,003h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0f0h,0fch,0feh,0ffh,0ffh,0ffh,0ffh,0feh	; f5a0  ................................
	defb 0ffh,0ffh,07fh,07fh,03fh,00fh,003h,007h,007h,007h,007h,003h,001h,000h,000h,000h,000h,080h,080h,000h,000h,000h,003h,087h,0ffh,0ffh,0fch,0f0h,0e0h,000h,000h,000h	; f5c0  ....?...........................
	defb 000h,000h,000h,003h,007h,01fh,0ffh,0ffh,0ffh,0ffh,00fh,003h,000h,000h,000h,000h,0fch,0f8h,0e0h,080h,0c0h,0f0h,0f8h,0fch,0feh,0feh,0feh,0feh,0fch,018h,000h,000h	; f5e0  ................................
	defb 000h,030h,033h,019h,04fh,027h,098h,047h,031h,00fh,071h,0ffh,0feh,0feh,0fch,078h,000h,00ch,0cch,098h,0f2h,0e6h,01fh,0ffh,0bfh,0ffh,08fh,0d0h,060h,000h,000h,000h	; f600  .03.O'.G1.q....x............`...
	defb 000h,000h,00ch,066h,0b0h,0d8h,067h,0b8h,0ceh,070h,00eh,000h,001h,001h,000h,000h,000h,000h,030h,066h,00dh,019h,0e0h,000h,040h,000h,070h,02ch,098h,0e0h,000h,000h	; f620  ...f..g..p........0f....@.p,....
	defb 000h,000h,000h,004h,006h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,018h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f640  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,066h,07eh,03ch,000h,000h,000h,000h,000h,000h,000h,000h	; f660  .....................f~<........
	defb 000h,000h,000h,000h,000h,000h,000h,003h,00fh,03fh,07fh,0ffh,0ffh,0ffh,0ffh,07fh,007h,01fh,03fh,03fh,07fh,07fh,0ffh,0ffh,0ffh,0cfh,0c0h,080h,000h,000h,000h,000h	; f680  .........?........??............
	defb 0e0h,0f8h,0fch,0fch,0feh,0feh,0ffh,0ffh,0ffh,0f3h,003h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0f0h,0f8h,0fch,0feh,0feh,0ffh,0ffh	; f6a0  ................................
	defb 03fh,01fh,007h,001h,003h,00fh,01fh,03fh,07fh,07fh,07fh,07fh,03fh,018h,000h,000h,000h,000h,000h,0c0h,0e0h,0f8h,0ffh,0ffh,0ffh,0ffh,0f0h,0c0h,000h,000h,000h,000h	; f6c0  ?......?....?...................
	defb 000h,001h,001h,000h,000h,000h,0c0h,0e1h,0ffh,0ffh,03fh,00fh,007h,000h,000h,000h,0ffh,0ffh,0feh,0feh,0fch,0f0h,0c0h,0e0h,0e0h,0e0h,0e0h,0c0h,080h,000h,000h,000h	; f6e0  ..........?.....................
	defb 000h,030h,033h,019h,04fh,067h,0f8h,0ffh,0fdh,0ffh,0f1h,00bh,006h,000h,000h,000h,000h,00ch,0cch,098h,0f2h,0e4h,019h,0e2h,08ch,0f0h,08eh,0ffh,07fh,07fh,03fh,01eh	; f700  .03.Og........................?.
	defb 000h,000h,00ch,066h,0b0h,098h,007h,000h,002h,000h,00eh,034h,019h,007h,000h,000h,000h,000h,030h,066h,00dh,01bh,0e6h,01dh,073h,00eh,070h,000h,080h,080h,000h,000h	; f720  ...f.......4......0f....s.p.....
	defb 000h,000h,000h,000h,040h,066h,07eh,03ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f740  ....@f~<........................
	defb 000h,000h,000h,010h,018h,00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,060h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f760  ................... `...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f780  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f7a0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f7c0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f7e0  ................................
	defb 007h,00fh,01fh,01ah,010h,004h,000h,000h,000h,001h,01eh,000h,000h,01ch,000h,000h,080h,0c0h,0e0h,0e0h,020h,080h,000h,000h,000h,0e0h,000h,0e0h,000h,000h,000h,000h	; f800  .................... ...........
	defb 000h,000h,000h,005h,00fh,00bh,007h,000h,000h,0c0h,000h,01ch,01ch,000h,000h,000h,018h,018h,000h,000h,0c0h,040h,080h,000h,000h,000h,0e0h,000h,000h,000h,000h,000h	; f820  .....................@..........
	defb 000h,000h,000h,000h,020h,070h,0f8h,0ffh,0ffh,01eh,000h,000h,000h,000h,000h,000h,000h,000h,018h,018h,018h,038h,070h,0f0h,0e0h,000h,000h,000h,000h,000h,000h,000h	; f840  .... p...............8p.........
	defb 007h,00fh,01fh,01ah,010h,004h,000h,000h,000h,01eh,001h,01ch,000h,000h,000h,000h,080h,0c0h,0e0h,0e0h,020h,080h,000h,000h,000h,000h,0e0h,000h,000h,0e0h,000h,000h	; f860  .................... ...........
	defb 000h,000h,000h,005h,00fh,00bh,007h,000h,000h,0c0h,01ch,000h,000h,000h,000h,000h,006h,006h,000h,000h,0c0h,040h,080h,000h,000h,000h,000h,0e0h,0e0h,000h,000h,000h	; f880  .....................@..........
	defb 000h,000h,000h,000h,020h,070h,0f8h,0ffh,0ffh,001h,000h,000h,000h,000h,000h,000h,000h,000h,006h,00eh,01eh,03ch,078h,0f0h,0e0h,0e0h,000h,000h,000h,000h,000h,000h	; f8a0  .... p...............<x.........

; ----------------------------------------------------------------------
; DATOS sprites_titulo: el sprite que acompana al que se lleva al chico en la
;   presentacion (0x8A00)
;   0xf8c0..0xf920  (96 bytes)
DATA_sprites_titulo:
	defb 000h,000h,000h,000h,038h,070h,0f4h,0e0h,0f0h,0e4h,070h,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f8c0  ....8p....p8....................
	defb 000h,000h,000h,000h,004h,00eh,00bh,01fh,00fh,01bh,00eh,004h,000h,000h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f8e0  ................................
	defb 000h,000h,000h,001h,003h,001h,000h,000h,000h,000h,001h,003h,00fh,01fh,07eh,07ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f900  ..............~|................

; ----------------------------------------------------------------------
; DATOS sprites_varios: el tanque verde, las bengalas, las bolas de fuego, el
;   brazo de la pistola de bengalas, el gris, disparos, la caida, las
;   explosiones y el cuchillo
;   0xf920..0xfd80  (1120 bytes)
DATA_sprites_varios:
	defb 01fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,000h,07fh,07fh,060h,04fh,050h,057h,037h,02eh,02eh,05fh,05ch,05bh,057h,057h,053h	; f920  .???????????????...`OPW7.._\[WWS
	defb 080h,080h,080h,09fh,0b0h,0afh,0a8h,0c8h,0d1h,0d1h,0a0h,0a3h,0a4h,0a8h,0a8h,0ach,001h,001h,001h,0f9h,00dh,0f5h,015h,0d3h,02bh,0ebh,0c5h,085h,045h,025h,025h,065h	; f940  ........................+...E%%e
	defb 000h,0feh,0feh,006h,0f2h,00ah,0eah,02ch,0d4h,014h,03ah,07ah,0bah,0dah,0dah,09ah,0f8h,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch	; f960  .......,..:z....................
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,01fh,058h,06ch,06fh,020h,057h,036h,065h,051h,03dh,07dh,07dh,07dh,07dh,07ch,07fh,000h	; f980  ???????????????.Xlo W6eQ=}}}}|..
	defb 0a7h,093h,090h,0dfh,0a8h,0c9h,09ah,0aeh,0c2h,082h,082h,082h,082h,083h,080h,080h,0c5h,089h,009h,0fbh,015h,093h,059h,075h,043h,041h,041h,041h,041h,0c1h,001h,001h	; f9a0  ......................YuCAAAA...
	defb 03ah,076h,0f6h,004h,0eah,06ch,0a6h,08ah,0bch,0beh,0beh,0beh,0beh,03eh,0feh,000h,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0f8h	; f9c0  :v...l.......>..................
	defb 050h,028h,07ch,0b8h,074h,028h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f9e0  P(|.t(..........................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,018h,018h,018h,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fa00  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,007h,00eh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fa20  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,07fh,000h,000h,000h	; fa40  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,007h,003h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,0c0h,0e0h,070h,030h	; fa60  ..............................p0
	defb 000h,000h,000h,000h,000h,000h,000h,018h,018h,018h,018h,018h,018h,018h,018h,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fa80  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,018h,038h,070h,0e0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; faa0  ........8p......................
	defb 000h,000h,000h,0fch,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fac0  ................................
	defb 018h,01ch,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fae0  ................................
	defb 000h,000h,000h,000h,000h,001h,000h,005h,000h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,080h,040h,0a0h,000h,080h,000h,000h,000h,000h,000h	; fb00  ..................... .@........
	defb 000h,000h,000h,000h,001h,005h,003h,008h,005h,00eh,001h,002h,000h,000h,000h,000h,000h,000h,000h,000h,040h,0a0h,0c0h,0b0h,040h,020h,040h,0c0h,000h,000h,000h,000h	; fb20  ....................@...@ @.....
	defb 000h,000h,000h,001h,007h,008h,01ah,00ah,01ch,008h,015h,00eh,005h,000h,000h,000h,000h,000h,000h,040h,000h,0e0h,050h,020h,070h,020h,050h,0f0h,040h,000h,000h,000h	; fb40  ...................@..P p P.@...
	defb 000h,000h,000h,001h,00ah,004h,00dh,000h,014h,008h,00ah,004h,001h,000h,000h,000h,000h,000h,000h,000h,0c0h,020h,050h,020h,010h,0a0h,040h,0a0h,080h,000h,000h,000h	; fb60  ..................... P ..@.....
	defb 000h,000h,000h,000h,000h,001h,001h,003h,007h,007h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,0c0h,0f0h,0f0h,0e0h,0c0h,0c0h,000h,000h,000h,000h	; fb80  ................................
	defb 000h,000h,000h,003h,007h,00bh,00fh,01fh,02fh,02fh,01fh,017h,00fh,003h,000h,000h,000h,000h,000h,000h,0b0h,0f8h,0f8h,0d0h,0f0h,0f8h,0e8h,0d0h,0e0h,080h,000h,000h	; fba0  ........//......................
	defb 000h,01bh,03eh,03dh,03fh,05fh,0bfh,0dfh,0ffh,07fh,02fh,02fh,037h,03bh,01fh,000h,0c0h,0e0h,07ch,0feh,0feh,0ffh,0fah,0fch,0feh,0fbh,0fbh,0f7h,0feh,0b8h,0f0h,0e0h	; fbc0  ..>=?_....//7;....|.............
	defb 000h,000h,000h,004h,003h,026h,00ch,008h,00dh,007h,002h,008h,000h,000h,000h,000h,000h,000h,000h,040h,080h,0c0h,040h,040h,020h,040h,0c0h,000h,000h,000h,000h,000h	; fbe0  .....&.............@..@@ @......
	defb 000h,000h,003h,007h,00fh,00fh,005h,000h,002h,000h,000h,000h,004h,003h,000h,000h,000h,000h,0c0h,0e0h,0f0h,0f0h,060h,000h,040h,000h,000h,000h,020h,0c0h,000h,000h	; fc00  ......................`.@... ...
	defb 000h,000h,000h,000h,000h,000h,00ah,00fh,005h,003h,000h,030h,038h,030h,000h,000h,000h,000h,000h,000h,000h,000h,090h,0f0h,0a0h,0c0h,00ch,01ch,000h,000h,000h,000h	; fc20  ...........080..................
	defb 000h,000h,000h,000h,000h,030h,070h,0f0h,0f8h,0fch,0ffh,04fh,003h,00ch,00fh,006h,000h,000h,000h,000h,000h,000h,00ch,00eh,01fh,03fh,0f3h,0e2h,0d0h,030h,0f0h,060h	; fc40  .....0p....O.............?...0.`
	defb 000h,000h,000h,006h,00eh,00eh,000h,007h,00bh,007h,00fh,00fh,00fh,00fh,007h,003h,000h,000h,000h,060h,070h,070h,000h,0e0h,0d0h,0e0h,0f0h,0f0h,0f0h,0f0h,0e0h,0c0h	; fc60  ...................`pp..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,030h,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ch,01ch	; fc80  ..............08................
	defb 000h,000h,000h,000h,000h,000h,00fh,008h,004h,018h,070h,070h,0f0h,0f0h,0c8h,000h,000h,000h,000h,000h,000h,000h,0f0h,010h,020h,018h,00eh,00eh,00fh,00fh,013h,000h	; fca0  ..........pp............ .......
	defb 00ch,00ch,000h,000h,000h,00fh,000h,000h,000h,007h,00fh,00fh,00fh,00fh,007h,003h,018h,01ch,000h,000h,000h,0f8h,000h,000h,000h,000h,0c0h,090h,000h,0a0h,0e0h,0c0h	; fcc0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,000h,000h,000h,000h,000h,018h,01ch,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0e0h,030h,060h,0f0h,050h,007h,003h	; fce0  ..........................0`.P..
	defb 000h,010h,03ch,03fh,01fh,000h,00fh,03fh,07ch,078h,0f0h,0f0h,0f0h,070h,020h,000h,000h,004h,03eh,0feh,0f8h,000h,0f0h,0fch,03ch,01eh,00fh,00fh,007h,007h,000h,000h	; fd00  ..<?...?|x...p ...>.....<.......
	defb 000h,039h,07ch,0feh,0fah,0f7h,07ch,038h,000h,000h,000h,000h,000h,000h,000h,000h,040h,010h,040h,040h,040h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fd20  .9|...|8........@.@@@...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fd40  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fd60  ................................

; ----------------------------------------------------------------------
; DATOS firma_2: "GOBLIN", en un hueco de la pagina 3
;   0xfd80..0xfd86  (6 bytes)
DATA_firma_2:
	defb 047h,04fh,042h,04ch,049h,04eh	; fd80

; ----------------------------------------------------------------------
; DATOS sprites_tanque_gris: el tanque gris (0xFDA0), el cuchillo (0xFE60) y
;   ceros; 0xF0 en el ultimo byte
;   0xfd86..0x10000  (634 bytes)
DATA_sprites_tanque_gris:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fd86  ..........................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02fh,06fh,070h,07fh,070h,06fh,06ch,05bh,057h,033h,038h,04ch,027h,076h,0edh	; fda0  ................./op.pol[W38L'v.
	defb 000h,0f4h,0f6h,00eh,0feh,00eh,0f6h,036h,0dah,0eah,0cch,01ch,032h,0e4h,06eh,0b7h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fdc0  .......6....2.n.................
	defb 001h,003h,007h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0d5h,0b9h,07dh,07dh,03dh,001h,07dh,07ch,07eh,03fh,000h,000h,000h,000h,000h,000h	; fde0  ..................}}=.}|~?......
	defb 0abh,09dh,0beh,0beh,0bch,080h,0beh,03eh,07eh,0fch,000h,000h,000h,000h,000h,000h,080h,0c0h,0e0h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fe00  .......>~..........@............
	defb 07fh,0d0h,090h,09fh,080h,08fh,090h,093h,0a4h,0a8h,0cch,0c7h,0b3h,0d8h,089h,012h,0feh,00bh,009h,0f9h,001h,0f1h,009h,0c9h,025h,015h,033h,0e3h,0cdh,01bh,091h,048h	; fe20  ........................%.3....H
	defb 02ah,046h,082h,082h,0c2h,0feh,082h,083h,081h,0c0h,07fh,000h,000h,000h,000h,000h,054h,062h,041h,041h,043h,07fh,041h,0c1h,081h,003h,0feh,000h,000h,000h,000h,000h	; fe40  *F..............TbAAC.A.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,080h,080h,080h,080h,080h	; fe60  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,008h,010h,020h,040h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fe80  ............. @.................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fea0  ................................
	defb 080h,040h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fec0  .@ .............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,080h,080h,080h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; fee0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,004h,008h,010h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ff00  ..................... ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03fh,000h,000h,000h,000h,000h,000h,000h	; ff20  ........................?.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,002h,001h	; ff40  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ff60  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ff80  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ffa0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ffc0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f0h	; ffe0  ................................
