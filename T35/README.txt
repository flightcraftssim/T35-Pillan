ENAER T-35C PILLAN (E.26 TAMIZ) FOR DCS WORLD  -  v1.9.10, flyable

INSTALL
1. Close DCS.
2. Open C:\Users\<you>\Saved Games. The folder of DCS there is called "DCS" or "DCS.openbeta". If you have both, the right one
   is the one whose Logs\dcs.log is from your last flight.
   In its Mods\aircraft folder, delete every older copy of the Pillan, also renamed ones. Look in Mods\aircraft of the folder
   where DCS itself is installed too. Then copy the whole "T35" folder to Mods\aircraft in Saved Games.
   The file ...\Mods\aircraft\T35\entry.lua must exist afterwards.
3. Start DCS. In the Mission Editor add an airplane group and choose "T-35 Pillán".
   To park one as scenery, use a static object, category Planes.

Version 1.3 was flown in DCS. The brighter lights and the new engine sound of 1.3.1 and the new textures of 1.4 and 1.5 have not been checked there yet,
and nothing of 1.6 to 1.9.8 has. 1.9.9 was flown.

NEW IN 1.9.10
- The figures of the COMM radio stand still. DCS moves a value of the cockpit on in the direction of its last change until the mod sets it
  again, and the COMM radio set its figures only when they changed. So one click could run through several numbers, even past 136, and
  after switching on the window counted down to 000.00. The frequency inside the radio was right all the time.
- ILS: high above the glide path the two yellow pointers of the HSI stay at the bottom, and far below it at the top. Before, they went
  away above 5.25 and below 1.35 degrees, just when you need them. They show within 15 NM and 10 degrees of the runway line.
- ILS without a glide slope: on some runways the yellow bar moved to the wrong side.
- DME: the speed is worked out over a whole second and with the clock of DCS. In one picture from a flight it stood at 0 KT; the cause of
  that is not known for certain.
- The frequency knobs of COMM, NAV and ADF turn when you click or use the wheel, one notch of 20 degrees for each step. They have ribs and
  white marks, so that you see it.
None of this has been checked in DCS yet.

NEW IN 1.9.9
- The outside air thermometer below the mirror has a face, a needle that shows the temperature, and a seal where it goes through the
  windshield. Before it was a blank grey disc on a rod.
- The frequency knobs of COMM, NAV (the large one) and ADF and the four code knobs of the transponder go one step for each click of the
  mouse (left button back, right button on) or of the wheel, as in the community A-4E-C. Before, a small movement of the mouse with the
  button down sent many steps, and the figures ran away. The small NAV knob still turns with the wheel, because a click pulls it.
- The ADF starts on the nearest beacon in range instead of 300 kHz.
- COMM RADIO, below: what to do when the menu of a tower is empty after landing.
None of this has been checked in DCS yet.

NEW IN 1.9.8
- The keys and axes of the Pillan are back in Control Options. From 1.9.4 to 1.9.7 the page was almost empty, because DCS could not load
  the list of commands. Not checked in DCS yet.

NEW IN 1.9.7
- New pictures for the loading screen and the briefing window, taken from film of this mod in DCS. They replace a photo of the real
  79-53. Nothing else has changed.

NEW IN 1.9.6
- The landing light is dimmer: brightness 2.0 instead of 9.2 and reach 315 m instead of 400 m, the values of the taxi light of the
  community A-4E-C (its public model of 2020). The width of the beam is as before, because the Pillan has this one lamp for landing and taxi. Not checked in DCS yet.

NEW IN 1.9.5
- The engine sounds are made from recordings of real engines instead of being computed: idle to full power, propeller, the moment it
  catches, and stopping, in the cockpit and outside. Not checked in DCS yet. The starter and the coughs before it catches are the old ones.
  Outside: a Robinson R44, whose Lycoming O-540 is of the same family as the Pillan's IO-540-K1K5. In the cockpit at high rpm: the cabin
  of a Cessna 414, with six-cylinder engines too. Idle, catch and stopping: a four-cylinder Cessna, which beats at idle like a six.
- Volume as before: "gain" in the files of Sounds\sdef\T35.
Recordings, from freesound.org, changed for this mod (cut, change of speed and tone, less noise):
  "Plane Cessna start stop.wav" by Cheeseheadburger, https://freesound.org/people/Cheeseheadburger/sounds/141519/
     licence Creative Commons Attribution 4.0, https://creativecommons.org/licenses/by/4.0/  Keep this credit when you share the mod.
  Public domain (CC0): 491122 by clivew, 325844 by Daveshu88, 63260 by Heigh-hoo.

