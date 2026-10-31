.localvar 0 arguments

:[0]
push.v self.sprite_index
pushi.e 5
cmp.i.v EQ
bf [end]

:[1]
call.i audio_stop_all(argc=0)
popz.v
call.i room_goto_next(argc=0)
popz.v

:[end]