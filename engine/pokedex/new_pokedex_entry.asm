NewPokedexEntry:
	ldh a, [hMapAnims]
	push af
	xor a
	ldh [hMapAnims], a
	call LowVolume
	call ClearBGPalettes
	call ClearTilemap
	call UpdateSprites
	call ClearSprites
	farcall _NewPokedexEntry
	call WaitPressAorB_BlinkCursor
	call MaxVolume
	pop af
	ldh [hMapAnims], a
	ret
