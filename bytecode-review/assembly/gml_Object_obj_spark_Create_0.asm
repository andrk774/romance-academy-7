.localvar 0 arguments

:[0]
pushi.e 7
conv.i.v
pushi.e 0
conv.i.v
call.i irandom_range(argc=2)
pop.v.v self.image_index
pushi.e 4
conv.i.v
pushi.e 1
conv.i.v
call.i irandom_range(argc=2)
pop.v.v self.image_xscale
pushi.e 950
conv.i.v
pushi.e 25
conv.i.v
call.i irandom_range(argc=2)
pop.v.v self.x
pushi.e 580
conv.i.v
pushi.e 400
conv.i.v
call.i irandom_range(argc=2)
pushi.e 200
conv.i.v
pushi.e 20
conv.i.v
call.i irandom_range(argc=2)
call.i choose(argc=2)
pop.v.v self.y
push.v self.image_xscale
pop.v.v self.image_yscale
pushi.e 1
pop.v.i self.alpha

:[end]