NEW IN 1.9.4
The mod now follows ENAER's flight manual of the T-35B (O.T. 1T-35B-1) in the cockpit, the systems, the performance and the procedures.
What you notice first:
- Steering on the ground is with the brakes, as in the real one. Hold W and press a pedal: Z or X. The nose wheel only follows.
- The engine start has the order of the manual: prime with the mixture, pump off, starter, and mixture forward when it fires.
  Right Shift + Home still does all of it. Not more than 10 seconds of starter, then 60 seconds of rest; after three tries 15 minutes.
- The alternator has its own switch, beside the master (Right Ctrl + A).
- New front panel after figure 1-3 of the manual, with King radios: the knobs turn the frequency in the right window (standby), and the
  button with the two arrows puts it into use. Right Ctrl + N does that for the NAV radio.
Also new:
- Circuit breakers: 36 in front on the right wall, 7 in the rear, with their real names and ratings. Click one: out, in. Each cuts what it
  feeds. They do not pop by themselves, a mission can make them pop. See CIRCUIT BREAKERS.
- Emergency handle of the landing gear on the right wall (hold Right Alt + G for 7 seconds). With the master switch off the gear now stays up.
- Horns for the stall and the landing gear, tones of the marker beacons. Left Alt + H silences the gear horn.
- RMI with two needles, HSI with a slave meter, marker lights, DME with a switch, ammeter, EGT with a red hand you can set.
- Canopy seal (Right Shift + C, Right Alt + C): on after 1,000 ft, DUMP before you open the canopy.
- Left Alt + L switches the strobes alone, for the night and for cloud.
- Flight model: spins that go on as long as you hold them and stop in up to one and a half turns, stall horn 5 to 8 kt before the stall,
  power at height, stall upside down at 90 kt, propeller and mixture checks before take-off, fuel and oil pressures of the manual.
- Rear cockpit: its own panel. Master, alternator, starter, pitot heat, parking brake,
  outside lights, canopy seal, ADF, transponder and the emergency gear handle are only in front. The rear fuel pump switch has
  ON, OFF and SOLO FLIGHT.
- Kneeboard: 19 pages from the manual. The training missions use the new procedures.

NEW IN 1.9.3
- The left knob of the audio panel works, with the mouse or with Right Ctrl + \ (the key of the radio menu). It says who hears you:
  COM1   the COMM radio, for ATC. This is the position at the start of a mission.
  INT    the ground crew, over the intercom. The COMM radio is then off your headset, so ATC does not hear you and you do not hear ATC.
- With the knob on COM1 and the canopy closed, the ground crew does not hear what you choose in the radio menu, and the screen says so.
  With the canopy open they always hear you. Right Alt + W for the chocks works in any position.
- New icons, a new picture in the Mission Editor and a background for the main menu. To see the background, choose the theme "T-35 Pillan"
  in the options of DCS.

NEW IN 1.9.2
- The rear seat can be used. Press 2 to sit in the rear, 1 to go back to the front (Controls, category "Seat"). This is for one player:
  two players in one Pillan does not work yet.
- The rear cockpit is a copy of the front one. Its instruments show the same, and its stick, pedals, levers and switches move together with
  those in front. The mouse works there too.
- Only in front, as ENAER's specification says: switches of the fuel pump and of the landing, navigation and strobe lights. The rear panel
  has blank plates in their places. The keys for them work from both seats. The mirror is also in front only.
- ENAER's documents do not say where the starter, the magnetos and the master switch are, so the rear has them too.
- The rear seat is 220 mm higher, so you look over the head of the student. The figure in your own seat is hidden, the other one is there.
- From outside: the instructor and the cover of the rear panel sit higher, after the photos in ENAER's brochure.
- The real aircraft may only be flown alone from the front seat.
- Sounds from outside should be weaker with the canopy closed, in both seats.

NEW IN 1.9.1
- Wheel chocks at the nose wheel too, as in a photo of 79-56. Between them the pedals do not turn it.

NEW IN 1.9
- Wheel chocks: yellow rubber blocks before and behind both main wheels. While they are there the aircraft does not move, not even
  with full throttle. After a cold start they are in place; with the engine running or in the air they are not.
  Radio menu: Ground Crew, Wheel chocks, Place or Remove. Or Right Alt + W. The crew needs about 4 seconds, and the aircraft has to
  stand still on the ground when they put them there.
- The start lesson and the kneeboard have the chocks too.
- New wheels: tyres with five grooves and lettering, white dished rims with bolts, axle nut and valve.

NEW IN 1.8
- The picture of the Pillan is also there for the loading screen (Theme\ME\loading-window.png). If DCS shows another picture there,
  choose the theme "T-35 Pillan" in the options of DCS.
- Inside of the canopy and windscreen frames: new shape, screwed strips that hold the glass, rubber seals, worn paint.
- Rudder pedals: cast aluminium with ribs, a rim and the engraved name ENAER.
- Floor: ribbed heel plates in front of the pedals, stiffening beads, rivets, paint worn by boots.

