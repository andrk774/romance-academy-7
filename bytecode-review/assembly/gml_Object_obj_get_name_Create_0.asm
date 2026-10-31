.localvar 0 arguments

:[0]
push.s ""@138
pop.v.s global.idioma
pushi.e 3
pop.v.i self.image_xscale
pushi.e 3
pop.v.i self.image_yscale
push.s ""@138
pop.v.s self.Text
push.s "|"@390
pop.v.s self.digit
pushi.e 0
pop.v.i self.confirmado
pushi.e 0
pop.v.i self.save
pushi.e 1
pop.v.i self.set
pushi.e 1
pop.v.i self.active
push.s ""@138
pop.v.s self.draw
pushi.e 30
conv.i.v
pushi.e 0
conv.i.v
call.i alarm_set(argc=2)
popz.v

:[end]