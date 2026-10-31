.localvar 0 arguments

:[0]
pushi.e 150
pop.v.i self.x
pushi.e 465
pop.v.i self.y
pushi.e 3
pop.v.i self.image_xscale
pushi.e 3
pop.v.i self.image_yscale
pushi.e 0
pop.v.i self.comenzar
pushi.e 0
pop.v.i self.inicio
push.s ""@138
pop.v.s global.letra
push.s ""@138
pop.v.s self.text_draw
pushi.e 0
pop.v.i self.linea
push.d 0.25
pop.v.d self.velocidad
pushi.e 0
pop.v.i self.caracteres
pushi.e 0
pop.v.i self.saltar
pushi.e 1
conv.i.v
pushi.e 0
conv.i.v
call.i alarm_set(argc=2)
popz.v
pushi.e 1
pop.v.i self.fin_m
pushi.e 0
pop.v.i self.chibi
pushi.e 1
pop.v.i self.voz
pushbltn.v self.undefined
pushi.e -1
pushi.e 0
pop.v.v [array]self.sonido
pushbltn.v self.undefined
pushi.e -1
pushi.e 2
pop.v.v [array]self.sonido
pushbltn.v self.undefined
pushi.e -1
pushi.e 3
pop.v.v [array]self.sonido
pushbltn.v self.undefined
pushi.e -1
pushi.e 4
pop.v.v [array]self.sonido
pushbltn.v self.undefined
pushi.e -1
pushi.e 5
pop.v.v [array]self.sonido

:[end]