NEW IN 1.7.3
- Picture of the Pillan in the briefing window (Theme\ME\briefing-map-T35.png). DCS shows it when a mission has no picture of its own.

NEW IN 1.7.2
- The click sounds of 1.7 and 1.7.1 are gone.

NEW IN 1.7
- The starter has a red cover on a hinge. Click it open (or Right Alt + Home), hold the switch with the mouse (or Right Ctrl + Home)
  until the engine runs, let go and it springs back, then click the open cover to close it. Under the closed cover the starter does
  not work. The start key, Right Shift + Home, does all of it.
- The transponder (IFF panel) works: a code of four figures from 0 to 7, the switch OFF, SBY, ON, ALT, TST, the IDENT button and the
  reply light. See TRANSPONDER.
- The start lesson and the kneeboard have the cover too.
- Left Ctrl + T sets the trim for take-off: 19% nose up, 10% right rudder. Before, it set all trims to zero.

NEW IN 1.6
- Five practice missions with an instructor who speaks, in English and in Spanish: engine failure, engine fire, night circuit,
  ILS approach in cloud, stall and spin. See TRAINING MISSIONS.
- An engine fire can be seen: flames from the gaps of the cowling, also from the cockpit, and black smoke along both sides. They
  grow with the fire and go out with it.
- Too many g do damage. Beyond +6 or -3 g the wings bend for good: less lift, one side heavier, buffet, and in the end the flaps jam.
  At 9 g, or after pulling too hard again and again, a wing breaks off. Not with the option "Immortal". Watch the accelerometer.
- A repair on the ground now also ends the damage of a long fire.

NEW IN 1.5
- New outside textures for all six liveries: more rivets, seams with real relief, sheets of metal that are never quite flat, dirt
  from seams and rivets, oil and exhaust stains, small chips on the leading edges and a worn walkway.

NEW IN 1.4
- New cockpit textures: painted metal with worn edges and dirt in the corners, black crinkle paint on the panels, leather, cloth,
  rubber and brushed metal, all with relief. About twice as sharp near the pilot.
- Domed glass on the instruments, with a little dust at the rim. Clearer figures on the airspeed indicator.
- Seat belts with a buckle, a white pipe and a bundle of cables along the walls as in the photo, rounder canopy frame.

NEW IN 1.3.1
- Brighter cockpit lights. The markings on the panels shine about 20% brighter at full and more in the middle of the knobs.
- The lamps that light up the panel, the consoles and the floor were far too weak for DCS, so nobody could see them. They are much
  stronger now, and there is a soft light for the whole cockpit. The CONSOLE knob dims it.
- Lighter engine sound: a flat six of 300 hp instead of a big fighter engine. Less bass, an even beat, more propeller buzz at high rpm.

NEW IN 1.3
- Cockpit lights for night flying. The three dimmers on the right panel work: PANEL (instruments), RADIO and CONSOLE. L switches
  them on and off together, the mouse wheel turns each one. Figures and warning lights go down with them.
- Map light on the right wall with a red filter that comes off: Right Shift + L, Left Shift + L for the filter.
- The lights need the master switch and power, and get weaker on the battery alone.
- NAV BRIGHT / DIM changes the navigation lights and strobes. Kneeboard page NIGHT FLYING.
- Names on the dimmers and circuit breakers as in the photo of the cockpit.
- Too bright or too dark? In Cockpit\Scripts\mainpanel_init.lua, lines Light_panel, Light_radio, Light_console and Light_map: change the
  last number, { 0, 1 }, to 0.7 for example.
- Inverted flight as in ENAER's brochure: oil and fuel systems work upside down. At 0 g the oil pressure falls after a few seconds.
  The fuel pressure is 18 psi with the engine's pump and 36 with the booster. Upside down the fuel gauges are wrong.

NEW IN 1.2
- The Pillan has its own piston engine sound, in the cockpit and outside. It follows rpm and power, from idle to full power, and
  you hear the propeller swing to a stop after the engine is off. In the cockpit it is much more muffled, the start too.
- The engine sound of DCS is switched off for this. DCS only allows that for a jet, so for DCS the engine is now called one
  (Database\T35.lua, engine, type = "TurboFan"). The flight model for the player is the same. If AI aircraft fly badly or their
  propeller stands still, write "TurboProp" there: then you hear the sound of DCS on top of this one.
- Volume of the running engine: "gain" in Run*.sdef and Propeller.sdef in Sounds\sdef\T35, for In (cockpit) and Out (outside).

NEW IN 1.1
- You hear the start: the starter turns the engine, it coughs, then it catches. Without fuel, spark or with a failed engine it only
  turns over, for as long as you hold the starter. Beside the aircraft you hear it too, without the coughs before the catch.
  To change the volume, change "gain" in the files of Sounds\sdef\T35 (In: cockpit, Out: outside) and start DCS again.

