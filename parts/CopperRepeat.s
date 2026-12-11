; Copper list for repeating pattern tests
	org	$0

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
	dc.w	$00e1,$80fe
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

; Color white macro for repeating pattern tests
COLORW: MACRO
	REPT 16
	dc.w	$0180,($0fff-(REPTN<<8|REPTN<<4|REPTN))
	ENDR
	ENDM

; Color red macro for repeating pattern tests
COLORR: MACRO
	REPT 16
	dc.w	$0180,($0f00-(REPTN<<8))
	ENDR
	ENDM

; Color green macro for repeating pattern tests
COLORG: MACRO
	REPT 16
	dc.w	$0180,($00f0-(REPTN<<4))
	ENDR
	ENDM

; Color blue macro for repeating pattern tests
COLORB: MACRO
	REPT 16
	dc.w	$0180,($000f-(REPTN))
	ENDR
	ENDM

CopperRepeat:
	dc.w	$01FC,$0000
	dc.w	$0180,$000f
	; Copper Rows Start ----------------------------------------------------
	dc.w	$2701,$fffe	;Must start line divisable by 8 - 1

	; Copper Rows ----------------------------------------------------------
.cr00:	WLSTRT
	COLORW
	WLEND
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr00		; set Copper 2 location to start of Copper repeat pattern
	SKIP			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr01:	WLSTRT
	COLORR
	WLEND
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr01		; set Copper 2 location to start of Copper repeat pattern
	SKIP			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr02:	WLSTRT
	COLORG
	WLEND
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr02		; set Copper 2 location to start of Copper repeat pattern
	SKIP			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr03:	WLSTRT
	COLORB
	WLEND
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr03		; set Copper 2 location to start of Copper repeat pattern
	SKIP			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr04:	WLSTRT
	COLORW
	WLEND
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr04		; set Copper 2 location to start of Copper repeat pattern
	SKIP			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr05:	WLSTRT
	COLORR
	WLEND
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr05		; set Copper 2 location to start of Copper repeat pattern
	SKIP			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr06:	WLSTRT
	COLORG
	WLEND
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr06		; set Copper 2 location to start of Copper repeat pattern
	SKIP			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr07:	WLSTRT
	COLORB
	WLEND
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr07		; set Copper 2 location to start of Copper repeat pattern
	SKIP			; skip jump for block repeat
	COPJMP2			; jump back to block start


.cr08:	WLSTRT
	COLORW
	WLEND
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr08		; set Copper 2 location to start of Copper repeat pattern
	SKIP			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr09:	WLSTRT
	COLORR
	WLEND
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr09		; set Copper 2 location to start of Copper repeat pattern
	SKIP			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr10:	WLSTRT
	COLORG
	WLEND
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr10		; set Copper 2 location to start of Copper repeat pattern
	SKIP			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr11:	WLSTRT1
	COLORB
	WLEND1
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr11		; set Copper 2 location to start of Copper repeat pattern
	SKIP1			; skip jump for block repeat
	COPJMP2			; jump back to block start


.cr12:	WLSTRT1
	COLORW
	WLEND1
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr12		; set Copper 2 location to start of Copper repeat pattern
	SKIP1			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr13:	WLSTRT1
	COLORR
	WLEND1
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr13		; set Copper 2 location to start of Copper repeat pattern
	SKIP1			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr14:	WLSTRT1
	COLORG
	WLEND1
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr14		; set Copper 2 location to start of Copper repeat pattern
	SKIP1			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr15:	WLSTRT1
	COLORB
	WLEND1
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr15		; set Copper 2 location to start of Copper repeat pattern
	SKIP1			; skip jump for block repeat
	COPJMP2			; jump back to block start


.cr16:	WLSTRT1
	COLORW
	WLEND1
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr16		; set Copper 2 location to start of Copper repeat pattern
	SKIP1			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr17:	WLSTRT1
	COLORR
	WLEND1
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr17		; set Copper 2 location to start of Copper repeat pattern
	SKIP1			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr18:	WLSTRT1
	COLORG
	WLEND1
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr18		; set Copper 2 location to start of Copper repeat pattern
	SKIP1			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr19:	WLSTRT1
	COLORB
	WLEND1
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr19		; set Copper 2 location to start of Copper repeat pattern
	SKIP1			; skip jump for block repeat
	COPJMP2			; jump back to block start


.cr20:	WLSTRT1
	COLORW
	WLEND1
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr20		; set Copper 2 location to start of Copper repeat pattern
	SKIP1			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr21:	WLSTRT1
	COLORR
	WLEND1
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr21		; set Copper 2 location to start of Copper repeat pattern
	SKIP1			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr22:	WLSTRT1
	COLORG
	WLEND1
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr22		; set Copper 2 location to start of Copper repeat pattern
	SKIP1			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr23:	WLSTRT1
	COLORB
	WLEND1
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr23		; set Copper 2 location to start of Copper repeat pattern
	SKIP1			; skip jump for block repeat
	COPJMP2			; jump back to block start


.cr24:	WLSTRT1
	COLORW
	WLEND1
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr24		; set Copper 2 location to start of Copper repeat pattern
	SKIP1			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr25:	WLSTRT1
	COLORR
	WLEND1
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr25		; set Copper 2 location to start of Copper repeat pattern
	SKIP1			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr26:	WLSTRT1
	COLORG
	WLEND1
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr26		; set Copper 2 location to start of Copper repeat pattern
	SKIP1			; skip jump for block repeat
	COPJMP2			; jump back to block start

	dc.w	$ffe1,$fffe	; hack

.cr27:	WLSTRT
	COLORB
	WLEND
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr27		; set Copper 2 location to start of Copper repeat pattern
	SKIP			; skip jump for block repeat
	COPJMP2			; jump back to block start


.cr28:	WLSTRT
	COLORW
	WLEND
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr28		; set Copper 2 location to start of Copper repeat pattern
	SKIP			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr29:	WLSTRT
	COLORR
	WLEND
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr29		; set Copper 2 location to start of Copper repeat pattern
	SKIP			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr30:	WLSTRT
	COLORG
	WLEND
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr30		; set Copper 2 location to start of Copper repeat pattern
	SKIP			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr31:	WLSTRT
	COLORB
	WLEND
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr31		; set Copper 2 location to start of Copper repeat pattern
	SKIP			; skip jump for block repeat
	COPJMP2			; jump back to block start

.cr32:	WLSTRT
	COLORW
	WLEND
	dc.w	$0180,$0f00
	dc.w	$0180,$0000
	COP2LC	.cr32		; set Copper 2 location to start of Copper repeat pattern
	SKIP			; skip jump for block repeat
	COPJMP2			; jump back to block start

	dc.w	$0180,$0ff0
	; Copper end ----------------------------------------------------------
	dc.w	$ffff,$fffe,$ffff,$fffe
