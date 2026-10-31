.localvar 0 arguments

:[0]
pushi.e 10
dup.i 0
push.i 0
cmp.i.i LTE
bt [2]

:[1]
push.v self.x
pushi.e 5
push.v self.image_xscale
mul.v.i
add.v.v
pop.v.v self.X1
push.v self.x
pushi.e 46
push.v self.image_xscale
mul.v.i
add.v.v
pop.v.v self.X2
push.v self.y
pushi.e 4
push.v self.image_yscale
mul.v.i
add.v.v
pushi.e 3
add.i.v
pop.v.v self.Y1
push.v self.y
pushi.e 16
push.v self.image_yscale
mul.v.i
add.v.v
pushi.e 2
sub.i.v
pop.v.v self.Y2
push.i 1
sub.i.i
dup.i 0
conv.i.b
bt [1]

:[2]
popz.i

:[end]