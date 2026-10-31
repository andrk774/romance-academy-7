.localvar 0 arguments

:[0]
pushi.e 0
pop.v.i self.image_index
push.v self.image_xscale
push.d 0.1
sub.d.v
pop.v.v self.image_xscale
push.v self.image_yscale
push.d 0.1
sub.d.v
pop.v.v self.image_yscale

:[end]