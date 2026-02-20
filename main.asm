TITLE MASM Template						(main.asm)

INCLUDE Irvine32.inc
.data
myMessage BYTE "Assembly language program example",0Ah,0

Cesko DB "Cesko", 0
Madarsko DB "Madarsko", 0
Nemecko DB "Nemecko", 0
Polsko DB "Polsko", 0
Rakusko DB "Rakusko", 0
Slovensko DB "Slovensko", 0
Slovinsko DB "Slovinsko", 0
Svajciarsko DB "Svajciarsko", 0

PocetKrajin EQU 8
pocetStatov DD 8

NazvyKrajin DD Cesko, Madarsko, Nemecko, Polsko
			DD Rakusko, Slovensko, Slovinsko, Svajciarsko

HDP DD 47731, 40554, 61909, 44051, 64644, 39260, 48109, 82914
EuraFlagy DD 0, 0, 1, 0, 1, 1, 1, 0

SpravaDruheNajHDP DB "Nazov statu s druhym najvacsim HDP je: ", 0
PriemerHdp DB "Priemerne hdp je: ", 0
SpravaStatyEura DB "Staty ktore maju eura:", 0Ah, 0Dh, 0

sto DD 100
celkovo DD 5449270

.code
main PROC
	call Clrscr

	mov ECX, PocetKrajin
	xor eax, eax		;riadok
	xor ebx, ebx		;krajina naj HDP
	xor esi, esi		;index najvacsie
	xor edi, edi		;index v poli

	najvyssieHDP:
		cmp eax, HDP[edi * 4]
		jl jeVacsie
		inc edi
		loop najvyssieHDP
		jmp vymaz
	jeVacsie:
		mov eax, HDP[edi * 4]
		mov esi, edi
		inc edi
		loop najvyssieHDP
		jmp vymaz
	vymaz:				
		mov HDP[esi * 4], 0			;ESI lebo chcem dat prec najvacsie
		mov ECX, PocetKrajin			;znovu inicializovat
		xor eax, eax		;riadok
		xor ebx, ebx		;krajina naj HDP
		xor esi, esi		;index najvacsie
		xor edi, edi		;index v poli
	druheNajvacsie:
		cmp eax, HDP[edi * 4]
		jl jeVacsie2
		inc edi
		loop druheNajvacsie
		jmp zapis
	jeVacsie2:
		mov eax, HDP[edi * 4]
		mov esi, edi
		inc edi
		loop druheNajvacsie
		jmp zapis
	zapis:
		mov edx, offset SpravaDruheNajHDP
		call WriteString
		mov eax, esi
		call WriteInt
		mov al, 9h
		call WriteChar
		mov edx, NazvyKrajin[esi * 4]
		call WriteString
		call CRLF

	mov ECX, PocetKrajin
	xor eax, eax		;riadok
	xor ebx, ebx		;krajina naj HDP
	xor esi, esi		;index najvacsie
	xor edi, edi		;index v poli
	mov edx, offset SpravaStatyEura
	call WriteString
	majuEuro:
		cmp EuraFlagy[esi * 4], 0
		je nemajuEuro
		;inc esi
		mov edx, NazvyKrajin[esi * 4]
		call WriteString
		call CRLF
		;loop majuEuro

	nemajuEuro:
		inc esi
		loop majuEuro
	;Zadanie 3
	mov edx, offset PriemerHdp
	call writeString

	pokusHokus:
		xor edi, edi
		xor esi, esi
		mov ecx, PocetKrajin

		opakuj:
			mov eax, HDP[esi * 4]
			imul eax, eax, 100
			mov ebx, 5449270  			;5449270
			div ebx           
			

	
	finit
	
	xor esi, esi
	mov ecx, PocetKrajin
	fldz
	priemerneHdp:
		fild HDP[esi * 4]
		fadd
		inc esi
		loop priemerneHdp
		

	fild pocetStatov
	fdiv
	call writeFloat
	call CRLF
	exit
main ENDP

END main