.localvar 0 arguments

:[0]
pushglb.v global.idioma
push.s "ES"@4
cmp.s.v EQ
bf [2]

:[1]
push.s "Bueno, este es el final de la demo."@246
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "Espero que te haya gustado estar conmigo."@247
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
push.s "Mi creador se esforzó mucho para esto."@248
pushi.e -1
pushi.e 2
pop.v.s [array]self.text
push.s "Así que..."@249
pushi.e -1
pushi.e 3
pop.v.s [array]self.text
push.s "¡Gracias por jugar!"@250
pushi.e -1
pushi.e 4
pop.v.s [array]self.text
b [7]

:[2]
pushglb.v global.idioma
push.s "EN"@8
cmp.s.v EQ
bf [4]

:[3]
push.s "Well, this is the end of the demo."@251
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "I hope you found liked to be with me."@252
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
push.s "My creator worked hard for this."@253
pushi.e -1
pushi.e 2
pop.v.s [array]self.text
push.s "So..."@254
pushi.e -1
pushi.e 3
pop.v.s [array]self.text
push.s "Thanks for playing!"@255
pushi.e -1
pushi.e 4
pop.v.s [array]self.text
b [7]

:[4]
pushglb.v global.idioma
push.s "RU"@11
cmp.s.v EQ
bf [6]

:[5]
push.s "Ну, это конец демки."@256
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "Я надеюсь, что вы нашли нравилось быть со мной."@257
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
push.s "Мой Создатель трудился для этого."@258
pushi.e -1
pushi.e 2
pop.v.s [array]self.text
push.s "Так ..."@259
pushi.e -1
pushi.e 3
pop.v.s [array]self.text
push.s "Спасибо за игру!"@260
pushi.e -1
pushi.e 4
pop.v.s [array]self.text
b [7]

:[6]
push.s "Bem, esse é o fim da demo."@261
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "Eu espero que você encontrou gostava de estar comigo."@262
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
push.s "Meu criador trabalhou duro para isso."@263
pushi.e -1
pushi.e 2
pop.v.s [array]self.text
push.s "Assim que..."@264
pushi.e -1
pushi.e 3
pop.v.s [array]self.text
push.s "Obrigado por jogar!"@265
pushi.e -1
pushi.e 4
pop.v.s [array]self.text

:[7]
pushi.e 0
pop.v.i self.voz
pushi.e 4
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
push.v self.scr
pop.v.v self.AF
pushi.e 1
pop.v.i self.comenzar

:[end]