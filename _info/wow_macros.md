## interrupt macro

build info
this is useful for updating wow addon toc when updates are applied

```
/run print((select(4, GetBuildInfo())))
```

# macro for wow forever

## hunter

this is probably the best wingclip macro

```wingclip
#showtooltip Wing Clip
/stopcasting
/cqs
/cast [@mouseover,harm,nodead][harm,nodead] Wing Clip
```

## best Aspect macro single button

```Single button Aspect switcher
#showtooltip
/cast [mod:ctrl] !Aspect of the Cheetah; [mod:shift] !Aspect of the Hawk; !Aspect of the Monkey
```

```Hunter's mark
#showtooltip Hunter's Mark
/cleartarget [dead][help]
/tar [@mouseover,harm,nodead]
/targetenemy [noexists]
/petattack [@mouseover,harm,nodead][harm,nodead]
/cast [@mouseover,harm,nodead][harm,nodead] Hunter's Mark
```

this works because it relies on the fact that wow midnight will target the casters currently casting first
this may not work in pvp since there are many casters...

## mage

```
#showtooltip
/cast [@focus,exists,nodead,harm] [Your Interrupt Spell]
/stopmacro [@focus,exists,nodead,harm]
/focus target
/cleartarget
/targetenemy
/cast [Your Interrupt Spell]
/target focus
/clearfocus
/startattack

Replace [Your Interrupt Spell] with your class interrupt (Kick, Pummel, Spear Hand Strike, Counterspell, etc.)
```

Replace [Your Interrupt Spell] with your class interrupt (Kick, Pummel, Spear Hand Strike, Counterspell, etc.)

##

-- dynamically set SpellQueueWindow

```
/run local _,_,_,lag = GetNetStats() local tol = 100 SetCVar("SpellQueueWindow", lag + tol) print("SpellQueue set to ".. (lag + tol) .." (Ping: ".. lag ..")")


-- this should be latency + 120
/run SetCVar("SpellQueueWindow", 200)

-- set max Zoom, fix mouse in macos, set max distance to render nameplates
/run SetCVar("Sound_NumChannels", 128); SetCVar("cameraDistanceMaxZoomFactor", 2.6); SetCVar("rawMouseEnable", 1); SetCVar("nameplateMaxDistance", 60)

```

## wow retail

### hunter

Prioritize mouse over targets

reference: `https://huntsmanslodge.com/9392/hunter-macros-for-pvp/`

```
-- nearest target
/cleartarget
/targetenemy [noexists][dead]
/cast Concusive Shot

-- trinkets
/use 13 or /use 14

-- Feign Death
#showtooltip Feign Death
/stopcasting
/stopattack
/cast Feign Death

--- Misdirection
#showtooltip Misdirection
/cast [@focus,help,nodead] [@pet,nodead] [] Misdirection

-- Master's Call
#showtooltip Master's Call
/cast [@mouseover,help,nodead] [@player] Master's Call

-- trap launchers, at cursor, alt for alternate trap
#showtooltip
/cast [mod:alt,@cursor] Explosive Trap; [@cursor]Frost Trap

-- Kill Shot
#showtooltip Kill Shot
/cast [@mouseover,harm,nodead] [] Kill Shot

-- healthstone first, or potion if hs is missing
/use Healthstone
/use Runic Healing Potion
# /script UIErrorsFrame:Clear() ? is this useful any more?


-- single macros
/cast [@mouseover,harm,nodead][harm] Silencing Shot
/cast [@mouseover,harm,nodeada][harm] Scatter Shot

-- cast over friendly if mouse over, or self
/cast [@mouseover,help][@player] Intervene
/cast [@mouseover,help][@player] Roar of Sacrifice
/cast [@mouseover,help][@player] Master's Call

/cast [@mouseover,help,nodead] [@player] Word of Glory
/cast [@mouseover,help,nodead] [@player] Flash of Light

-- death grip
#showtooltip
/cast [@mouseover,harm,nodead] [] Death Grip

-- flare
/cast !Flare

-- manual spirit mend in pvp
/cast [@mouseover,help][@player] Spirit Mend
/script UIErrorsFrame:Clear()


-- ks
/cancelaura Deterrence
/cancelaura Hand of Protection
/cast Kill Shot

-- rapid fire
/use 14
/cast Rapid Fire
/cast Call of the Wild
/script UIErrorsFrame:Clear()

-- aspect
/cast [mod:alt] !Aspect of the Wild; Aspect of the Hawk
/cast Aspect of the Fox

-- pet
/petpassive
/petfollow
/cast [mod:alt] Dash
/cast [mod:shift] Dismiss Pet
/script UIErrorsFrame:Clear()

or

-- if pet is not in LoS, hold shift
/cast [mod:alt] Call Pet 2
/cast [@pet,dead][mod:shift] Revive Pet; [nopet] Call Pet 1; Mend Pet

```

### mage

```
#showtooltip Ice Lance
/stopcasting
/cast [@mouseover,harm,nodead][] Ice Lance

#showtooltip Ice Block
/stopcasting
/cast !Ice Block
/cancelaura Ice Block

#showtooltip Counterspell
/stopcasting
/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Counterspell

#showtooltip Ring of Frost
/stopcasting
/cast [@cursor] Ring of Frost

--- spellsteal and team help
#showtooltip
/cast [@mouseover,help,nodead] Remove Curse; [@mouseover,harm,nodead][harm] Spellsteal; Remove Curse

-- poly
#showtooltip Polymorph
/cast [@mouseover,harm,nodead][@focus,harm,nodead][] Polymorph

```
