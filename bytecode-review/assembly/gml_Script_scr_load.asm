.localvar 0 arguments

:[0]
push.s "Data.ini"@217
conv.s.v
call.i file_exists(argc=1)
conv.v.b
bf [2]

:[1]
push.s "Data.ini"@217
conv.s.v
call.i ini_open(argc=1)
popz.v
pushi.e 0
conv.i.v
push.s "Combo"@220
conv.s.v
push.s "Data"@221
conv.s.v
call.i ini_read_real(argc=3)
pop.v.v global.combo
pushi.e 0
conv.i.v
push.s "Love_points"@223
conv.s.v
push.s "Data"@221
conv.s.v
call.i ini_read_real(argc=3)
pop.v.v global.love_points
pushi.e 100
conv.i.v
push.s "Health"@224
conv.s.v
push.s "Data"@221
conv.s.v
call.i ini_read_real(argc=3)
pop.v.v global.salud
pushi.e 3
conv.i.v
push.s "Lifes"@226
conv.s.v
push.s "Data"@221
conv.s.v
call.i ini_read_real(argc=3)
pop.v.v global.vidas
pushi.e 0
conv.i.v
push.s "Charisma"@227
conv.s.v
push.s "Data"@221
conv.s.v
call.i ini_read_real(argc=3)
pop.v.v global.carisma
pushi.e 0
conv.i.v
push.s "Damage"@228
conv.s.v
push.s "Data"@221
conv.s.v
call.i ini_read_real(argc=3)
pop.v.v global.damage
pushi.e 0
conv.i.v
push.s "Power_ups"@229
conv.s.v
push.s "Data"@221
conv.s.v
call.i ini_read_real(argc=3)
pop.v.v global.power_ups
pushi.e 1
conv.i.v
push.s "Day"@231
conv.s.v
push.s "Data"@221
conv.s.v
call.i ini_read_real(argc=3)
pop.v.v global.day
pushi.e 7
conv.i.v
push.s "Hour"@233
conv.s.v
push.s "Data"@221
conv.s.v
call.i ini_read_real(argc=3)
pop.v.v global.hour
pushi.e 0
conv.i.v
push.s "Minutes"@235
conv.s.v
push.s "Data"@221
conv.s.v
call.i ini_read_real(argc=3)
pop.v.v global.minutes
push.s "inicio"@68
conv.s.v
push.s "Quest"@236
conv.s.v
push.s "Chaper"@237
conv.s.v
call.i ini_read_string(argc=3)
pop.v.v global.quest
pushi.e 1
conv.i.v
push.s "Chaper"@237
conv.s.v
push.s "Chaper"@237
conv.s.v
call.i ini_read_real(argc=3)
pop.v.v global.chaper
call.i ini_close(argc=0)
popz.v
b [end]

:[2]
push.s "Data.ini"@217
conv.s.v
call.i ini_open(argc=1)
popz.v
pushi.e 0
pop.v.i global.combo
pushi.e 0
pop.v.i global.love_points
pushi.e 100
pop.v.i global.salud
pushi.e 3
pop.v.i global.vidas
pushi.e 0
pop.v.i global.carisma
pushi.e 0
pop.v.i global.damage
pushi.e 0
pop.v.i global.power_ups
pushi.e 1
pop.v.i global.day
pushi.e 7
pop.v.i global.hour
pushi.e 0
pop.v.i global.minutes
push.s "inicio"@68
pop.v.s global.quest
pushi.e 1
pop.v.i global.chaper
call.i ini_close(argc=0)
popz.v
call.i scr_save(argc=0)
popz.v

:[end]