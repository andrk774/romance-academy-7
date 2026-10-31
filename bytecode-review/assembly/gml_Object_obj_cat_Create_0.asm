.localvar 0 arguments

:[0]
pushi.e -3
conv.i.v
pushi.e 3
conv.i.v
call.i choose(argc=2)
pop.v.v self.image_xscale
pushi.e 3
pop.v.i self.image_yscale
pushi.e 12
conv.i.v
pushi.e 10
conv.i.v
call.i random_range(argc=2)
pop.v.v self.vspeed

:[end]