.localvar 0 arguments

:[0]
pushi.e 0
pop.v.i self.image_index
pushi.e 0
pop.v.i self.image_speed
pushi.e 1
pop.v.i self.mus_play
pushi.e 0
pop.v.i self.activo
push.s "0"@490
pop.v.s self.numero
push.s "Defecto"@491
pop.v.s self.opcion
pushi.e 0
pop.v.i self.correcto
push.s ""@138
pop.v.s self.num_op
pushi.e 1
pop.v.i self.interactive
push.s ""@138
pop.v.s self.scr
pushi.e 0
pop.v.i self.no_wrong

:[end]