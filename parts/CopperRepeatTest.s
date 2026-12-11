; Copper list for repeating pattern tests
	org	$0

; Color white macro for repeating pattern tests
; \1	colors repeat
COLORW: MACRO
	REPT \1
	dc.w	$0180,$0fff-((REPTN&$f)<<8|(REPTN&$f)<<4|REPTN&$f)
	ENDR
	ENDM

; Color red macro for repeating pattern tests
; \1	colors repeat
COLORR: MACRO
	REPT \1
	dc.w	$0180,$0f00-((REPTN&$f)<<8)
	ENDR
	ENDM

; Color green macro for repeating pattern tests
; \1	colors repeat
COLORG: MACRO
	REPT \1
	dc.w	$0180,$00f0-((REPTN&$f)<<4)
	ENDR
	ENDM

; Color blue macro for repeating pattern tests
; \1	colors repeat
COLORB: MACRO
	REPT \1
	dc.w	$0180,$000f-(REPTN&$f)
	ENDR
	ENDM

;Copper 1 location set
; \1	value.l
COP1LC:	MACRO
	dc.w	$0080,\1>>16,$0082,\1
	ENDM
;Copper 1 location jump
COPJMP1:MACRO
	dc.w	$0088,$0000
	ENDM

;Copper 2 location set
; \1	value.l
COP2LC:	MACRO
	dc.w	$0084,\1>>16,$0086,\1
	ENDM
;Copper 2 location jump
COPJMP2:MACRO
	dc.w	$008A,$0000
	ENDM

;Wait for line start, before beam reaches the line 127
WLSTRT: MACRO
	dc.w	$0039,$80fe
	ENDM
;Wait for line end, before beam reaches the line 127
WLEND:	MACRO
	dc.w	$00d5,$80fe
	ENDM
; Skip next instruction macro, before beam reaches the line 127
SKIP:	MACRO
	dc.w	$0701,$8701
	ENDM

;Wait for line start, after beam has passed line 127
WLSTRT1:MACRO
	dc.w	$8039,$80fe
	ENDM
;Wait for line end, after beam has passed line 127
WLEND1: MACRO
	dc.w	$80e1,$80fe
	ENDM
; Skip next instruction macro, after beam has passed line 127
SKIP1:	MACRO
	dc.w	$8701,$8701
	ENDM

CopperRepeat00:
	dc.w	$01fc,$0000			;AGA-Fix
	dc.w	$0180,$000f
	
	dc.w	$27e1,$fffe	;Must start line divisable by 8 - 1
.bck00	dc.w	$0019,$80fe
	COP2LC	.cl00
	COP1LC	.bck00
	SKIP
	COPJMP2			; jump back to block start

.bck07

	dc.w	$0180,$0ff0
	COP1LC	CopperRepeat00
	; Copper end ----------------------------------------------------------
	dc.w	$ffff,$fffe,$ffff,$fffe

.cl00:	COLORW	42
	dc.w	$0180,$0f00
	COPJMP1			; jump back


CopperRepeat01:
	dc.w	$01fc,$0000			;AGA-Fix
	dc.w	$008e,$2c81			;DIWSTRT
	dc.w	$0090,$2cc1			;DIWSTOP
	dc.w	$0092,$0038			;DDFSTRT
	dc.w	$0094,$00d0			;DDFSTOP
	dc.w	$0100,$0000			;BPLCON0
	dc.w	$0102,$0000			;BPLCON1
	dc.w	$0104,$0000			;BPLCON2
	dc.w	$0106,$0000			;BPLCON3
	dc.w	$0108,$0000			;BPL1MOD
	dc.w	$010a,$0000			;BPL2MOD
	;dc.w	$0096,$8280			;DMACON
	dc.w	$0180,$000f
	; Copper Rows Start ----------------------------------------------------
	dc.w	$2801,$fffe	;Must start line divisable by 8 - 1

	; Copper Rows ----------------------------------------------------------
.cr00:	COP2LC	.cr00		; set Copper 2 location to start of Copper repeat pattern
	WLSTRT
	COLORW	40
	;WLEND
	;dc.w	$0180,$0f00
	SKIP			; skip jump for block repeat
	COPJMP2			; jump back to block start
	;dc.w	$0180,$0000

.cr01:	COP2LC	.cr01		; set Copper 2 location to start of Copper repeat pattern
	WLSTRT
	COLORR	32
	WLEND
	dc.w	$0180,$0f00
	SKIP			; skip jump for block repeat
	COPJMP2			; jump back to block start
	;dc.w	$0180,$0000

	dc.w	$3801,$fffe	;Must start line divisable by 8 - 1
	dc.w	$0180,$0f0f
	dc.w	$3901,$fffe	;Must start line divisable by 8 - 1
	dc.w	$0180,$0000


.cr11:	COP2LC	.cr11		; set Copper 2 location to start of Copper repeat pattern
	WLSTRT1
	COLORB	32
	WLEND1
	dc.w	$0180,$0f00
	SKIP1			; skip jump for block repeat
	COPJMP2			; jump back to block start
	;dc.w	$0180,$0000

	dc.w	$0180,$0ff0
	; Copper end ----------------------------------------------------------
	dc.w	$ffff,$fffe,$ffff,$fffe
