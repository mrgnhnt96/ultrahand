# Game screen principles

Rules for what a game draws over its world, for its touch controls, and for its menus.
Keys in brackets are in [sources.md](sources.md). Every rule has a **Check** you can run on
a screen. App rules (cards, tab bars, dark mode, reflow) don't carry over: where the two
disagree on a game screen, these win.

Each rule says how strong its evidence is:

| Label | Means |
| --- | --- |
| *Tested* | Measured with players or children. The group is named, because most were adults. |
| *Guideline* | A platform or accessibility guideline. |
| *Makers* | The people who made a game say what they tried and what failed. |
| *Released* | Seen in a released game. It shows the idea works there, not that it's best. |
| *Chosen* | This skill's own judgement, untested. Change it when play-testing says so. |

Sizes are pt on phones (CSS px on the canvas). On an 852 × 393 phone, 60 pt is about 1 cm.

## 1. Where each fact goes

List every fact the player needs, then give each one a place by **when it is read**:

| Read | Place | Examples |
| --- | --- | --- |
| In the middle of a fight, without looking away | **On the character**, what it holds, or right beside it | Dead Space shows health on the suit; Mario Kart 8 Deluxe shows held items in the racer's hands [GD-UI-17] [ITEMBOX] |
| While aiming | **Around the aim point** | Dreadnought's arcs around the reticle [DREADNOUGHT-16] |
| About a thing or place in the world | **In the world**, at that thing | A ring on the ground under a target, a glow on a pickup |
| Between fights | **At the edge** | Lives and player portraits in Super Smash Bros. and Splatoon 3 [SMASH-METER] [SPLATOON3] |
| Only when stopped | **In a menu or on pause** | Settings, the full rules |

- **Fight facts sit at the character.** Detail is only sharp within about 2° of where the
  player looks, which is roughly 74 pt on an 852-wide phone held at 35 cm [TILFORD-16].
  *Tested* (20 adults who play regularly): ammo shown on the weapon wasted 0.68 shots,
  against just over 1 for corner displays [PEACOCKE-18]. *Makers:* Dreadnought moved
  health out of the bottom centre and corners because players missed it [DREADNOUGHT-16].
  **Check:** in the busiest screenshot, every fight fact is within 74 pt of the
  character or the aim point.
- **Know the exception.** *Tested* (24 adults): for health, a number at the top of the
  screen did better than the other displays, though most players preferred a bar [PEACOCKE-18]. If
  a fact is a running total rather than a warning, a large edge display can work. Try both.
- **The edge is for what can wait.** *Chosen.* **Check:** the player can ignore each edge
  item for 5 seconds and lose nothing. If not, it belongs at the character.
- **Repeat a fact only where the eyes or a thumb already are:** beside the hand, on the
  action button, beside the pointer. *Chosen.* **Check:** no fact shows twice at the edge.
- **Leave the world clear.** *Chosen.* **Check:** on a phone, displays and buttons together
  cover at most 15% of the screen, nothing covers a character at the busiest moment, and
  the bottom centre is empty.

## 2. What shows always, and what only on change

| Show | When | Examples |
| --- | --- | --- |
| **Always** | The player acts on it at any moment, or would stop to look for it | Own position, what's in hand, whether the main action is ready |
| **On change, then gone** | It matters for a second or two | Damage taken, a pickup's name, a score |
| **While it's true** | A condition with an end | Low health, a shield, aiming marks while aiming |
| **On demand** | Asked for | Full scores, the controls |

- *Makers:* Dreadnought shows a weapon's name only just after a switch [DREADNOUGHT-16].
  *Guideline:* hide a control whose action isn't available [HIG-GAMECTRL], and show
  information when it's needed [UNITY-26]. **Check:** a calm still frame has no aiming
  marks, key hints or messages in it.
- **Don't strip everything.** *Tested* (adults): taking the display away raised immersion
  only for experts, and weakly [IACOVIDES-15]. New players need the always-on facts.
