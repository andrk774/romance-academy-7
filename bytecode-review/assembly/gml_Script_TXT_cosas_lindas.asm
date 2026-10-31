.localvar 0 arguments

:[0]
pushglb.v global.idioma
push.s "ES"@4
cmp.s.v EQ
bf [2]

:[1]
push.s "Me gustan las cosas lindas, como los gatitos y los perritos."@93
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "¿Y a ti?"@94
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
push.s "I like nice things, like kittens and puppies."@95
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "And you?"@96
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
push.s "Я люблю красивые вещи, как котята и щенки."@97
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "А ты?"@98
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
b [7]

:[6]
push.s "Eu gosto de coisas agradáveis, como gatos e cachorros."@99
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "E você?"@100
pushi.e -1
pushi.e 1
pop.v.s [array]self.text

:[7]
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
pushi.e 0
pop.v.i self.voz
pushi.e 1
pop.v.i self.comenzar
call.i scr_save(argc=0)
popz.v
push.v self.scr
pop.v.v self.AF

:[end]