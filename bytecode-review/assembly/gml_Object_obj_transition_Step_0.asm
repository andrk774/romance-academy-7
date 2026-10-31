.localvar 0 arguments

:[0]
push.v self.iniciar
pushi.e 1
cmp.i.v EQ
bf [end]

:[1]
push.v self.out
pushi.e 0
cmp.i.v EQ
bf [3]

:[2]
push.v self.image_alpha
push.d 0.01
sub.d.v
pop.v.v self.image_alpha
b [4]

:[3]
push.v self.image_alpha
push.d 0.01
add.d.v
pop.v.v self.image_alpha

:[4]
push.v self.image_alpha
pushi.e 1
cmp.i.v EQ
bf [6]

:[5]
push.v self.out
pushi.e 1
cmp.i.v EQ
b [7]

:[6]
push.e 0

:[7]
bf [end]

:[8]
call.i audio_stop_all(argc=0)
popz.v
call.i room_goto_next(argc=0)
popz.v

:[end]