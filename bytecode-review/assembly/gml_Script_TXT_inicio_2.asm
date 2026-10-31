.localvar 0 arguments

:[0]
pushglb.v global.idioma
push.s "ES"@4
cmp.s.v EQ
bf [2]

:[1]
push.s "¡Muchas gracias!, eres tan amable."@73
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "Y dime, ¿de qué te gustaría hablar ahora?"@74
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
push.s "Thank you !, so kind."@75
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "And tell me, what you want to talk now?"@76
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
push.s "Спасибо!, Так добро."@77
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "И скажите мне, что вы хотите сейчас говорить?"@78
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
b [7]

:[6]
push.s "Obrigado!, Tão amável."@79
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "E diga-me, o que você quer falar agora?"@80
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
pop.v.i self.voz
pushi.e 4
pushi.e -1
pushi.e 0
pop.v.i [array]self.sonido
pushi.e 5
pushi.e -1
pushi.e 1
pop.v.i [array]self.sonido
pushi.e 0
pop.v.i self.saltar
pushi.e 1
pop.v.i self.chibi
pushi.e -1
push.v self.linea
conv.v.i
push.v [array]self.sonido
call.i audio_exists(argc=1)
conv.v.b
bf [11]

:[11]
pushi.e 1
pop.v.i self.comenzar
call.i scr_save(argc=0)
popz.v
push.v self.scr
pop.v.v self.AF

:[end]