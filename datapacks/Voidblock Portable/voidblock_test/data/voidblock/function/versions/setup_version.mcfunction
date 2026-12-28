#Copyright (C) Loweredgames (Lorenzo Giannini)
#Contacted:<https://github.com/Loweredgames>
#This Source Code Form is subject to the terms of the License.
#NOT OFFICIAL MINECRAFT PRODUCT. NOT APPROVED BY OR ASSOCIATED WITH MOJANG STUDIO.
#READING THE COPYRIGHT (C): <https://www.minecraft.net/en-us/terms>


##Voidblock PID INSTALL (AGGIORNARE SE IL PID NEL NUOVO NUMERO)
execute as @a[scores={Voidblock_install=1..}] run scoreboard players set @a PID_1_mctest -10000
execute as @a[scores={Voidblock_multiplayer_join=2}] run scoreboard players set @a PID_1_mctest 24000


##VERSION CHANGELOG FUNCTION (LASCIARE SEMPRE COSI)
function voidblock:versions/changelog/building


##VERSION PVN FUNCTION (LASCIARE SEMPRE COSI)
function voidblock:versions/version_pvn
function voidblock:versions/pvn_remove


##FUNCTION Setup PID VERSIONS FUNCTION (AGGIUNGERE QUI TUTTE LE FUNZIONI SE SERVONO CON ALLA FINE LA VERSIONE SPECIFICA SENZA IL PUNTO COME: 121, 1212 ecc...)
function voidblock:versions/pid_setup
function voidblock:versions/update_pid
function voidblock:versions/subpid/update_subpid
function voidblock:versions/pid_remove
function voidblock:versions/pid_old


##SETUP WALL TEXTS SIGN VERSIONS
function voidblock:structures_test/wall_texts_sign


##SCOREBOARD PID VERSIONS RESET LOOP (AGGIUNGERE IL LOOP)
execute as @a[scores={PID_1_mctest=2000000..}] run scoreboard players set @a PID_1_mctest 10000
execute as @a[scores={PID_0_mc261=2000000..}] run scoreboard players set @a PID_0_mc261 10000
execute as @a[scores={PID_0_mc262=2000000..}] run scoreboard players set @a PID_0_mc262 10000
execute as @a[scores={PID_0_mc263=2000000..}] run scoreboard players set @a PID_0_mc263 10000
execute as @a[scores={PID_0_mc264=2000000..}] run scoreboard players set @a PID_0_mc264 10000


##Voidblock PID VERSION WARNING (CAMBIARE SOLO SE NON CI SONO CONVERSIONI, DISABILITARE LA SECONDA RIGA SE C'E IL PID)
#execute as @a[scores={PID_1_mctest=30}] run tellraw @s {"translate":"skyblock_classic_edition.versions_id.warning_update.on","italic":true,"color":"#d5d5d5"}
execute as @a[scores={PID_1_mctest=30}] run tellraw @s {"translate":"skyblock_classic_edition.versions_id.warning_update.off","italic":true,"color":"#d5d5d5"}


##Voidblock LTS WARNING (SOLO QUANDO LTS STA PER FINIRE, TEMPO PER AVVISARE I GIOCATORI CHE LA VERSIONE STA DIVENTANDO OBSOLETA, ATTIVARE QUANDO C'E LA PENULTIMA VERSIONE LTS. DISABILITARE QUANDO SI ATTIVA LA VERSIONE OBSOLETA SOTTO.)
#execute as @a[scores={Voidblock_id=2000..}] run scoreboard objectives add PID_lts_warning dummy
scoreboard players add @a PID_lts_warning 1
execute as @a[scores={PID_lts_warning=15}] run tellraw @a [{"translate":"skyblock_classic_edition.setup_version.lts_warning","bold":true,"color":"red"},{"text":" "},{"text":"??? ","bold":true,"color":"red"},{"translate":"skyblock_classic_edition.setup_version.lts_warning.month","bold":true,"color":"red"}]
execute as @a[scores={PID_lts_warning=900000..}] run scoreboard objectives remove PID_lts_warning


##Voidblock PID WARNING (SOLO VERSIONI NON PIU SUPPORTATE, ATTIVARE QUANDO LA VERSIONE NON E PIU SUPPORTATA)
#execute as @a[scores={Voidblock_id=2000..}] run scoreboard objectives add PID_warning dummy
scoreboard players add @a PID_warning 1
execute as @a[scores={PID_warning=5}] run tellraw @a ["",{"translate":"skyblock_classic_edition.setup_version.warning","bold":true,"color":"red"},{"translate":"skyblock_classic_edition.setup_version.warning.download","bold":true,"italic":true,"underlined":true,"color":"red","click_event":{"action":"open_url","url":"https://github.com/Loweredgames/Voidblock/releases/"}}]
execute as @a[scores={PID_warning=900000..}] run scoreboard objectives remove PID_warning