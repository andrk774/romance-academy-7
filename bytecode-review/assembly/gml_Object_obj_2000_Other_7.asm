.localvar 0 arguments

:[0]
pushi.e 2
pop.v.i self.sprite_index
push.v self.alarm_s
pushi.e 1
cmp.i.v EQ
bf [end]

:[1]
pushi.e 150
conv.i.v
pushi.e 0
conv.i.v
call.i alarm_set(argc=2)
popz.v
pushi.e 0
pop.v.i self.alarm_s

:[end]