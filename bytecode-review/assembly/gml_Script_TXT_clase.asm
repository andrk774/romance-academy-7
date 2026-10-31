.localvar 0 arguments

:[0]
pushglb.v global.idioma
push.s "ES"@4
cmp.s.v EQ
bf [2]

:[1]
push.s "¡Eso es adorable!"@114
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "Oh, por cierto..."@115
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
push.s "¿Debes ser nuevo en la escuela verdad?"@116
pushi.e -1
pushi.e 2
pop.v.s [array]self.text
push.s "Yo estoy en la clase 3-A, ¿Y tú?"@117
pushi.e -1
pushi.e 3
pop.v.s [array]self.text
b [7]

:[2]
pushglb.v global.idioma
push.s "EN"@8
cmp.s.v EQ
bf [4]

:[3]
push.s "That's adorable!"@118
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "Oh by the way..."@119
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
push.s "You must be new in the truth school?"@120
pushi.e -1
pushi.e 2
pop.v.s [array]self.text
push.s "I'm in Class 3-A, how about you?"@121
pushi.e -1
pushi.e 3
pop.v.s [array]self.text
b [7]

:[4]
pushglb.v global.idioma
push.s "RU"@11
cmp.s.v EQ
bf [6]

:[5]
push.s "Это восхитительно!"@122
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "О, кстати ..."@123
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
push.s "Вы должны быть новыми в школе правда?"@124
pushi.e -1
pushi.e 2
pop.v.s [array]self.text
push.s "Я в классе 3-А, как насчет вас?"@125
pushi.e -1
pushi.e 3
pop.v.s [array]self.text
b [7]

:[6]
push.s "Isso é adorável!"@126
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "Oh, pelo caminho ..."@127
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
push.s "Você deve ser novo na escola a verdade?"@128
pushi.e -1
pushi.e 2
pop.v.s [array]self.text
push.s "Eu sou da classe 3-A, e você?"@129
pushi.e -1
pushi.e 3
pop.v.s [array]self.text

:[7]
pushi.e 3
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