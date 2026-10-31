.localvar 0 arguments

:[0]
pushglb.v global.laught
pushi.e 0
cmp.i.v EQ
bf [5]

:[1]
pushi.e 0
pop.v.i self.image_speed
pushi.e 10
pop.v.i self.sprite_index
pushglb.v global.quest
push.s "inicio"@68
cmp.s.v EQ
bf [3]

:[2]
pushi.e 0
pop.v.i self.image_index
b [4]

:[3]
pushi.e 1
pop.v.i self.image_index

:[4]
b [end]

:[5]
pushi.e 11
pop.v.i self.sprite_index
pushi.e 1
pop.v.i self.image_speed

:[end]