- **Nothing at the edge moves while calm.** Movement at the edge of vision pulls the eye,
  so spend it on a change that matters [TILFORD-16]. **Check:** watch 5 seconds of calm:
  no edge item animates.

## 3. Making each piece readable

- **Full, empty and unavailable are three different pictures,** not three tints of one
  [XAG-103]. **Check:** tell them apart in grayscale.
- **Let the body show its own state:** a cracked shield, an empty hand [GD-UI-17].
  A status effect shows on the character it affects. *Makers:* limit how many effects can
  stack, so each one reads [BEASTIEBALL-24].
- **Count small numbers as pictures.** Players or lives left are one picture each, crossed
  out or broken when gone. *Released* [SMASH-METER]. Use digits from about 6 up (*Chosen*).
- **Every item has its own silhouette;** colour comes second. *Makers:* Team Fortress 2
  designed its classes to be known by shape first [TF2-07] [VALVE-08]. **Check:** filled
  solid black at play size, each item is still named correctly. For things in the world,
  size, orientation and motion also tell them apart at a glance [WOLFE-04].
- **The player finds their own character first.** Give it a marker at least 3:1 against
  both the lightest and the darkest ground it crosses [XAG-102], and a body that differs
  from its rivals in more than colour. **Check:** in the busiest screenshot, someone new
  points to it within 2 seconds (*Chosen*).
- **Every mark over the world has a light edge and a dark edge,** because the ground behind
  it changes: outlines in Immortals Fenyx Rising and Eagle Island do this [XAG-102]. **Check:** put each mark over the lightest and darkest
  real screenshot; one edge reaches 3:1 on both.
- **Text:** at least 11 pt on a phone [HIG-GAMES], and 18 px at 1080p on a computer, scaled
  with the resolution [XAG-101]. Contrast 4.5:1, or 3:1 for large text and shapes
  [XAG-102], measured against the worst part of the ground behind it. Menu text can grow to
  200% [XAG-101]. Text over the world sits on a plate or has an outline.
- **Never colour, sound or vibration alone** [XAG-103]. **Check:** the match can be played
  in grayscale, and again on mute.

## 4. The display's own look

- **Build it from the game's materials.** Take shapes, edges, colours and lettering from the
  world's art, then pick **one** repeated shape, one tilt and a short colour list. *Makers:*
  Beastieball uses one slanted shape throughout, so a piece is recognised before it's read
  [BEASTIEBALL-24]. **Check:** shown one piece alone beside three other games, a person
  matches it to this one.
- **No app parts over the world.** White cards, pill buttons, drop shadows, app bars, tab
  bars and system-font labels say "app". *Chosen.* **Check:** cover the world: what's left
  couldn't belong to a settings screen.
- **Reading beats decoration.** *Makers:* the director of Super Smash
  Bros. calls Persona 5's interface stylish but cluttered, something to learn first
  [SAKURAI-16]. **Check:** a new player
  finds the key fact within 2 seconds.
- **A menu wears the same look,** with the game's character or place in it, not a
  flat list on a plain page.

## 5. Feedback, refusals and play states in motion

- **The biggest response goes to the player's own success.** *Tested* (3,018 players):
  medium and high amounts of effects beat none and extreme [KAO-20]. *Tested* (1,699
  players): effects tied to success raised motivation, and effects that were only louder
  lowered it [KAO-24]. **Check:** rank the effects by size; the player's own hit is first,
  and nothing routine is above it.
- **Show a refusal where the missing thing is, before and on the press.** Before: the
  empty hand or tank looks empty. On the press: it shakes and sounds. A button that only
  turns grey doesn't say why [XAG-103]. *Released:* Splatoon marks the empty ink tank
  itself [SPLATOON-INK]. **Check:** for each action that can be refused, name the frame
  that says why.
