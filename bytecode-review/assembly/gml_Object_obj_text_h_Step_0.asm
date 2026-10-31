.localvar 0 arguments
.localvar 1 transition 252

:[0]
push.v self.x
pushi.e 1524
cmp.i.v LT
bf [2]

:[1]
push.v self.x
push.d 1.5
add.d.v
pop.v.v self.x
b [3]

:[2]
pushi.e 3
conv.i.v
push.v self.depth
pushi.e 1
sub.i.v
pushi.e 0
conv.i.v
pushi.e 0
conv.i.v
call.i instance_create_depth(argc=4)
pop.v.v local.transition
pushi.e 1
pushloc.v local.transition
conv.v.i
pop.v.i [stacktop]self.out

:[3]
push.v self.x
pushi.e 1100
cmp.i.v LT
bf [5]

:[4]
pushi.e 0
pop.v.i self.num
b [end]

:[5]
pushi.e 1
pop.v.i self.num

:[end]