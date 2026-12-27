# T-35 Pillán: animation arguments

For the exterior model of version 0.7 (`T35.edm`). The movements were checked in Blender, not yet inside DCS.
Left and right are as seen by the pilot. Flap, nose wheel and canopy travel are ENAER's figures; the other control travel is estimated.

To try one, open `T35/Shapes/T35.edm` in ModelViewer and move the slider of that argument.

## Landing gear and canopy

| Argument | Part | Range |
|---|---|---|
| 0 | Nose leg, folds backwards, with its doors | 0 up, 1 down |
| 3 | Right main leg, folds inwards | 0 up, 1 down |
| 5 | Left main leg, folds inwards | 0 up, 1 down |
| 1 | Nose suspension | 0 hanging free, 0.5 parked, 1 pushed up; 0.10 m in all |
| 4, 6 | Right and left suspension | 0 hanging free, 0.5 parked, 1 pushed up; 0.12 m in all |
| 2 | Nose wheel steering | -1 right 25°, 0 straight, 1 left 25° |
| 101, 102, 103 | Nose, right and left wheel rolling | 0 to 1 is one turn |
| 23 | Wheel chocks at all three wheels | 0 not drawn, from 0.5 drawn |
| 38 | Canopy, hinged on the right | 0 closed, 1 open 90°; `mechanimations`, `Door0`, 2 s |

## Flight controls

| Argument | Part | -1 | 0 | 1 |
|---|---|---|---|---|
| 9, 10 | Right and left flap | not used | Up | Down 34°; 0.5 is the middle setting, 17° |
| 11, 12 | Right and left aileron | Trailing edge down 15° | Neutral | Up 25° |
| 15, 16 | Right and left elevator | Trailing edge down 20° | Neutral | Up 28° |
| 17 | Rudder | Trailing edge left 27° | Neutral | Right 27° |

## Propeller

| Argument | -1 to 0 | Above 0, up to 1 |
|---|---|---|
| 407 | Separate blades, one turn over the range | Blurred disc, one turn over the range |
| 860 | The same, for the player's aircraft: DCS leaves 407 at 0 there | The same |

## Engine fire

The flight model of the player's aircraft sets these. At 0 nothing is drawn.

| Argument | 0 to 1 |
|---|---|
| 870 | Size of the flames from the cowling |
| 871 | Thickness of the smoke |
| 872 | The smoke moves back by one puff; runs again and again |
| 873 | Six pictures of the flames, one after the other; runs again and again |

## Lights

| Argument | Light |
|---|---|
| 51 | Landing and taxi light in the lower intake; the beam comes from the connector `MAIN_SPOT_PTR` |
| 190 | Left wingtip, red |
| 191 | Right wingtip, green |
| 192 | Top of the rudder, white |
| 200 | White strobes on both wingtips and red beacon under the fuselage, every 1.2 s |

All are off at 0.

## Pilots

| Front | Rear | Movement | -1 | 0 | 1 |
|---|---|---|---|---|---|
| 39 | 337 | Head turns | Left 70° | Ahead | Right 70° |
| 99 | 399 | Head nods | Down 30° | Level | Up 30° |
| 50 | 472 | Pilot | Shown | Shown | Hidden (from 0.95) |

Nothing drives the heads yet.

## View from the cockpit

| Argument | Below 0.5 | From 0.5 |
|---|---|---|
| 114 | Cabin, glass, seats and pilots shown | Hidden. DCS should set it when you sit inside, so that only the detailed cockpit model is seen |

The moving parts of the cockpit model are in `T35-flyable/COCKPIT_ARGUMENTS.md`.

## Tail number

DCS sets these from the tail number in the Mission Editor. 0 to 0.9 is the figure (0.7 = 7), 1 means no figure.

| Argument | Figure | What it changes |
|---|---|---|
| 442 | First | 79, 791, 792 and so on ahead of the roundel; which numbering the serial uses |
| 31 | Second | First figure behind the roundel, serial |
| 32 | Third | Second figure behind the roundel, serial |

## Damage

0 is intact; the part disappears at 0.95 and above. DCS sets these from the `Damage` table.

| Left | Right | Part |
|---|---|---|
| 225 | 215 | Wing with its landing gear leg |
| 226 | 216 | Aileron |
| 236 | 234 | Tailplane |
| 240 | 238 | Elevator |

| Argument | Part |
|---|---|
| 244 | Fin |
| 247 | Rudder |

Sticks, throttles and instruments do not move.