NEW IN 1.0
- The COMM radio works with the radio menu of DCS, to talk to the tower (ATC). See COMM RADIO.
- Right Shift + N lists the nearest towers with their frequencies.
- Kneeboard page RADIO AND ATC. One more failure: COMM radio.

NEW IN 0.10.1
- M switches the mirror on and off. If the glass is black, first look at the option "Mirrors" of DCS: Options, Gameplay.
- The second mirror view, which nothing shows, is now switched off. It could get in the way of the real one.
- Propeller rpm is on Right Alt + Page Up / Page Down. DCS uses Right Ctrl + Num+ for something else.

NEW IN 0.10
- HSI in place of the VOR dial, as in the T-35B: compass card that turns by itself, yellow course arrow, TO/FROM triangle,
  glide slope pointers and an orange heading mark. It shows VOR and ILS.
- Full ILS: localizer and glide slope. DME display right of the fuel gauges.
- Kneeboard: how to see if you fly towards a VOR, and a page for the ILS approach.
- Three more failures: glide slope receiver, DME, compass of the HSI.
- The version appears on the screen for ten seconds when the cockpit starts. If you do not see the version of this file, DCS has loaded an old copy.
- Mirror: two views instead of one, because every working mod found with numbered mirror images has at least two. If the glass is
  plain grey, the cockpit livery is not used. If it shows the yellow-green pattern, DCS makes no mirror image. Both help to find the fault.

NEW IN 0.9.3
- Mirror: the cockpit model is now called Cockpit_T35, with its livery in Liveries\Cockpit_T35. DCS did not put the mirror image
  on the glass of 0.9.2.
- The blotches on the canopy and windscreen frames are gone.
- The lettering on the airspeed, manifold pressure, climb, suction and g dials no longer runs into the figures.

NEW IN 0.9.2
- The control stick is the one from version 0.7 again. The stick of 0.9.1 and its commands are gone.

NEW IN 0.9
- The rest of the cockpit follows the brochure photo: side panels, throttle quadrant, fuel selector with its lettering, circuit
  breakers, pedals and the red seat. The paint, leather and fabric have a grain now.
- Navigation lights and strobes share one switch, as in the photo: up both, middle off, down navigation lights only.
  Click its upper half for the strobes and its lower half for the navigation lights.
- The battery and generator switches are gone: the photo has only the master switch, and heat and defrost sliders in their place.

NEW IN 0.8
- New instrument panel, after the cockpit photo in ENAER's brochure.
- VOR, localizer and ADF that receive the beacons of the DCS map. See RADIO NAVIGATION.
- Digital clock with a timer. Button that lights all warning lights as long as you hold it.
- The HSI and the old clock are gone: the aircraft in the brochure has none.
- Two more failures: VOR receiver and ADF receiver.

NEW IN 0.7.8
- 27 failures that a mission can set: engine, fire, fuel, electrical, landing gear, flaps, brakes and instruments. See FAILURES.
- Alternate air knob (Right Alt + A). The battery now runs down when the alternator does not charge it.
- Kneeboard page with the signs of each failure.

NEW IN 0.7.7
- The mouse now works on the switch, lever or knob itself. Before, every click area was 2 m wide and lay over the others.
- Start: the starter turns the engine for some 3 to 5 seconds before it fires, coughs and runs up. Hold the starter until it runs.
- Stop: the propeller winds down for about 4 seconds after the mixture is cut off.
- Fuel selector as on the real placard, clockwise LEFT, RIGHT, OFF. With OFF the engine runs on the fuel in the lines first,
  about half a minute at idle and two seconds at cruise power.
- The trims are about five times slower.
- The landing light throws a beam. DCS only lit the old one for AI aircraft.
- The mirror shows a real image. It needs the option "Mirrors" of DCS (Options, Gameplay).
- Pitot heat switch (Right Alt + H).
- An old wheel load can no longer keep the landing gear down in flight.

NEW IN 0.7.6
- New wheels, legs and doors, made from a photo of 791-08: single-arm legs, light hubs, wide doors over the main wheels.
- The scissor links of the three legs fold when the struts move.
- Two latches on each side of the engine cowling, and the line where its upper half opens. The cowling does not open.

NEW IN 0.7.5
- The wheels now touch the ground. The model had no contact lines for them, so the aircraft sat on its belly and sank at the start.
- The stick is much softer around the middle, and a given stick movement gives about the same g at any speed.
- The trim is set for take-off when you start, and the pull to the left at full power is smaller.
- The weight of the fuel is included from the start.
- The propeller turns in the outside view, and becomes a blurred disc above 500 rpm.
- A dark patch at the front of the fin is gone. It was a mistake in the paint.

NEW IN 0.7.4
- The player now gets the cockpit and the controls. In 0.7.3 and before, the aircraft flew by itself: entry.lua gave DCS the
  wrong name for the owner of the flight model. This is the most likely cause; only a flight in DCS can prove it.
