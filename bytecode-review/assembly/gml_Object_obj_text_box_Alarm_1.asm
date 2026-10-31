.localvar 0 arguments

:[0]
pushi.e 17
conv.i.v
call.i instance_activate_object(argc=1)
popz.v
pushi.e 29
conv.i.v
call.i instance_exists(argc=1)
conv.v.b
not.b
bf [2]

:[1]
pushi.e 29
conv.i.v
push.s "Cat"@244
conv.s.v
pushi.e 0
conv.i.v
pushi.e 0
conv.i.v
call.i instance_create_layer(argc=4)
popz.v

:[2]
pushi.e 0
pop.v.i global.laught
pushi.e 15
conv.i.v
call.i audio_resume_sound(argc=1)
popz.v
call.i instance_destroy(argc=0)
popz.v

:[end]