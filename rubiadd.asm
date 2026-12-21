; Name:     rubiadd.asm
; Assemble: nasm -felf32 rubiadd.asm
; Link:     gcc -m32 -o rubiadd rubiadd.o
; Run:      ./rubiadd arg1 arg2 arg3

;	EXPLICACION GAMER:
;	1. DESCARGA EL ARCHIVO DE RUBIA Y LO METE EN /tmp
;	2. RECIBE PARAMETROS POR EBP DEL VIDEO Y EL
;	   MINUTO EXACTO DONDE PONER RUBIA
;	3. FORMULA EL COMANDO DE FFMPEG DE ffcomm
;	4. LLAMA AL BINARIO DE FFMPEG Y EJECUTA
;	5. LOL

section .data
	ffcomm db "aqui iria el codigo de ffmpeg para poner %s en %s"
	
