	db CHINCHOU ; 170

	db  10,  10,  10,  10,  10,  10
	;   hp  atk  def  spd  sat  sdf

	db NORMAL, NORMAL ; type
	db 10 ; catch rate
	db 10 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 0 ; step cycles to hatch
	db 5 ; unknown 2
	INCBIN "gfx/pokemon/chinchou/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	; tm/hm learnset
	tmhm HIDDEN_POWER, PROTECT, ENDURE, FRUSTRATION, RETURN
	; end
