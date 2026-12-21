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
	ffcomm db "/bin/ffmpeg -i '%s' -i /tmp/rubia.mp3 -filter_complex ", 34, "[0:a]volume=enable='gte(t,%s)':volume=0[a0];[1:a]adelay=%s000:all=1[a1];[a0][a1]amix=inputs=2:duration=first:dropout_transition=0[aout]", 34, " -map 0:v -map ", 34, "[aout]", 34, " -c:v copy -c:a aac enrubiado.mp4", 0
	; primer %s = dir. del video (argv[1])
	; segundo %s y tercer %s = segundos (argv[2])

	
	rubialink db "https://github.com/pasteluengas/rubiadd/raw/refs/heads/main/static/rubia.mp3", 0
	rubiafile db "/tmp/rubia.mp3", 0
	mode db "wb", 0
	
	estado0 db "Que defecto he encontrado en mí?", 10, "Error de ejecucion durante: %s", 10, 0
	estado1 db "Descarga de rubia", 0
	estado2 db "Deteccion de parametros", 0
	estado3 db "Edicion del video", 0

	bye db "El programita se va a cerrar byeee.", 0
	
    CURLOPT_URL            equ 10002   ; CURLOPTTYPE_OBJECTPOINT (10000) + 2
    CURLOPT_WRITEDATA      equ 10001   ; CURLOPTTYPE_OBJECTPOINT (10000) + 1
    CURLOPT_FOLLOWLOCATION equ 52      ; CURLOPTTYPE_LONG (0) + 52
    CURLOPT_FAILONERROR    equ 45      ; CURLOPTTYPE_LONG (0) + 45
    CURL_GLOBAL_DEFAULT    equ 3

section .bss
    curl_handle resd 1
    file_ptr    resd 1
    commie 		resb 1024


section .text
	global	main
	extern curl_global_init
    extern curl_easy_init
    extern curl_easy_setopt
    extern curl_easy_perform
    extern curl_easy_strerror
    extern curl_easy_cleanup
    extern curl_global_cleanup
    extern fopen
    extern fclose
    extern sprintf
	extern printf
	extern system
	
main:
	push ebp
	mov ebp, esp

	;; queda pendiente buscar los argv[1] y argv[2]
	mov ebx, estado2
	mov eax, [ebp + 8]
	cmp eax, 3
	jne error

	;; aqui vamos  a generar el comando
	mov esi, [ebp + 12]
	mov eax, [esi + 8]
	push eax
	push eax
	mov eax, [esi + 4]
	push eax
	push ffcomm
	push commie
	call sprintf
	add esp, 20

descarga:
	mov ebx, estado1

	; se inicializa el curlib y el file
	push CURL_GLOBAL_DEFAULT
	call curl_global_init
	add esp, 4

	call curl_easy_init
    test eax, eax
    jz error
    mov [curl_handle], eax

    push mode
    push rubiafile
    call fopen
    add esp, 8
    test eax, eax
    jz error
	mov [file_ptr], eax


	; se setean opciones
	push rubialink
	push CURLOPT_URL
	push dword [curl_handle]
	call curl_easy_setopt
	add esp, 12
	
	push 1
    push CURLOPT_FOLLOWLOCATION
    push dword [curl_handle]
    call curl_easy_setopt
    add esp, 12

	push dword [file_ptr]
    push CURLOPT_WRITEDATA
    push dword [curl_handle]
    call curl_easy_setopt
    add esp, 12

	push dword [file_ptr]
    push CURLOPT_WRITEDATA
    push dword [curl_handle]
    call curl_easy_setopt
    add esp, 12
			
	push 1
    push CURLOPT_FAILONERROR
    push dword [curl_handle]
    call curl_easy_setopt
    add esp, 12

    push dword [curl_handle]
    call curl_easy_perform
    add esp, 4

    test eax, eax
    jnz error


ffmpejecutacion:
	mov ebx, estado3

	push commie
	call system
	add esp, 4

	cmp eax, -1
	je error
	
    jmp excit

error:
	push ebx
	push estado0
	call printf
	add esp, 8

excit:
	push bye
	call printf
	add esp, 4

	mov eax, 1
	mov ebx, 0
	int 0x80
