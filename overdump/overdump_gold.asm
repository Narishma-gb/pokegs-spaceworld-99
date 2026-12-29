SECTION "Bank 00 Overdump", ROM0[$3d70]

INCLUDE "overdump/bank_00.asm"


SECTION "Bank 01 Overdump", ROMX[$7efb], BANK[1]

INCLUDE "overdump/bank_01.asm"


SECTION "Bank 02 Overdump", ROMX[$7b5d], BANK[2]

INCLUDE "overdump/bank_02.asm"


SECTION "Bank 03 Overdump", ROMX[$7f60], BANK[3]

INCLUDE "overdump/bank_03.asm"


SECTION "Bank 04 Overdump", ROMX[$7ed4], BANK[4]

INCLUDE "overdump/bank_04.asm"


SECTION "Bank 05 Overdump", ROMX[$7d03], BANK[5]

INCLUDE "overdump/bank_05.asm"


SECTION "Bank 09 Overdump", ROMX[$7ec6], BANK[9]

INCLUDE "overdump/bank_09.asm"


SECTION "Bank 0d Overdump", ROMX[$7fbf], BANK[13]

INCLUDE "overdump/bank_0d.asm"


SECTION "Bank 0e Overdump", ROMX[$7f43], BANK[14]

INCLUDE "overdump/bank_0e.asm"


SECTION "Bank 0f Overdump", ROMX[$7f0f], BANK[15]

; partial overdump of BattleCommandPointers
	db HIGH(BattleCommand_CheckRollout)

INCLUDE "overdump/bank_0f.asm"

; another partial overdump of BattleCommandPointers
	dw BattleCommand_MoveDelay
	dw BattleCommand_MoveAnim
	dw BattleCommand_TriStatusChance
	dw BattleCommand_SuperEffectiveLoopText
	dw BattleCommand_StartLoop


SECTION "Bank 13 Overdump", ROMX[$7ffd], BANK[19]

	db $2f, $07


SECTION "Bank 16 Overdump", ROMX[$7ff2], BANK[22]

; partial overdump of Teacher M's pic
INCBIN "gfx/trainers/teacher_m.2bpp.lz", 329


SECTION "Bank 17 Overdump", ROMX[$7fd1], BANK[23]

; partial overdump of Mew's back pic
INCBIN "gfx/pokemon/mew/back.2bpp.lz", 288


SECTION "Bank 18 Overdump", ROMX[$7fe7], BANK[24]

; partial overdump of Xatu's back pic
INCBIN "gfx/pokemon/xatu/back.2bpp.lz", 295


SECTION "Bank 19 Overdump", ROMX[$7fed], BANK[25]

; partial overdump of Igglybuff's back pic
INCBIN "gfx/pokemon/igglybuff/back.2bpp.lz", 239


SECTION "Bank 1b Overdump", ROMX[$7fff], BANK[27]

	db $ff


SECTION "Bank 1c Overdump", ROMX[$7fff], BANK[28]

	db $ff


SECTION "Bank 25 Overdump", ROMX[$7daa], BANK[37]

INCLUDE "overdump/bank_25.asm"


SECTION "Bank 27 Overdump", ROMX[$7ff6], BANK[39]

INCLUDE "overdump/bank_27.asm"


SECTION "Bank 2c Overdump", ROMX[$7ff4], BANK[44]

INCLUDE "overdump/bank_2c.asm"


SECTION "Bank 2f Overdump", ROMX[$7fed], BANK[47]

; partial overdump of OaksLab_MapEvents
	db 4 + 4, 1 + 4, SPRITEMOVEDATA_WANDER
	dn 1, 1
	db -1, -1
	dn 0, OBJECTTYPE_SCRIPT
	db 0
	dw $7bf5 ; OaksAssistant3Script
	dw -1


SECTION "Bank 35 Overdump", ROMX[$7fd8], BANK[53]

; partial overdump of SeafoamGym_MapEvents
	db 5 + 4, SPRITEMOVEDATA_STANDING_DOWN
	dn 0, 0
	db -1, -1
	dn PAL_NPC_BROWN, OBJECTTYPE_SCRIPT
	db 0
	dw $7daf ; SeafoamGymBlaineScript
	dw -1

	db SPRITE_GYM_GUIDE, 5 + 4, 6 + 4, SPRITEMOVEDATA_STANDING_UP
	dn 0, 0
	db -1, -1
	dn PAL_NPC_BLUE, OBJECTTYPE_SCRIPT
	db 0
	dw $7de5 ; SeafoamGymGuideScript
	dw EVENT_SEAFOAM_GYM_GYM_GUIDE

; another partial overdump of SeafoamGym_MapEvents
	dw $7de9 ; SeafoamGymGuideScript
	dw EVENT_SEAFOAM_GYM_GYM_GUIDE

; another partial overdump of Route8_MapEvents
	db 27 + 4, SPRITEMOVEDATA_STANDING_RIGHT
	dn 0, 0
	db -1, -1
	dn PAL_NPC_BROWN, OBJECTTYPE_TRAINER
	db 2
	dw $7dd0 ; TrainerSupernerdTom
	dw -1


SECTION "Bank 3c Overdump", ROMX[$7f38], BANK[60]

INCLUDE "overdump/bank_3c.asm"


SECTION "Bank 3d Overdump", ROMX[$7f35], BANK[61]

; partial overdump of Music_PokeFluteChannel_Ch3
Overdump_Music_PokeFluteChannel_Ch3_partial:
	note C_, 2
	octave 5
	note F_, 2
	note E_, 2
	note F_, 2
	octave 6
	note C_, 4
	rest 4
	octave 4
	note C_, 2
	octave 5
	note G_, 2
	note F#, 2
	note G_, 2
	octave 6
	note C_, 4
	octave 5
	note B_, 2
	note A_, 2
	note B_, 4
	note A_, 2
	note G_, 2
	note A_, 4
	note G_, 2
	note F#, 2
	note G_, 8
	rest 4
	sound_call .sub1
	sound_loop 0, $7f33 ; .mainloop

.sub1:
	octave 5
	note E_, 2
	note F_, 2
	note G_, 4
	note A_, 2
	note G_, 2
	octave 6
	note C_, 4
	note C_, 2
	note D_, 2
	note C_, 2
	octave 5
	note G_, 2
	note A_, 2
	note F_, 2
	note G_, 4
	sound_ret

; another partial overdump of Music_PokeFluteChannel_Ch3
	db $7f ; HIGH(.mainloop)

	octave 5
	note E_, 2
	note F_, 2
	note G_, 4
	note A_, 2
	note G_, 2
	octave 6
	note C_, 4
	note C_, 2
	note D_, 2
	note C_, 2
	octave 5
	note G_, 2
	note A_, 2
	note F_, 2
	note G_, 4
	sound_ret


SECTION "Bank 3e Overdump", ROMX[$7d1d], BANK[62]

INCLUDE "overdump/bank_3e.asm"