- **Show where danger comes from** around the character, with a matching sound, not in a
  corner [XAG-103].
- **Being hit, hitting, and being out look different** from each other without reading.
- **Flashing:** never more than 3 times a second over about 20% of the screen, and be careful
  with strong red [XAG-118]. Screen shake can be turned off [XAG-117].
- Hit pauses, camera kicks and matched sound come up often in players' own comments on
  games that feel good [LIN-22]. That's opinion, so test it in the game, not on the canvas.

## 6. Touch controls

### Start from a control scheme

| Scheme | Fits | Costs | Seen in |
| --- | --- | --- | --- |
| **Tap for the nearest, drag to aim** (start here) | Action games with a stick and one main action. Aiming can be learned later. | The drag has to be shown once. | Brawl Stars, Wild Rift [SUPERCELL-19] [WILDRIFT-21] |
| **Acts by itself when standing still** | The youngest or newest players; one-thumb games | The player no longer decides when to act. | Archero [ARCHERO-19] |
| **Tap the target** | Slow or large targets, turn-based | The hand covers the world; small moving targets are missed. | Brawl Stars before release [SUPERCELL-19] |
| **Pull back and release** | Careful aim while time is paused or slow | Needs a drag. | Retro Bowl [RETROBOWL] |

*Makers:* Supercell's testers found two thumbs at once too much at first; later, more of
them moved from tapping to the stick than back [SUPERCELL-19]. So offer a simple way in
that the same buttons grow out of.

### Rules

- **The stick appears where the thumb lands** in the lower-left area [HIG-GAMECTRL]
  [WWDC24-10085]. Its base stays put until the thumb lifts. *Makers:* a base that follows
  the thumb frustrated testers [SUPERCELL-19].
- **The chosen target is marked before the action,** with a ring under it, and the path
  while dragging. *Chosen.*
- **A near miss still counts.** The hit area is wider than the figure. *Tested* (adults):
  aim help evens out players of different skill [BATEMAN-11], but helps less in a full game
  than in a test [VICENCIO-14].
- **An aim can be cancelled** by dragging back to the middle: the button turns to a cross
  and the path disappears. *Guideline:* an action can be cancelled before it completes
  [XAG-107].
