.localvar 0 arguments

:[0]
push.v self.y
push.v self.Y
cmp.v.v EQ
bf [2]

:[1]
push.v self.path
pushi.e 0
cmp.i.v EQ
b [3]

:[2]
push.e 0

:[3]
bf [end]

:[4]
pushi.e 0
conv.i.v
pushi.e 3
conv.i.v
pushi.e 1
conv.i.v
pushi.e 0
conv.i.v
call.i path_start(argc=4)
popz.v
pushi.e 4
pop.v.i self.path

:[end]