.localvar 0 arguments

:[0]
push.v self.movement
push.d 0.25
sub.d.v
pop.v.v self.movement
push.v self.movement
pushi.e 138
cmp.i.v GTE
bf [end]

:[1]
pushi.e 0
pop.v.i self.movement

:[end]