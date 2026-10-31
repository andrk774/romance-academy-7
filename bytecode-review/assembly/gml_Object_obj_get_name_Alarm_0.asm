.localvar 0 arguments

:[0]
push.v self.confirmado
pushi.e 0
cmp.i.v EQ
bf [4]

:[1]
push.v self.digit
push.s "|"@390
cmp.s.v EQ
bf [3]

:[2]
push.s "."@397
pop.v.s self.digit
b [4]

:[3]
push.s "|"@390
pop.v.s self.digit

:[4]
pushi.e 30
conv.i.v
pushi.e 0
conv.i.v
call.i alarm_set(argc=2)
popz.v

:[end]