- The side numbers and the last figures on the fin no longer leave holes in the skin.
- The collision lines have a damage record, so the "Corrupt damage model" lines should be gone from dcs.log.
- Only the front seat can be taken by a player. The rear seat was offered but has no view of its own.

NEW IN 0.7.3
- Two training missions for the engine start, in English and in Spanish, with an instructor's voice. See TRAINING MISSIONS.
- The names of gauges and warning lights appear when the mouse pointer is on them.
- The mouse points of throttle, rpm lever and mixture now move with the levers.

NEW IN 0.7.2
- Kneeboard with ten pages: start, taxi, before take-off, take-off and climb, cruise and descent, circuit and landing,
  go-around and shutdown, emergencies (two pages), limits. Steps marked DOC come from the Pillan documents.
- The rpm drops a little on a single magneto, so the engine check before take-off works.

NEW IN 0.7.1
- The take-off run at maximum weight is now about 283 m with the nose raised at 60 kt (ENAER: 287 m). It was too short.
- Less pull from the propeller at low speed, and the losses of its fast blade tips are included.
- Climb, cruise, stall with flaps, fuel flow and idle rpm are closer to the documents.
- The airspeed needle reads a few knots high, as ENAER's own speed limits show for the real aircraft: 109 kt is shown as 118.
  The info bar of DCS may therefore show a lower speed.

TRAINING MISSIONS
In DCS choose Training, then "T-35 Pillán": "engine start (English)" or "arranque (español)".
If they are not in that list, open them with Mission in the main menu, from this folder:
   ...\Mods\aircraft\T35\Missions\EN\Training\
The instructor speaks every step on the radio, the same words are on the screen, and a box marks the switch, lever or gauge.
The lesson goes on when you have done the step; Space goes on without it. The voices are made by a computer.
Boxes only work in single player.
Start-up:  "engine start", the cold start on the ramp of Kutaisi, step by step.
In the air, all at Kutaisi:
  "engine failure"        the engine stops within a minute, each time at another moment; glide in and land
  "engine fire"           put the fire out, then land without the engine
  "night circuit"         one circuit at 23:30 with the cockpit lights and the landing light
  "ILS approach in cloud" from ten miles out down to the runway, cloud base about 800 ft above the ground
  "stall and spin"        from 8,000 ft. After about two turns the spin of this flight model becomes a steep spiral: get out before

FLY IT
In the Mission Editor set Skill to Player. Do this first:
1. Start in the air near an airfield, 2,000 ft and 120 kt. Look around the cockpit, move stick, pedals, throttle and flaps,
   and watch the instruments.
2. Start on the runway and fly one circuit with the numbers below.
3. Try a cold start.
If something fails, send Logs\dcs.log from that folder in Saved Games and say what you saw.

IF DCS CLOSES OR THE COCKPIT IS MISSING
Open entry.lua in Notepad and change COCKPIT = "t35":
   "su25t"  borrows the cockpit of the free Su-25T, which shows whether the problem is in our cockpit
   "none"   makes it AI only again, as in version 0.6

ONE CIRCUIT (1,300 kg, sea level, no wind)
Taxi       hold W and press Z or X to turn; the pedals alone do nothing until about 35 kt
Take-off   flaps 17 (press F once), full throttle, raise the nose slowly at 60 kt, it flies at about 72 kt,
           gear up (G) at 80 kt, flaps up at 90 kt, climb at 100 kt
Downwind   1,000 ft, 110 kt, about one third throttle (15 inHg); fuel pump on, gear down, flaps 17
Base       95 kt
Final      flaps 34, 90 kt, about 18 inHg, 450 ft/min down, 80 kt at the runway
Landing    close the throttle slowly from 30 ft, touchdown at about 66 kt, brakes (W)
Limits     flaps below 118 kt; gear down below 138 kt, up below 118 kt; never above 241 kt; stall 70 kt clean, 62 kt with full flaps
Most of these numbers come from the T-35B flight manual, the 110 and 80 kt and the power settings from flying this flight model.

