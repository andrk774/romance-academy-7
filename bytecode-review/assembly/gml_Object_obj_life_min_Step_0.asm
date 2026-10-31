.localvar 0 arguments

:[0]
push.v self.al
pushi.e 1
cmp.i.v EQ
bf [2]

:[1]
push.v self.image_alpha
push.d 0.05
sub.d.v
pop.v.v self.image_alpha

:[2]
push.v self.image_alpha
pushi.e 0
cmp.i.v LTE
bf [end]

:[3]
call.i instance_destroy(argc=0)
popz.v

:[end]