.localvar 0 arguments

:[0]
pushi.e 1
pop.v.i self.image_speed
pushi.e 0
pop.v.i self.image_index
pushbltn.v self.room_width
pushi.e 2
conv.i.d
div.d.v
pop.v.v self.x
pushbltn.v self.room_height
pushi.e 2
conv.i.d
div.d.v
pop.v.v self.y
pushi.e 1
pop.v.i self.alarm_s
pushi.e 0
conv.i.v
pushi.e 10
conv.i.v
pushi.e 20
conv.i.v
call.i audio_play_sound(argc=3)
popz.v

:[end]