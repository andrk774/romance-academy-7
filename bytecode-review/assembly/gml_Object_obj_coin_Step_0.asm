.localvar 0 arguments

:[0]
pushi.e -2
conv.i.v
pushi.e 2
conv.i.v
call.i choose(argc=2)
pop.v.v self.image_xscale
pushi.e 2
pop.v.i self.image_yscale
pushi.e 15
conv.i.v
pushi.e 10
conv.i.v
call.i random_range(argc=2)
pop.v.v self.vspeed

:[end]