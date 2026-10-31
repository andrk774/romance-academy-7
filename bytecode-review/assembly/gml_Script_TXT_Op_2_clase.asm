.localvar 0 arguments

:[0]
pushglb.v global.idioma
push.s "ES"@4
cmp.s.v EQ
bf [2]

:[1]
push.s "¡¿En Serio?!, ¡Wow! "@163
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "Estamos en la misma clase."@164
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
push.s "Espero que nos llevemos muy bien!"@165
pushi.e -1
pushi.e 2
pop.v.s [array]self.text
b [7]

:[2]
pushglb.v global.idioma
push.s "EN"@8
cmp.s.v EQ
bf [4]

:[3]
push.s "Seriously wow! "@166
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "We are in the same class."@167
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
push.s "Hope we get along very well!"@168
pushi.e -1
pushi.e 2
pop.v.s [array]self.text
b [7]

:[4]
pushglb.v global.idioma
push.s "RU"@11
cmp.s.v EQ
bf [6]

:[5]
push.s "Действительно? Отлично!"@169
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "Мы в одном классе"@170
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
push.s "Я надеюсь, что мы хорошо проведем время!"@171
pushi.e -1
pushi.e 2
pop.v.s [array]self.text
b [7]

:[6]
push.s "Realmente?!, Uau!"@172
pushi.e -1
pushi.e 0
pop.v.s [array]self.text
push.s "Estamos na mesma classe."@173
pushi.e -1
pushi.e 1
pop.v.s [array]self.text
push.s "Eu espero que tomemos ótimo!"@174
pushi.e -1
pushi.e 2
pop.v.s [array]self.text

:[7]
pushi.e 2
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