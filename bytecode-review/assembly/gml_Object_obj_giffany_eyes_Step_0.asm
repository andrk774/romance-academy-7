.localvar 0 arguments

:[0]
push.v self.anim
pushi.e 1
cmp.i.v EQ
bf [end]

:[1]
push.v self.close
pushi.e 1
cmp.i.v EQ
bf [4]

:[2]
pushi.e 1
pop.v.i self.image_speed
push.v self.image_index
pushi.e 3
cmp.i.v EQ
bf [4]

:[3]
pushi.e 0
pop.v.i self.close

:[4]
push.v self.close
pushi.e 0
cmp.i.v EQ
bf [end]

:[5]
pushi.e -1
pop.v.i self.image_speed
push.v self.image_index
pushi.e 0
cmp.i.v EQ
bf [end]

:[6]
pushi.e 330
conv.i.v
pushi.e 240
conv.i.v
call.i random_range(argc=2)
pushi.e 0
conv.i.v
call.i alarm_set(argc=2)
popz.v
pushi.e 0
pop.v.i self.anim
pushi.e 0
pop.v.i self.image_speed

:[end]