KEYS (change them under Controls, "T-35 Pillán")
Throttle      Num+ / Num-             Flaps next step 0, 17, 34      F
Landing gear  G                       Wheel brakes                   W (hold)
Parking brake Left Shift + W          Canopy                         Left Ctrl + C
Wheel chocks  Right Alt + W           Steering on the ground         W with Z or X
Start engine  Right Shift + Home      Stop engine                    Right Shift + End
Trim          Right Ctrl + . ; , /    Rudder trim                    Right Ctrl + Z / X
Propeller rpm Right Alt + PgUp / PgDn Mixture                        Right Alt + Num+ / -
Altimeter     Right Shift + = / -     HSI course                     Right Ctrl + = / -
NAV frequency Left Alt + = / - (1 MHz), Right Alt + = / - (0.05 MHz)
Beacons       Right Alt + N (list)    Timer start/stop, to zero      Right Alt + T, Right Shift + T
NAV transfer  Right Ctrl + N          Intercom COLD / HOT            Right Ctrl + \
Landing light Right Alt + L           Outside lights                 Right Ctrl + L
Strobes       Left Alt + L            Alternator                     Right Ctrl + A
Canopy seal   Right Shift + C, Right Alt + C    Gear horn off        Left Alt + H
Emergency gear handle  Right Alt + G (hold)
Cockpit lights L                      Map light, its red filter      Right Shift + L, Left Shift + L
Pitot heat    Right Alt + H           Alternate air                  Right Alt + A
Radio menu    \ , in flight Right Alt + \  (push to talk)
COMM radio    Left Ctrl + = / - (1 MHz), Left Shift + = / - (25 kHz)
Towers        Right Shift + N (list)  Mirror                         M (on/off)
Starter       Right Ctrl + Home (hold) Its cover                      Right Alt + Home
Transponder   Right Ctrl + I, Right Shift + I (switch), Right Alt + I (IDENT)
Fuel selector Right Ctrl + F          (left, right, off: change tank now and then, each feeds the engine alone)
Switches, levers and knobs should also work with the mouse; levers and knobs turn with the wheel, radio knobs also with a click (left back, right on).
The kneeboard has all the procedures.

COMM RADIO
The left half of the KX 165 at the lower left of the panel. Left window: in use. Right window: standby.
1. Master switch on: the windows are lit. A click on its small lower knob switches it off and on. Breakers VHF 1 and AUDIO 1 must be in.
2. Right Shift + N lists the nearest towers with their frequencies. They are also on the F10 map, when you click an airfield.
3. Tune: the large knob MHz, the small one 25 kHz. They turn the standby frequency. Then press the button with the two arrows: standby and
   the frequency in use change places. The window has no room for the last figure, so 122.825 shows as 122.82.
   The radio starts on the frequency of the aircraft in the Mission Editor.
4. Open the radio menu with \ (on many European keyboards the key at the left of Enter or beside it) and choose ATC, then the
   airfield. In flight, with the option Easy Communication off, use push to talk: Right Alt + \. You can put both on the joystick
   under Controls, "T-35 Pillán", Communications.
5. INTERCOM switch, in the middle of the panel: COLD in flight. On HOT the ground crew hears you without opening the canopy.
6. The menu of the tower says "Arrival. Parking" and offers nothing but F11 and F12: that is DCS's own controller after a landing, not
   the radio. According to reports on the DCS forum the menu comes back when you stop the engine and start it again. You can also take off
   without asking.
The radio covers 118.000 to 136.975 MHz. A few airfields use a higher frequency and cannot be called.

RADIO NAVIGATION
Right Alt + N lists the nearest beacons in range with their frequencies. The electric system must be on.
VOR        Right half of the KX 165. Turn the large knob for MHz, the small one for 0.05 MHz: they change the right window. The button with the
           arrows puts it into use. The red NAV flag goes away when a station is received. Turn the CRS knob until the yellow bar is in line
           with the arrow and the white triangle is at the arrow's head. Then turn the aircraft until the arrow points up: now you fly to
           the station.
RMI        Left of the HSI: two needles on a compass card, each with a button for VOR or ADF. The needle points to the station.
Towards?   The distance on the DME falls when you fly towards the station and grows when you fly away. The triangle alone does not
           tell: it knows where you are and the course you set, not where the nose points.
ILS        Tune the ILS frequency and turn the CRS knob to the runway course. The yellow bar is the runway line: bar to the right,
           turn right. The two yellow pointers at the sides are the glide path of 3 degrees: pointers high, you are too low.
           They come into view within 15 NM in front of the runway. The kneeboard has a page for the approach.
DME        Above the horizon: distance in NM, speed towards or away in knots, minutes. Switch on N1. HLD keeps the station you had.
           The maps list no DME for an ILS, so with an ILS it shows the distance to the touchdown point.
ADF        Below the audio panel. It starts on the nearest beacon in range. The knobs turn the standby frequency in the right window, the button FRQ exchanges it. The button ADF in: the
           needle of the RMI points to the beacon. Out: only the antenna, the needle lies to the right.
Markers    Three lights above the airspeed indicator with their tones: O blue, outer; M amber, middle; A white, inner. Only on maps that have such beacons.
Slave      The small meter below the EGT. SLAVE: the magnetic compass keeps the card of the HSI right. FREE: turn it yourself.
How far a beacon reaches is an estimate. VOR needs a free line of sight, so climb if the flag stays.

