.localvar 0 arguments

:[0]
pushglb.v global.idioma
push.s "ES"@4
cmp.s.v EQ
bf [2]

:[1]
push.s "Tranquilo, prueba otra vez."@197
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
b [7]

:[2]
pushglb.v global.idioma
push.s "EN"@8
cmp.s.v EQ
bf [4]

:[3]
push.s "That's okay , try again."@198
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
b [7]

:[4]
pushglb.v global.idioma
push.s "RU"@11
cmp.s.v EQ
bf [6]

:[5]
push.s "Тихий, попробуйте еще раз."@199
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
b [7]

:[6]
push.s "Calma, tente novamente."@200
pushi.e -1
pushi.e 0
pop.v.s [array]self.text

:[7]
pushi.e 0
pop.v.i self.voz
pushi.e 0
pop.v.i self.final
pushglb.v global.idioma
push.s "RU"@11
cmp.s.v EQ
bf [9]

:[8]
pushi.e 7
pop.v.i self.fuente
b [10]

:[9]
pushi.e 6
pop.v.i self.fuente

:[10]
push.d 0.25
pop.v.d self.velocidad
pushi.e 13
pushi.e -1
pushi.e 0
pop.v.i [array]self.sonido
pushi.e 0
pop.v.i self.saltar
pushi.e 1
pop.v.i self.chibi
pushi.e 1
pop.v.i self.comenzar

:[end]