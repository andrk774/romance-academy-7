.localvar 0 arguments

:[0]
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
call.i scr_save(argc=0)
popz.v
call.i audio_stop_all(argc=0)
popz.v
pushi.e 1
conv.i.v
call.i room_goto(argc=1)
popz.v

:[end]