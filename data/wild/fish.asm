DEF time_group EQUS "0," ; use the nth TimeFishGroups entry

MACRO fishgroup
; chance, old rod, good rod, super rod
	db \1
	dw \2, \3, \4
ENDM

FishGroups:
; entries correspond to FISHGROUP_* constants
	table_width FISHGROUP_DATA_LENGTH
	fishgroup 50 percent + 1, .Shore_Old,            .Shore_Good,            .Shore_Super
	fishgroup 50 percent + 1, .Ocean_Old,            .Ocean_Good,            .Ocean_Super
	fishgroup 50 percent + 1, .Lake_Old,             .Lake_Good,             .Lake_Super
	fishgroup 50 percent + 1, .Pond_Old,             .Pond_Good,             .Pond_Super
	fishgroup 50 percent + 1, .Dratini_Old,          .Dratini_Good,          .Dratini_Super
	fishgroup 50 percent + 1, .Qwilfish_Swarm_Old,   .Qwilfish_Swarm_Good,   .Qwilfish_Swarm_Super
	fishgroup 50 percent + 1, .Remoraid_Swarm_Old,   .Remoraid_Swarm_Good,   .Remoraid_Swarm_Super
	fishgroup 50 percent + 1, .Gyarados_Old,         .Gyarados_Good,         .Gyarados_Super
	fishgroup 50 percent + 1, .Dratini_2_Old,        .Dratini_2_Good,        .Dratini_2_Super
	fishgroup 50 percent + 1, .WhirlIslands_Old,     .WhirlIslands_Good,     .WhirlIslands_Super
	fishgroup 50 percent + 1, .Qwilfish_Old,         .Qwilfish_Good,         .Qwilfish_Super
	fishgroup 50 percent + 1, .Remoraid_Old,         .Remoraid_Good,         .Remoraid_Super
	fishgroup 50 percent + 1, .Qwilfish_NoSwarm_Old, .Qwilfish_NoSwarm_Good, .Qwilfish_NoSwarm_Super
	assert_table_length NUM_FISHGROUPS

.Shore_Old:
	db  70 percent + 1, MAGIKARP,   15
	db  85 percent + 1, MAGIKARP,   15
	db 100 percent,     MAGIKARP,   15
.Shore_Good:
	db  35 percent,     MAGIKARP,   25
	db  70 percent,     MAGIKARP,   25
	db  90 percent + 1, KRABBY,     25
	db 100 percent,     time_group 0
.Shore_Super:
	db  40 percent,     KRABBY,     35
	db  70 percent,     time_group 1
	db  90 percent + 1, KRABBY,     35
	db 100 percent,     KINGLER,    35

.Ocean_Old:
	db  70 percent + 1, MAGIKARP,   15
	db  85 percent + 1, MAGIKARP,   15
	db 100 percent,     TENTACOOL,  15
.Ocean_Good:
	db  35 percent,     MAGIKARP,   25
	db  70 percent,     TENTACOOL,  25
	db  90 percent + 1, TENTACOOL,  25
	db 100 percent,     time_group 2
.Ocean_Super:
	db  40 percent,     TENTACOOL,  35
	db  70 percent,     time_group 3
	db  90 percent + 1, TENTACOOL,  35
	db 100 percent,     TENTACRUEL, 35

.Lake_Old:
	db  70 percent + 1, MAGIKARP,   15
	db  85 percent + 1, MAGIKARP,   15
	db 100 percent,     GOLDEEN,    15
.Lake_Good:
	db  35 percent,     MAGIKARP,   25
	db  70 percent,     GOLDEEN,    25
	db  90 percent + 1, GOLDEEN,    25
	db 100 percent,     time_group 4
.Lake_Super:
	db  40 percent,     GOLDEEN,    35
	db  70 percent,     time_group 5
	db  90 percent + 1, MAGIKARP,   35
	db 100 percent,     SEAKING,    35

.Pond_Old:
	db  70 percent + 1, MAGIKARP,   15
	db  85 percent + 1, MAGIKARP,   15
	db 100 percent,     POLIWAG,    15
.Pond_Good:
	db  35 percent,     MAGIKARP,   25
	db  70 percent,     POLIWAG,    25
	db  90 percent + 1, POLIWAG,    25
	db 100 percent,     time_group 6
.Pond_Super:
	db  40 percent,     POLIWAG,    35
	db  70 percent,     time_group 7
	db  90 percent + 1, MAGIKARP,   35
	db 100 percent,     POLIWAG,    35

.Dratini_Old:
	db  70 percent + 1, MAGIKARP,   15
	db  85 percent + 1, MAGIKARP,   15
	db 100 percent,     MAGIKARP,   15
.Dratini_Good:
	db  35 percent,     MAGIKARP,   25
	db  70 percent,     MAGIKARP,   25
	db  90 percent + 1, MAGIKARP,   25
	db 100 percent,     time_group 8
.Dratini_Super:
	db  40 percent,     MAGIKARP,   35
	db  70 percent,     time_group 9
	db  90 percent + 1, MAGIKARP,   35
	db 100 percent,     DRAGONAIR,  35

.Qwilfish_Swarm_Old:
	db  70 percent + 1, MAGIKARP,   15
	db  85 percent + 1, MAGIKARP,   15
	db 100 percent,     QWILFISH,   15
.Qwilfish_Swarm_Good:
	db  35 percent,     MAGIKARP,   25
	db  70 percent,     QWILFISH,   25
	db  90 percent + 1, QWILFISH,   25
	db 100 percent,     time_group 10
