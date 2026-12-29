#Copyright (C) Loweredgames (Lorenzo Giannini)
#Contacted:<https://github.com/Loweredgames>
#This Source Code Form is subject to the terms of the License.
#NOT OFFICIAL MINECRAFT PRODUCT. NOT APPROVED BY OR ASSOCIATED WITH MOJANG STUDIO.
#READING THE COPYRIGHT (C): <https://www.minecraft.net/en-us/terms>


###BUILDING VERSION SYSTEM


##SETUP FUNCTION BUILDING (SETUP BOSSBAR)
bossbar add building {"text":"BUILDING","color":"white","bold":true}
bossbar set minecraft:building players @a
bossbar set minecraft:building color green
bossbar set minecraft:building style progress
bossbar set minecraft:building max 100


##BUILDING VERSION NUMBER (NUMERO DELLA VERSIONE VISTO IN ALTRO, SOLO NELLE VERSIONI DI SVILUPPO)
bossbar set building name {"text":"JE-26.1.2>26.4.1-7.4.0-Voidblock:7.4.0","color":"white","bold":true}


## PVN WARNING (NON TOCCARE NEL TEST)
execute as @a[scores={PVN_0_mc264=5}] run tellraw @s ["",{"translate":"skyblock_classic_edition.version_update.development_version.warning","color":"red"},{"translate":"skyblock_classic_edition.version_update.development_version.report","underlined":true,"color":"red","click_event":{"action":"open_url","url":"https://github.com/Loweredgames/Voidblock/issues"}},{"text":".\u26a0","color":"red"}]


## PVN TEST WARNING (NON TOCCARE NEL TEST)
execute as @a[scores={PVN_0_mc264=7}] run tellraw @s ["",{"translate":"skyblock_classic_edition.skyblock_test_setup","color":"red"}]


##MAP PROGRESS (I PROGRESSI DELLA MAPPA, E UN NUMERO APROSSIMATO, NON TOCCARE NEL TEST)
bossbar set minecraft:building value 100


##BUILDING VERSION (NON TOCCARE NEL TEST)
bossbar set minecraft:building visible true