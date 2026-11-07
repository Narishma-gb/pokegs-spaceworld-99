; partial overdump of AppearUser
	ret

Overdump_ResetDamage:
	xor a
	ld [wCurDamage], a
	ld [wCurDamage + 1], a
	ret
