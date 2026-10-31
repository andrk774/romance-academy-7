.localvar 0 arguments

:[0]
pushi.e 3
conv.i.v
push.v self.depth
pushi.e 1000
sub.i.v
pushi.e 0
conv.i.v
pushi.e 0
conv.i.v
call.i instance_create_depth(argc=4)
pop.v.v self.transicion
pushi.e 1
push.v self.transicion
conv.v.i
pop.v.i [stacktop]self.out

:[end]