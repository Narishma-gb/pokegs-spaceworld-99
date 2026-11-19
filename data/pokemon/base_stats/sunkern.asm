	db SUNKERN ; 191

	db  10,  10,  10,  10,  10,  10
	;   hp  atk  def  spd  sat  sdf

	db NORMAL, NORMAL ; type
	db 10 ; catch rate
	db 10 ; base exp
	db NORMAL, NORMAL ; items
	db GENDER_F50 ; gender ratio
	db 100 ; unknown 1
	db 0 ; step cycles to hatch
	db 5 ; unknown 2
	INCBIN "gfx/pokemon/sunkern/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_PLANT, EGG_PLANT ; egg groups

	; tm/hm learnset
	tmhm
	; end