TRANSPONDER
At the bottom of the main panel. Turn the four knobs with the mouse wheel, one for each figure of the code, 0 to 7. The switch on the left
(Right Ctrl + I, back with Right Shift + I) has OFF, SBY for the ground, ON, ALT for flight and TST, which lights the reply light.
IDENT (Right Alt + I) lights it for 18 seconds. In flight with ON or ALT it flashes every few seconds, as if a radar swept past.
A cold start begins in SBY, all others in ALT, with the code 2000. DCS has no transponder for such a mod: the controllers and other
players do not see the code, and it does not tell friend from foe.

CIRCUIT BREAKERS
Right wall, beside your knee, in the order of the manual. A click pulls one out or pushes it in. Names appear when the mouse is on them.
Pulled out, it cuts what it feeds: the pump, the lights, a radio, the trim motor. ESSENTIAL BUS comes straight from the battery and keeps VHF 1,
AUDIO 1 and the lights of the front instruments alive with the master switch off.
LDG GEAR is there twice: 5 A for the lever, lights and horn, 25 A for the pump.
Push a breaker that has popped in once. If it pops again, leave it out.

FAILURES
Nothing fails by itself. There are two ways to set a failure in the Mission Editor:
1. At a time: select the Pillan, open its list of failures, tick one and enter the time. Leave the probability at 100.
2. When something happens: add a trigger with the action SET FAILURE, for example when you enter a zone or pass a height,
   or from the F10 menu with a radio item that sets a flag. The list shows the failures of the Player aircraft.
A repair on the ground or a new flight clears them. Ctrl + Pause shows the ones that are active.
  ENGINE: stops, no restart                  stops at once and cannot be started again
  ENGINE: runs rough, loses power            loses about half its power and shakes
  ENGINE: fire                               smoke and flames, smoke message, CHT rises; engine lost after about a minute. Goes out with mixture cut-off and fuel selector OFF;
                                           during the start with mixture cut-off while the starter turns
  ENGINE: oil leak                           pressure falls, OIL PR light after 1.5 minutes, engine seizes after about 4
  ENGINE: propeller governor                 rpm runs away; the throttle holds it down
  ENGINE: left magneto                       engine dies with the switch on LEFT
  ENGINE: right magneto                      engine dies with the switch on RIGHT
  ENGINE: ice in the air intake              manifold pressure falls; pull alternate air (Right Alt + A)
  FUEL: engine-driven pump                   engine stops; the electric pump brings it back
  FUEL: electric pump                        no fuel pressure for the start
  FUEL: left tank does not feed              engine stops on this tank; change to the right one
  FUEL: right tank does not feed             engine stops on this tank; change to the left one
  FUEL: leak in the left tank                tank empty after about 6 minutes from three quarters
  FUEL: leak in the right tank               the same on the right
  ELECTRICAL: alternator                     ALT light; the battery lasts 30 to 60 minutes
  ELECTRICAL: everything                     all electric gauges and lights dead, gear and flaps stay where they are; the gear comes down with its emergency handle
  ELECTRICAL: fire in a circuit              smoke, more amperes; seal DUMP, master off, all breakers out, then find the circuit one by one
  ELECTRICAL: alternator trips off, its switch resets it
                                           ALT light, no charge; ALTERNATOR switch off for two seconds, then on again
  ELECTRICAL: elevator trim runs away, nose down
                                           the nose gets heavy; hold the stick, pull breaker STABILIZER TRIM
  GEAR: hydraulic pressure lost, gear drops  the gear falls down and cannot be raised
  GEAR: does not follow the lever            the gear stays as it is; breaker LDG GEAR 25 A out, lever down, emergency handle for 7 seconds
  GEAR: nose leg stuck                       this leg stays where it is
  GEAR: left leg stuck                       this leg stays where it is
  GEAR: right leg stuck                      this leg stays where it is
  FLAPS: motor                               the flaps stay where they are
  BRAKES: left                               no brake on this wheel
  BRAKES: right                              no brake on this wheel
  INSTRUMENTS: ice in the pitot tube         airspeed falls to zero; pitot heat clears it in half a minute to a minute, without heat it comes back
  INSTRUMENTS: static port blocked           altimeter and climb indicator stand still, airspeed wrong
  INSTRUMENTS: ADF receiver                  the needle lies to the right and does not follow the beacon
  INSTRUMENTS: VOR receiver                  red NAV flag, bar in the middle, no ILS and no DME either
  INSTRUMENTS: glide slope receiver          the two pointers go away; the localizer still works
  INSTRUMENTS: DME                           its display goes dark
  INSTRUMENTS: COMM radio                    its window goes dark, the tower does not hear you
  INSTRUMENTS: compass of the HSI            red HDG flag, the card stands still; the other gyro still works
  INSTRUMENTS: vacuum pump                   suction zero, the horizon topples within three minutes
