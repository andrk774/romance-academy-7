.localvar 0 arguments

:[0]
push.s "Data.ini"@217
conv.s.v
call.i ini_open(argc=1)
popz.v
pushglb.v global.combo
push.s "Combo"@220
conv.s.v
push.s "Data"@221
conv.s.v
call.i ini_write_real(argc=3)
popz.v
pushglb.v global.love_points
push.s "Love_points"@223
conv.s.v
push.s "Data"@221
conv.s.v
call.i ini_write_real(argc=3)
popz.v
pushglb.v global.salud
push.s "Health"@224
conv.s.v
push.s "Data"@221
conv.s.v
call.i ini_write_real(argc=3)
popz.v
pushglb.v global.vidas
push.s "Lifes"@226
conv.s.v
push.s "Data"@221
conv.s.v
call.i ini_write_real(argc=3)
popz.v
pushglb.v global.carisma
push.s "Charisma"@227
conv.s.v
push.s "Data"@221
conv.s.v
call.i ini_write_real(argc=3)
popz.v
pushglb.v global.damage
push.s "Damage"@228
conv.s.v
push.s "Data"@221
conv.s.v
call.i ini_write_real(argc=3)
popz.v
pushglb.v global.power_ups
push.s "Power_ups"@229
conv.s.v
push.s "Data"@221
conv.s.v
call.i ini_write_real(argc=3)
popz.v
pushglb.v global.day
push.s "Day"@231
conv.s.v
push.s "Data"@221
conv.s.v
call.i ini_write_real(argc=3)
popz.v
pushglb.v global.hour
push.s "Hour"@233
conv.s.v
push.s "Data"@221
conv.s.v
call.i ini_write_real(argc=3)
popz.v
pushglb.v global.minutes
push.s "Minutes"@235
conv.s.v
push.s "Data"@221
conv.s.v
call.i ini_write_real(argc=3)
popz.v
pushglb.v global.quest
push.s "Quest"@236
conv.s.v
push.s "Chaper"@237
conv.s.v
call.i ini_write_string(argc=3)
popz.v
pushglb.v global.chaper
push.s "Chaper"@237
conv.s.v
push.s "Chaper"@237
conv.s.v
call.i ini_write_real(argc=3)
popz.v
call.i ini_close(argc=0)
popz.v

:[end]