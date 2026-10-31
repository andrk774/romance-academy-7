.localvar 0 arguments

:[0]
pushi.e 0
conv.i.v
pushi.e 1
conv.i.v
pushi.e 23
conv.i.v
call.i audio_play_sound(argc=3)
popz.v
call.i game_end(argc=0)
popz.v

:[end]