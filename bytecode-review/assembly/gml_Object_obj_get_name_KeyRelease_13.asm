.localvar 0 arguments

:[0]
push.v self.confirmado
pushi.e 1
cmp.i.v EQ
bf [end]

:[1]
pushi.e 1
pop.v.i self.save

:[end]