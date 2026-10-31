.localvar 0 arguments

:[0]
pushglb.v global.idioma
push.s "ES"@4
cmp.s.v EQ
bf [2]

:[1]
push.s "Oh, ya veo..."@142
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "Hmmm... Entonces..."@143
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
push.s "¡Ya se! ¡Vamos a preguntar!"@144
pushi.e -1
pushi.e 2
pop.v.s [array]self.text
push.s "Tengo tiempo libre de todas formas."@145
pushi.e -1
pushi.e 3
pop.v.s [array]self.text
push.s "¿Que dices?"@146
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
push.s "Oh now I see..."@147
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "Hmmm ... Then ..."@148
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
push.s "I know! Let's ask!"@149
pushi.e -1
pushi.e 2
pop.v.s [array]self.text
push.s "I have free time anyway."@150
pushi.e -1
pushi.e 3
pop.v.s [array]self.text
push.s "How about?"@151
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
push.s "О, я вижу ..."@152
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "Хм ... Тогда ..."@153
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
push.s "Я знаю! Давайте спросим!"@154
pushi.e -1
pushi.e 2
pop.v.s [array]self.text
push.s "У меня есть свободное время, так или иначе."@155
pushi.e -1
pushi.e 3
pop.v.s [array]self.text
push.s "Что ты думаешь?"@156
pushi.e -1
pushi.e 4
pop.v.s [array]self.text
b [7]

:[6]
push.s "Oh, eu vejo ..."@157
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "Hmmm ... Então ..."@158
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
push.s "Eu sei! Vamos perguntar!"@159
pushi.e -1
pushi.e 2
pop.v.s [array]self.text
push.s "Eu tenho tempo livre de qualquer maneira."@160
pushi.e -1
pushi.e 3
pop.v.s [array]self.text
push.s "o que você acha"@161
pushi.e -1
pushi.e 4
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