.localvar 0 arguments

:[0]
pushglb.v global.idioma
push.s "ES"@4
cmp.s.v EQ
bf [2]

:[1]
push.s "Ja Ja."@5
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "Eres divertido."@7
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
b [7]

:[2]
pushglb.v global.idioma
push.s "EN"@8
cmp.s.v EQ
bf [4]

:[3]
push.s "Haha."@9
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "You are so funny."@10
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
b [7]

:[4]
pushglb.v global.idioma
push.s "RU"@11
cmp.s.v EQ
bf [6]

:[5]
push.s "Ja Ja."@5
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "Ты такой смешной."@12
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
b [7]

:[6]
push.s "Ja Ja."@5
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "Você é muito divertido."@13
pushi.e -1
pushi.e 1
pop.v.s [array]self.text

:[7]
pushi.e 0
pop.v.i self.voz
pushi.e 1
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
pushi.e 0
pop.v.i self.saltar
pushi.e 1
pop.v.i self.chibi
pushi.e 1
pop.v.i self.comenzar
pushi.e 3
pop.v.i 23.image_index

:[end]