- **Sizes:** play buttons at least 90 pt, the main action 120 pt (*Chosen*, from the
  children's research in section 8), and nothing pressable below 44 pt [HIG-GAMES]. Leave a dead gap between
  buttons, where a press triggers neither.
- **Places:** play buttons in the lower corners, menus at the top. Nothing at the bottom
  centre, under the camera cutout, on the home bar, or over the character. Corner facts go
  at the top, because thumbs cover the lower corners.
- **A press shows around the thumb,** not under it: a ring or glow wider than the thumb.
- **Settings:** swap sides, move and enlarge the buttons, use a fixed stick, and choose how
  much help to get [XAG-107] [BRAWL-SETTINGS].

## 7. Computer controls, and one game on both

- **Keyboard alone is enough to play:** arrow keys and Space for one main action. Offer
  mouse with WASD. Every key can be remapped [XAG-107].

  | Action | Touch | Keyboard | Mouse and keyboard |
  | --- | --- | --- | --- |
  | Move | Left thumb | Arrows | WASD |
  | Aim | Nearest, or drag | Nearest | Pointer |
  | Act | Tap | Space | Left click |
  | Second action | Second button | C | E or right click |
  | Swap | Swap button | X | Q |

  The letters are a starting point (*Chosen*).
- **Draw the phone and computer displays separately.** A phone shows no key hints; a computer
  shows no touch buttons. What a thumb button said on the phone (what's in hand, whether it's
  ready) moves beside the pointer or the character.
- **Show the prompts for the device in use,** and switch on the last input. Every screen
  works with only a keyboard [XAG-112], only a mouse or only touch, with a clear focus
  mark [WCAG-2.4.7].
- **What stays the same:** the facts, their shapes and colours, and what is on the
  character. What changes: sizes, edge places, and controls.

## 8. Young players

Ask the youngest player's age. It changes controls and menus more than anything else.

*Tested* (30 children per group), how often a gesture worked [YADAV-20]:

| Gesture | Ages 4–6 | Ages 7–8 |
| --- | --- | --- |
| Tap something still | 57% | 83% |
| Tap something moving | 37% | 73% |
| Tap and hold | 20% | 60% |
| Slide | not reported here | 40% |
| Drag and drop | not reported here | 30% |
| Pinch | not reported here | 13% |

- **Under 8, one thumb at a time is enough:** walk, stop, act. No required hold, drag,
  pinch or double tap. Under 5, no two hands or fast reactions [NNG-KIDS-PHYS]. At 8–9,
  drags still missed 8% of large and 21% of small targets [FITTSFARM-19].
- **On a computer, no drag and no small targets under 9** (*Chosen*, from the same tests).
- **Buttons at least 2 cm (120 pt)** for young children [NNG-KIDS-PHYS]. Small corner buttons, such
  as pause, at least 1 cm (60 pt).
- **Every button works without its word.** *Tested:* no child under 7 followed written
  prompts and 34% did at 7–8; pictures worked for 63% at 4–6 and 97% at 7–8 [YADAV-20].
  **Check:** hide all text; each button can still be named.
- **Stray taps happen.** *Tested:* 3.9% of taps at ages 7–10 landed on the previous screen's
  target, against 0.6% for adults [ANTHONY-13]. A new screen ignores presses for its first
  half second (*Chosen*).
- Aim help hasn't been tested on children, and the display tests above were on adults. Say
  so, and suggest watching real children play.

## 9. Menus, pause and the end of a match

- **One press from the title to playing,** with nothing to choose first [GAG-START]. The
  title shows the game's character. It may react to touch [MARIO64], but Play is still the
  largest thing there.
- **One clearly largest button per screen, and at most 3 choices** for young players
  (*Chosen*). Single presses only: no holds, and no sliders, which young children know less
  well [HINIKER-16].
- **Pause is always visible in a top corner,** with Escape on a computer. Keep playing is
  the largest button. Leaving asks once more **in a different place** from the first
  press, with a tick and a cross that differ in shape as well as colour.
- **Music and effects are separate,** each with a picture [XAG-105]. Loudness has a few
  steps; one press changes a step and plays a sample (*Chosen*).
- **The end screen talks about the match, never the player.** *Tested:* praise or blame aimed
  at the child, not the work, made children give up sooner after a setback
  [KAMINS-99]. Winning is more fun to watch than losing, and losing isn't mocked.
  *Released:* losers clap in Super Smash Bros. [SMASH-RESULTS].
- **Play again is the largest button,** one press, same settings.
- **A player who is out has something to do within 2 seconds** (*Chosen*). *Released:* a cart
  that still throws in Super Bomberman R [BOMBERMAN], a ghost that can be revived in Super
  Mario Bros. Wonder [WONDER-23].
- **The first match is the lesson.** One control at a time, learned by using it
  [GAG-TUTORIAL] [FAN-12] [MIYAMOTO-1-1]. Show prompts as a moving picture; sound only adds
  to it. Offer help after 6–8 seconds without a press (*Chosen*), and let it be seen
  again later. *Released:* the game can do the hardest part itself, per player
  [SMARTSTEER]. Tutorials in general have thin evidence: across 45,000 players they kept
  people longer only in the most complex of the games tested [ANDERSEN-12].

## 10. Mistakes to look for

- Health or ammo far from the action: at the bottom centre or in corners [DREADNOUGHT-16].
- Many digits packed together, or detail too small to see at play size.
- A button that only turns grey, with no reason shown.
- One display scaled for both phone and computer.
- A display judged only on an empty level, never on the busiest moment.
- App cards and pills floating over a drawn world.