The list also has one line for each of the 43 circuit breakers, by their names on the panel: BREAKER: name, pops once. Four of them can also
pop every time you push them in: ALT, LDG GEAR 25 A, FLAPS, STABILIZER TRIM.
The times are estimates. There are no flames on the outside model.

WHAT WORKS IN THE COCKPIT
Stick, pedals, all levers, trim wheels, all switches of the front panel, all instruments, the radios, transponder, circuit breakers, lights,
horns, canopy seal and the emergency gear handle.
WHAT DOES NOT YET
The buttons of the audio panel except MKR; Morse idents of the beacons; two players in one aircraft; heat, defrost and air nozzles; the
canopy release; the countdown of the ADF timer. DME N2 shows the same station as N1. ALT DIG has nothing to cut.
The Pillan has no airbrakes, so there is no control for them.
Estimated, because the manual gives no number: the amperes of each load, how fast a fire grows, the pitch of the horns, how fast the gyros drift.
This is a T-35C with the cockpit of the T-35B: no photo shows the Spanish panel clearly enough to follow it.

TAIL NUMBER
Three figures. The last two go behind the roundel; the first one is the squadron, 0 for none:
   074 = 79-74     107 = 791-07     208 = 792-08
The serial on the fin follows by itself. In the photos 79-xx is serial xx minus 47 and 791-xx is serial xx, so 074 gives
E26-27 and 107 gives E26-07. Numbers from 000 to 047 and from 089 to 099 match no known aircraft and show the same two
figures on the fin.

SOLO
To fly solo, add
   custom_args = { [472] = 1.0 }
to the description.lua of a livery; it hides the instructor.

LIVERIES (Spanish Air Force)
Each is the paint of one real aircraft. Type its tail number to get that aircraft exactly:
79-74 (E.26-27): 074     79-79 (E.26-32): 079     791-07 (E.26-07): 107
791-08 (E.26-08): 108    79-58 (E.26-11): 058     79-62 (E.26-15): 062

CHECK THE AI AIRCRAFT
Place one with "Takeoff from runway", a waypoint at 3,000 ft / 140 kt
and a landing, in calm wind. Look at it with F2 and check:
- it appears in the list and sits with its three wheels on the ground
- the wheels fold in after take-off: main wheels inwards, nose wheel backwards
- propeller: blades at low rpm, blurred disc at high rpm, turning clockwise seen from behind
- ailerons, elevator, rudder and nose wheel move the right way
- the numbers: 074 must show 79-74 on both sides and E26-27 on the fin, 107 must show 791-07 and E26-07
- all six liveries; 791-08, 79-58 and 79-62 must have grey wings, the others white
- lights at night: red left, green right, white on top of the rudder, flashing wingtips and belly, landing light in the lower intake
If something fails, send the file Logs\dcs.log from the DCS folder in Saved Games.

WHERE THE DATA COMES FROM
- Cockpit, systems, circuit breakers, procedures, limits, performance: ENAER, Manual de Vuelo T-35B, O.T. 1T-35B-1, change 19.
- Shape and markings: measured from the eight photos of the six Spanish aircraft.
- Seat, cockpit, tailplane, travel of flaps, nose wheel and canopy, size, weights, speeds, climb, ceiling, range, load limits:
  ENAER's "Especificaciones Tecnicas T-35 Pillan" (written for the T-35E) and T-35 brochure. Also
  (https://www.enaer.cl/en/t-35-pillan/ and https://en.wikipedia.org/wiki/ENAER_T-35_Pill%C3%A1n).

GUESSED
- The serial of any aircraft other than the six in the photos: worked out from the pattern those six follow.
- Travel of ailerons, elevator, rudder and suspension.
- Nose wheel doors and the leg mechanisms behind the doors.
- Position of the lights; right-hand wing underside and small markings on the right-hand side.
- Spinner bands of 79-79 and 79-62; the motto under the eagle badge is unreadable in the photos and only suggested.
- Paint colours, read from photos in different light. 79-58 looks nearly white in its flying photo and grey on the ground;
  it is painted grey.
- The pilots below the shoulders: suit details, unit badge, name tag, harness and gloves. Helmets, visors, microphone and sitting
  height follow a photo of 79-65 (Wikimedia Commons, "Spanish Air Force CASA T-35C Tamiz (ECH-51) Lofting").
- The parachute packs. The rear panel follows figure 1-5 of the T-35B manual, its raised floor and seat and its high cover follow the brochure.
- The brochure's canopy has a wide black arch in the middle. The photo of 79-65 shows none, so it is left out.
- Flight model: inertia, control forces, behaviour in the stall and spin, propeller and engine details. Speeds, climb, stall
  and take-off were compared with the figures of ENAER.
- All drag and thrust values of the AI. For DCS the engine is a jet with the thrust of the propeller, see NEW IN 1.2.

All animation arguments are listed in ANIMATIONS.md.