.Qwilfish_Swarm_Super:
	db  40 percent,     QWILFISH,   35
	db  70 percent,     time_group 11
	db  90 percent + 1, QWILFISH,   35
	db 100 percent,     QWILFISH,   35

.Remoraid_Swarm_Old:
	db  70 percent + 1, GOLDEEN,    15
	db  85 percent + 1, GOLDEEN,    15
	db 100 percent,     SEAKING,    15
.Remoraid_Swarm_Good:
	db  35 percent,     GOLDEEN,    25
	db  70 percent,     SEAKING,    25
	db  90 percent + 1, SEAKING,    25
	db 100 percent,     time_group 12
.Remoraid_Swarm_Super:
	db  40 percent,     SEAKING,    35
	db  70 percent,     time_group 13
	db  90 percent + 1, SEAKING,    35
	db 100 percent,     SEAKING,    35

.Gyarados_Old:
	db  70 percent + 1, MAGIKARP,   15
	db  85 percent + 1, MAGIKARP,   15
	db 100 percent,     MAGIKARP,   15
.Gyarados_Good:
	db  35 percent,     MAGIKARP,   25
	db  70 percent,     MAGIKARP,   25
	db  90 percent + 1, MAGIKARP,   25
	db 100 percent,     time_group 14
.Gyarados_Super:
	db  40 percent,     MAGIKARP,   35
	db  70 percent,     time_group 15
	db  90 percent + 1, MAGIKARP,   35
	db 100 percent,     GYARADOS,   35

.Dratini_2_Old:
	db  70 percent + 1, MAGIKARP,   15
	db  85 percent + 1, MAGIKARP,   15
	db 100 percent,     TENTACOOL,  15
.Dratini_2_Good:
	db  35 percent,     MAGIKARP,   25
	db  70 percent,     TENTACOOL,  25
	db  90 percent + 1, TENTACRUEL, 25
	db 100 percent,     time_group 16
.Dratini_2_Super:
	db  40 percent,     TENTACRUEL, 35
	db  70 percent,     time_group 17
	db  90 percent + 1, TENTACOOL,  35
	db 100 percent,     OCTILLERY,  35

.WhirlIslands_Old:
	db  70 percent + 1, MAGIKARP,   15
	db  85 percent + 1, MAGIKARP,   15
	db 100 percent,     MAGIKARP,   15
.WhirlIslands_Good:
	db  35 percent,     MAGIKARP,   25
	db  70 percent,     MAGIKARP,   25
	db  90 percent + 1, TENTACOOL,  25
	db 100 percent,     time_group 18
.WhirlIslands_Super:
	db  40 percent,     TENTACOOL,  35
	db  70 percent,     time_group 19
	db  90 percent + 1, MAGIKARP,   35
	db 100 percent,     QWILFISH,   35

.Qwilfish_NoSwarm_Old:
.Qwilfish_Old:
	db  70 percent + 1, MAGIKARP,   15
	db  85 percent + 1, MAGIKARP,   15
	db 100 percent,     MAGIKARP,   15
.Qwilfish_NoSwarm_Good:
.Qwilfish_Good:
	db  35 percent,     MAGIKARP,   25
	db  70 percent,     MAGIKARP,   25
	db  90 percent + 1, TENTACOOL,  25
	db 100 percent,     time_group 18
.Qwilfish_NoSwarm_Super:
.Qwilfish_Super:
	db  40 percent,     TENTACOOL,  35
	db  70 percent,     time_group 19
	db  90 percent + 1, MAGIKARP,   35
	db 100 percent,     QWILFISH,   35

.Remoraid_Old:
	db  70 percent + 1, MAGIKARP,   15
	db  85 percent + 1, MAGIKARP,   15
	db 100 percent,     GOLDEEN,    15
.Remoraid_Good:
	db  35 percent,     MAGIKARP,   25
	db  70 percent,     GOLDEEN,    25
	db  90 percent + 1, GOLDEEN,    25
	db 100 percent,     time_group 4
.Remoraid_Super:
	db  40 percent,     GOLDEEN,    35
	db  70 percent,     time_group 5
	db  90 percent + 1, GOLDEEN,    35
	db 100 percent,     SEAKING,    35

TimeFishGroups:
	;  day              nite
	db KRABBY,     25,  STARYU,     25 ; 0
	db KRABBY,     35,  STARYU,     35 ; 1
	db SHELLDER,   25,  SHELLDER,   25 ; 2
	db SHELLDER,   35,  SHELLDER,   35 ; 3
	db GOLDEEN,    25,  GOLDEEN,    25 ; 4
	db GOLDEEN,    35,  GOLDEEN,    35 ; 5
	db POLIWAG,    25,  POLIWAG,    25 ; 6
	db POLIWAG,    35,  POLIWAG,    35 ; 7
	db DRATINI,    25,  DRATINI,    25 ; 8
	db DRATINI,    35,  DRATINI,    35 ; 9
	db QWILFISH,   25,  QWILFISH,   25 ; 10
	db QWILFISH,   35,  QWILFISH,   35 ; 11
	db SEAKING,    25,  SEAKING,    25 ; 12
	db SEAKING,    35,  SEAKING,    35 ; 13
	db MAGIKARP,   25,  MAGIKARP,   25 ; 14
	db MAGIKARP,   35,  MAGIKARP,   35 ; 15
	db REMORAID,   25,  REMORAID,   25 ; 16
	db REMORAID,   35,  REMORAID,   35 ; 17
	db TENTACOOL,  25,  TENTACOOL,  25 ; 18
	db TENTACOOL,  35,  TENTACOOL,  35 ; 19
