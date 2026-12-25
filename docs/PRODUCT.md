# Product

What the app actually is, in concrete terms. Read
[PHILOSOPHY.md](PHILOSOPHY.md) first — it's the constitution; this is the
statute.

## The model

Three nouns, and the third is only a string.

### Tracker

A thing you track. You create it, you name it, you pick a unit. Examples:
Calories, Protein, Water, Weight, Cat weight, Cigarettes, Pushups.

A tracker is one of three kinds, and this is the only real decision the user
makes:

| Kind | Meaning | Day boundary | Examples |
|---|---|---|---|
| **Daily total** | Entries *add up* over the day | Resets at the day start — midnight unless you move it | Calories, protein, water, cigarettes, pushups |
| **Measurement** | Each entry is a standalone reading | No reset, just points in time | Weight, cat's weight, blood pressure, sleep hours |
| **Last time** | The date *is* the entry. There is no number | No reset; nothing to add up | Tyres, the water filter, the boiler service, the dentist, days since you last smoked |

Everything else follows from this. A daily-total tracker shows "today: 1,340"
and a big + button. A measurement tracker shows "last: 78.4 kg, 2 days ago". A
last-time tracker shows "3 days ago".

**A last-time tracker is logged with one tap and nothing else.** No sheet, no
keypad, no number, no confirmation — the + on its card writes the date and you
are done. It is the fastest interaction in the app and that is the whole reason
the kind exists: writing down that you changed the filter should cost less than
remembering that you did. Everything about the kind follows from having no
number: no unit and no decimal places are offered, there is no graph, and it
does not appear in the Log again sheet, which is a way to save you retyping
numbers you never typed.

Three things about the kind that are easy to get wrong the other way round.
**The reading is the whole card, and the date is not repeated underneath it** —
the reading *is* the date, so a caption would be the same fact twice, "today"
over "Today", on a card cut to one line on purpose. The exact date is one tap
away on the detail screen. **The ladder is days, months and years, never
weeks**: with weeks allowed it reads `last week` at 7 days and `2 weeks ago` at
13, which is vaguer than the day count it replaces. And **the one-tap log has
no undo bar**, exactly like a log through the sheet — undo on home belongs to a
repeat, whose bar says "Logged again" and whose slot the store keeps one of, so
a second meaning in it would need a second wording and a second way for the
repeat's invariants to go wrong. The entry is one tap away on the tracker's own
screen, where a swipe deletes it: the same route every other mistyped log
takes.

**It never reminds you.** No notifications, no intervals, no due dates, no
"overdue", no colour that turns amber at ninety days. "Change the filter every
90 days" is a different app and PHILOSOPHY.md rules out both halves of it:
nothing here notifies, and nothing here decides you are late. The app says how
long it has been; what that means is yours. This is the line between this kind
and a maintenance app, and it is not a feature waiting for a later version.

A tracker has:

- name
- unit (`kcal`, `g`, `kg`, `ml`, `reps`, or blank — not offered for last time)
- kind (daily total | measurement | last time)
- decimal places (0 for calories, 1 for weight — not offered for last time)
- position in the list
- archived flag (hide without deleting the history)

No goal field. See "Decided against" below — the number is the feature.

### Group

Trackers that get logged **at the same time** share a group. `Food` holds
Calories and Protein; `Weight` holds your weight, and later your cat's.

A group is **a string on the tracker, not an entity.** There is nothing to
create, nothing to manage, no empty groups and no orphans — you pick an
existing one or type a new one while editing a tracker. That's deliberate: the
moment groups get their own screen, this app has grown the management UI it
exists to avoid.

It earns its place for one reason. With a dozen trackers, tapping + would open
a dozen-item list to scroll, which breaks rule 7. A group collapses that to
one sheet with a handful of fields — the same "one sheet, both numbers, one
log" requirement below, reached from the other direction.

**A tracker with no group is logged on its own.** Being in no group is not
itself a group: your cigarettes and your pushups share nothing but the absence
of a name, so one sheet holding both would claim they are logged at the same
time, which is the one thing a group means. Tapping + on a loose tracker gives
you one field. Groups are for the trackers that genuinely arrive together, and
most people will have one or two of them and a pile of loose trackers.

**Critically, choosing what to log must not cost a tap.** Tapping + opens the
last-used sheet immediately, keyboard already up — a group's, or a single
tracker's. Switching happens *inside* the sheet, from its title, for the rare
log that isn't the usual one. The list behind that title is the dozen-item list
this design exists to avoid putting *in front* of you; a picker before every log
is precisely the friction this app exists to delete. If groups ever add a step
to the common path, they have failed and should be removed.

Ordering and membership are deliberately separate. Dragging in settings changes
only order; a tracker's group changes only in its editor. Position never implies
membership.

But settings **draws the same shape home does** — headings above runs, bare
rows for loose trackers — because a settings screen showing an order home won't
honour is simply lying. Within a run, dragging reorders that group's members;
a group moves as a unit. The two screens agree by construction, which is the
only way they can be relied on to agree at all.

First launch offers a **Food** group and a **Weight** one, and creates them if
you keep them — see *First launch* below.

### A tracker with no group

Most trackers don't belong with anything. You want to count sneezes per day and
that is the entire requirement — there is nothing to log it alongside.

**So no group is not a state with a name.** Such a tracker is simply a card
with no heading above it, and its + opens a sheet with one field.

There is no *Ungrouped* or *Other* heading, ever. That would be filing
bureaucracy appearing for the person who least asked for it: someone tracking
one number has no organisational problem to solve, and a heading called "Other"
tells them they failed to file something. It also frames the plain case as the
exception, which is backwards — having no group is the normal state, and a
group is what gets earned when two numbers genuinely come from one event.

The home screen therefore needs no special case: it is **one ordered list of
cards**, where a group gets a heading above its trackers and every other
tracker is a bare card where it already sits.

The blocks are the things you log in one go, so what is drawn as one block is
exactly what one + opens. A group's trackers are drawn together even if they
aren't next to each other in the list — a group appearing twice under two
identical headings would be claiming a grouping the sheet then contradicts.
Only a group's stragglers move, up to where that group already is; nothing
is gathered at the bottom.

Arranging that list happens in settings, not here — see *Group* above, which is
also why no drop gesture ever has to mean "remove from group".

Nor does the code: **the log sheet always takes a set of trackers.** A group
is a named set; a lone tracker is a set of one. Same sheet, same one-log-one-
batch, no branching — and + returning to whatever you last logged works the
same either way.

### Entry

A number, a tracker, a timestamp, an optional **name**, and a **batch id**.
No tags, no meal types, no photos.

The name is the point of the whole design: you don't log "protein", you log a
*food*. Naming it is what lets you find it again, and what makes presets fall
out for free — a preset is simply a past entry you liked (see below).

One logged food is two entries — 100 kcal and 10 g protein — so they share a
`batchID`. That's what makes them a single thing to edit or delete later,
rather than two rows that happen to have the same timestamp. The name is
stored on **each** entry in the batch, duplicated on purpose: a Batch entity
to hold one string would add orphan cleanup and a merge case to save twenty
bytes.

**A name is a label, never a key.** Nothing is ever overwritten. Log "chicken
rice" ten times with ten different values and you keep ten entries — that is
what makes the graph true. The only place "the latest one wins" applies is
which values get *prefilled* when you type that name again, and that is a
ranking decision, not a data one: it can become most-frequent, or a short list
of recent variants, at any time, with no migration and nothing stored
differently.

It also means names never cause sync conflicts. Entries are identified by
UUID, so two devices logging "chicken rice" merge as a plain union.

## Vocabulary

The words the app uses in public, and why. Checked against how the category
actually speaks: ~140 App Store descriptions of tracking apps were scanned for
which nouns they use for these concepts.

| concept | word | apps using it |
|---|---|---|
| the thing you track | **tracker** | 12 (top result excluding *habit*, which is domain-specific) |
| trackers logged together | **group** | see below |
| a thing you repeat | **favourite** | 7 (*preset* and *template*: 0) |

**Tracker.** "Metric", "variable", "measure" and "field" appear in **zero**
consumer descriptions — they are engineer words, however natural they feel
while writing the model. "Tracker" is the word people arrive already knowing.
That the app is itself called Boring Tracker is fine: Notes holds notes,
Reminders holds reminders, and an app named for what it holds is ordinary.

Use the word **rarely**. The concrete names carry it — the home screen and the
settings list just say Calories, Protein, Weight. The empty state asks *"What
do you want to track?"* rather than announcing that you have no trackers. That
leaves roughly one button and the App Store description, which is the right
amount of exposure for a word we are not certain about.

**Group.** The old term described a UI accident — a part of a list on one
screen. "Group" describes the intent: these things belong together. It is
also the verb people reach for unprompted ("I want to *group* them as Honda
wheels"). The old term scores zero in consumer descriptions.

The example that settles it: left and right tire pressure, grouped as `Honda
wheels`. That is not a *category* of tracker or merely a part of a list —
it is one event that produces two numbers. Which is what a group means, and why
it earns its place at all: **some measurements only make sense taken together.**
Logging half of a pair is nearly useless, so the app must never make you do it
in two trips.

Like "tracker", the word barely appears: the home screen shows the heading
`Honda wheels`, and the only visible use of the noun is one field label in the
tracker editor.

**Favourite**, if a label is ever needed for the things you log again. It is
the word people already have for it, and it beats "preset", which no consumer
app uses. Still not needed: the sheet those things live on is called **Log
again**, which names the *action* rather than a category of thing, so there is
no noun on screen to get wrong and nothing for the user to curate. It was
called **Repeat** first — also an action, but a concept you have to interpret,
where "Log again" is the app's own verb and says what the tap does.

**Log, and Save.** The button that records something happening says **Log** —
you are not saving a document, and *log* is the verb the whole product already
uses. The entry editor keeps **Save**, because there you genuinely are saving
an edit to something that already exists. Different action, different word.

**Never *recipe*.** Food apps do have this concept — MyFitnessPal keeps Foods,
Meals and Recipes as three separate things to manage — and it is precisely the
bloat this project exists to reject: an ingredient editor, a library, per-
serving maths. Naming an entry and finding it again gets the same benefit with
none of the machinery.

## Adding a group

There is no "create a group" screen, and there never will be. A group comes
into being because a tracker says it belongs to one.

In the tracker editor the group field offers **None**, every group that already
exists, and **New Group…**, which reveals a text field. Picking and typing are
the same field wearing two hats.

They are kept as *distinct choices* rather than one free-text box with
autocomplete for a specific reason: a plain text field lets a mistyped `Foood`
silently fork a group in two, and the two look identical in a list while
behaving nothing alike. Choosing from what exists makes the common path
typo-proof.

## How logging gets fast

This is the whole product, so it deserves the most thought.

Without a food database you type numbers by hand — which is *already* faster
than searching a database, but it isn't fast enough on its own. The speed comes
from the fact that **you eat the same things over and over.**

So, in order of importance:

1. **Naming is saving. Search is how you get it back.** There are no presets to
   create, no star button, no favourites list. You log a food and name it —
   that name makes it findable forever. Type "chicken", see "chicken rice",
   tap it, logged again.

   This is the design that finally answers the preset question, and it answers
   it by **removing a model type** rather than adding one. Nothing to curate,
   nothing to keep in sync with reality, nothing that can rot. Your history is
   the library.

   Two details carry the whole thing:

   - **The list with nothing typed is the feature.** Before any query it
     already shows your most-used foods, ranked. You eat the same five things
     most days, and typing four letters for those would be slower than a
     button — so the common case needs no typing at all, and search is only
     for reaching past it. One screen replaces recents, favourites and search,
     and none of them need to exist as concepts.
   - **Tapping a row logs it immediately**, as a new entry with today's
     timestamp, leaving the original alone. Not a prefilled sheet you then
     confirm — that's three taps to do a one-tap thing. Mistaps become
     possible, which is precisely why undo has to be trivial (see
     PHILOSOPHY.md). A brief undo after logging is the right trade; a
     confirmation on every repeat is not.

   **It is its own presentation, not a field inside the log sheet.** That was
   the original design and it was replaced before it was built: the sheet is
   where you type a number that is *new*, and logging something again is a
   different job that never needs a keypad at all. So it gets a quiet door of
   its own beside home's Log button — see **Log again** under Screens — and the
   log sheet keeps none of it.

   Call these **presets** if they need a name at all, and never *recipes* — see
   *Vocabulary* for why that word is the direction this would drift in.
2. **One food, one sheet, one log.** Calories and protein come from the same
   meal. Typing them in two separate flows is the single most annoying thing
   this app could do — so the sheet takes the whole group at once, plus a
   name, and writes it as one batch.
3. **The keypad is already up.** Tapping + goes straight to a numeric field
   with focus. No intermediate screen, no picker, no "choose a category".
4. **Outside the app entirely.** Home screen widget with your top trackers →
   tap → logged. Lock Screen widget. App Shortcuts / Siri ("log 500
   calories"). Control Center control. The fastest tap is the one that never
   opened the app.

Target: **two taps** to log a preset from the home screen widget. **Three taps
and a number** to log an arbitrary value from a cold launch.

## Screens

Small enough to list completely.

- **Home** — your trackers as cards. Daily-total cards show today's number and
  a + button. Measurement cards show the latest reading and when. Last-time
  cards show how long it has been, where the other two show a number — *today*,
  *yesterday*, *3 days ago*, *2 months ago*, and an em dash until the first one
  is logged. Whole days, cut where the app cuts a day, so something logged late
  last night reads *yesterday* in the morning rather than "12 hours ago". That's
  the whole main screen — arranging the list is a settings job. **Six to ten cards
  fit without scrolling** on a current iPhone, which is the density to hold a
  change to: four trackers must never fill a screen.

  **The primary Log button is in the thumb's arc, and that is measured rather
  than eyeballed.** It was in the navigation bar first, at roughly 63pt from the
  top — the least reachable point on the screen, holding the most frequent
  action in the app, on a screen whose own philosophy already said where a tap
  lands matters as much as how many. It is now a labelled bottom button filling
  the available width, with its vertical centre at **95.28%** of the screen on
  the smallest supported phone (iPhone SE 3rd gen, 635.5 of 667pt), **93.17%**
  on the largest (17 Pro Max, 890.7 of 956) and **95.89%** on iPad Pro 13-inch,
  where it is constrained and centred. All three are inside the bottom third.
  The clearance below it is what a 95% position actually risks and it is fine:
  40pt on 17 Pro Max and 31pt on iPad Pro, both clear of the home indicator's
  swipe region, and the SE's 6pt is the tightest and the safest because it has a
  Home button and no bottom gesture region at all. Settings stays high because
  it is touched weekly; tracker detail's `+` stays in its nav bar because detail
  is an occasional alternate path, not the home → log common path.

  **The card's number is the one thing in this app that animates**, counting up
  to its new value over 0.8s when it changes. It is the single deliberate
  exception to "nothing animates that you have to wait for" (PHILOSOPHY.md),
  and it earns it by delaying nothing: the log sheet still closes in the same
  breath, in the same measured time as a build without any of this, and the
  number is still counting behind it half a second after the sheet has gone. An
  ease, not a spring — a number that bounces is congratulating you. It counts
  rather than swapping because the swap showed you a *different* number and
  left you to work out what had been added. It also counts down to zero when
  you open the app the morning after, which is left alone: the number really
  did change, and the alternative is putting the animation back in the hands of
  everything that writes.
- **Log sheet** — number pad, tracker(s), date/time (defaults to now, tappable
  to change), optional name, Log. One group's trackers, or one loose tracker.
  **Last-time trackers have no field here**, in a group or out of it: there is
  nothing to type, and a row that has to be left empty for the sheet to mean
  what it says is worse than no row. They are grouped everywhere a group is a
  heading — on home, in settings — and simply not somewhere the keypad goes.
  A home screen with nothing but last-time trackers has no bottom bar at all;
  each card's own + is the whole of logging. The sheet's title is how you
  switch between the groups that do take numbers, and the keypad never goes
  down to do it. Backdating is first-class: you *will* forget dinner until
  the next morning. There is no row of recent *values* — people do not log
  the same number twice, they log the same food, which is what the Log again
  sheet is for. There is no *Cancel*: the way out is the swipe every sheet has,
  and the standard drag indicator is what advertises it — one line, and against
  a build without it the only pixels that move are the grabber's own.
- **History** — everything you've logged, newest first, grouped by day, and
  searchable by name through the same matcher the Log again sheet uses. Today
  is simply the top of it. A batch is **one row**: "chicken rice — 100 kcal,
  10 g", deleted or edited once, not once per tracker. Without this screen,
  fixing a mistyped food means visiting each tracker's detail separately and
  deleting a row in each, which is absurd. A batch whose members straddle
  midnight is drawn once, under its newest surviving member — a row is a thing
  you logged, and one thing cannot appear on two days. Every row also has a
  **repeat button**: one tap writes the same values against the same trackers
  with today's timestamp, as a new row, leaving the old one alone. That is
  search-and-repeat's idea arriving through a different door — you don't search
  for a food, you scroll to the last time you ate it — and the undo it needs
  sits in a bar at the bottom of the screen, which also carries the undo for a
  swipe-delete. **The row it writes arrives marked**, washed in the accent, and
  the mark fades out by itself after a couple of seconds: a new row dated now
  lands among rows dated a few minutes ago, and without it you are comparing
  timestamps to find the one your tap made. It fades because a mark that stays
  is a second state to reason about.

  **Undo exists where a single tap writes data without confirmation**, which is
  why logging again offers it and logging through the sheet does not. Tapping a
  row is easy to do by accident; typing a number and pressing Log is not, and a
  mistyped number is already fixable by editing the entry you are looking at.
  Adding undo to a deliberate action buys a control nobody needs and makes the
  one that matters less distinct.

  **The repeat undo expires after ten seconds and the delete undo never does**,
  on both screens, and the asymmetry is deliberate. An offer that stays stops
  meaning *just now*, which is the only thing it was ever saying — but the two
  undos are not the same kind of thing. Undoing a repeat *removes* entries by
  id, so an offer that outlives its write destroys data. Undoing a delete only
  puts records back, and it is the only way back from the app's one destructive
  gesture, since a swipe takes a row with no confirmation and nothing else
  restores it. Expiring it would trade a stale but harmless offer for data gone
  for good eleven seconds after a wrong swipe. The screen answers only *whose*
  write it is; the bar answers *how old*, which is the only way two screens
  showing one bar can be relied on to agree.

  **A row leads with what identifies it** — your name for it, or the tracker or
  group when you typed none — and the numbers follow. Reading order is what
  makes a list scannable, and the numbers are not the part that tells two rows
  apart. An entry with no name disappears under a non-empty query, because this
  searches names and the field says so.

  **Every screen that lists what you logged reads in that order**, History,
  tracker detail and the Log again sheet alike, and they draw one shared row
  (`LogRowLabel`) rather than three of their own. Tracker detail was the
  exception until item 35 — the number on top, the name grey underneath — and
  the argument for that order was a real one worth writing down: on a tracker's
  own screen the tracker is fixed, so the *number* is the thing that tells two
  rows apart, and leading with the name gives the weight to the least
  distinguishing part of the row. It lost to consistency. Two screens one tap
  apart showing the same two facts in opposite orders reads as an app that has
  not decided, and a person moving between them has to re-learn where to look —
  which costs more, on every visit, than the ranking of two lines inside one
  row can win back. **This is settled; an audit that finds the asymmetry again
  is finding a decision, not a bug.**

  **A row with nothing to identify it leads with its number**, and that is the
  old order surviving exactly where it was right. History always has something
  for the first line, because it mixes trackers and a row has to say which one
  it is; a tracker's own screen has said so in the title already, so an unnamed
  entry there would otherwise repeat the title down the whole list. It draws the
  value alone instead — one line, the same size and colour a named row's value
  line has.
- **Log again** — the things you have logged to a daily total, most recently
  logged first, one tap each to log again. (Named or not: a name has decided
  nothing here since item 21, and the order stopped being a frequency count in
  item 29.) Reached by a small disc beside home's
  Log button, deliberately quieter than it: the bottom of home holds the most
  frequent action in the app, and a second equal button there reads as a choice
  to make on arrival, which is a decision in front of logging. What makes it
  quieter is its size and the absence of a word, not its colour — it is the
  same disc, in the same accent, that a History row and a Log again row carry,
  because it is the same action, drawn at 50pt here against their 30 so that it
  agrees with the pill on height and corner (TODO item 33). Searchable by name,
  like History. The whole row is the button — there is nothing else a tap here
  could mean, so the target is the full width rather than a disc on the end of
  it.

  **It comes up over home at half height and leaves as soon as you have
  logged.** It was a pushed screen first, and a pushed screen with a title, a
  list and a search field is what History already is — so it read as a second
  History rather than as a fast way to log. A presentation that stops short of
  the top, with home still visible behind it, is the difference between a thing
  that came up and somewhere you went. The cost is that nothing here can be a
  destination: no editing a row, no deleting one, no second tap. That is the
  point, and History is still there for all of it.

  The undo lives on home, where the sheet leaves you — a bar that appears only
  after a repeat and goes when there is nothing left to take back.

  **The confirmation happens on the screen the sheet uncovers, not on the row
  you tapped.** Home's Log again disc — the control the sheet came *out* of —
  becomes a checkmark for a second, under the thumb that just tapped and with
  nothing in front of it, and it is already a checkmark in the frames where the
  sheet is still sliding away; the undo bar arrives with it, and a `.success`
  haptic distinguishes "written" from the press's "touched". Nothing waits on
  any of it. **If logging ever feels silent again, this is the answer, and the
  three obvious alternatives were each built or costed and each lose.** Marking
  the row inside the sheet cannot work — `dismiss()` freezes a presentation's
  content, so a mark set on the same tap is never drawn until you delay the
  dismissal by 500ms, which is a wait on the most repeated action in the app.
  Keeping the sheet up so you can see the card costs a tap to close it. And
  History needs none of this: the row a repeat writes already arrives marked,
  and the undo bar is a bottom safe-area inset, so it is pinned to the bottom of
  the screen whatever the scroll position — a repeat made with the list four
  months back still says so on screen.

  **A row is what a tap writes, not everything the batch held.** A weigh-in
  breakfast is listed as its calories, and a lunch logged beside a tracker you
  have since archived is listed as the half still live — because a row here is
  an offer to do that again, and an offer showing a number the tap will drop is
  not one. History is the screen that still holds both, and still says so.

  **One row per thing you ate, not per time you ate it.** Rows sharing both a
  name and their values collapse into the newest of them, so forty logs of
  "chicken rice — 620 kcal, 45 g" are one row while the same food at a bigger
  portion stays its own: a bigger portion is a different thing to log again.
  Someone who weighs every meal to the gram repeats no number exactly, so
  nothing collapses for them and they get the plain list back — a known limit,
  and rounding to paper over it would be the app deciding what counts as the
  same meal.

  **Most recently logged first**, and nothing else — a row is dated by the last
  time you logged it, and that is the order. It is what the screen looks like it
  should do, and the point is that you can reason about where a row will be next
  time from what you can see on it.

  It replaced an order that counted: how often in the last 60 days, then how
  often ever, then recency. That order was measured and it worked — the portion
  you usually eat floated to the top — but the counts are invisible, so the list
  moved on a rule the screen never states. Chronological approximates frequency
  for the staples anyway, because something you eat often you also ate recently.
  The counting rule is written up in TODO.md item 29, and it is the first thing
  to try if this ever feels wrong.

  **Nothing ever leaves this list.** A food you gave up months ago sinks to the
  bottom on its date; it does not disappear. Neither does one that can no
  longer be written at all because every tracker it named has been archived —
  it sorts below every row that can, with the whole row greyed and disabled,
  and **the row says why** rather than leaving a grey control to be
  interpreted. A screen that drops food when you archive a tracker is editing
  your history.

  Two honest edges of that promise. A row whose every tracker was *deleted* is
  not here at all — there is nothing left of it to log again, and History is
  where a record with no tracker belongs. And a row can stop being its own row
  by *merging*: since a row is what a tap writes, two rows that write the same
  thing are one, even where the batches behind them differed in a part that is
  not written. Neither is a row going missing; both follow from what this
  screen is for.

  History says the same thing the same way. A row whose repeat disc is off
  carries the reason on its quiet identity line — *Archived*, *Measurement*,
  *Last time*, or the *Deleted tracker* it has always printed — and a row whose
  disc works carries nothing extra.

- **Tracker detail** — the graph on top, that tracker's entries below, grouped
  by day. Swipe to delete, tap to edit. The entries are the row History draws,
  in the same order and the same weights — see the reading-order rule above. A
  last-time tracker has **no graph** and its rows read *Logged* beside the time:
  the date is the record, and the interval between one event and the next is a
  different idea this kind deliberately does not have. Editing one of those
  entries offers *when* and a name, and no value field — there is no number to
  correct, and the day it happened on is the thing worth fixing.
- **Graph** — daily totals as bars, measurements as a line with a moving
  average. Range switch: week / month / year / all. Nothing interactive beyond
  scrubbing for a value.
- **Settings** — the trackers (add/edit/archive/reorder), drawn in the same
  shape as home so the two cannot disagree — a heading above each run of
  trackers sharing a group, bare rows for loose ones, and **membership changed
  only in the tracker editor**, never by where a row sits. Same density too,
  since item 28: a tracker row is 52pt here exactly as it is on home, where it
  used to be 74. Also export, import, **delete all
  data** — one confirmation naming what goes, undone from *Restore Previous
  Data* — appearance, **the hour the day starts at**, about + link to the
  GitHub repo. It is called *Delete
  All Data* and not *Delete Everything* because the tracker editor already has
  a *Delete Everything*, which takes one tracker with its history and genuinely
  cannot be undone. One screen, no subscreens if
  avoidable. **A reorder drag commits wherever you let go, including outside
  the list** — it lands on the nearest row that is on screen. That is
  deliberate, not a missed cancel: the nearest row is defined from any
  position, so there is nothing to resolve by refusing, and cancelling when the
  finger strayed a few points past an edge it cannot see would throw away a
  drag heading for the end of the list. To undo a drag you didn't mean, drag it
  back.

**A row that does something behaves like the button it is**, on every screen
that has one — settings, History, the Log again sheet, tracker detail, home's
cards. The whole row is the target, not the words drawn in it: a row you can hit
on its text and on its chevron and nowhere in between is worse than one that is
plainly not tappable, because a miss teaches you the tap failed rather than that
you aimed wrong. **Every one of them is at least 44pt tall**, which does two
things: it makes the press wash the same height on every screen — before it, one
press painted 26pt on a home card, 38 on a History row and 44 on a settings row,
so one screen showed a pill around the words and another a whole pressed row —
and it gives a target to the two rows that never had one, a tracker detail row's
40pt label and home's 22pt *Add Tracker*, both under Apple's floor. It costs
height only where the row was short. And it responds to the press — the whole row fills with the
same grey iOS presses its own rows to, edge to edge and clipped to the card the
way the platform does it, and **grows** by the same 2pt every accent fill in the
app grows by. One direction everywhere, and it is out rather than in: iOS
conventionally shrinks a pressed control, which is what items 27 and 28 built,
and item 37 turned it around because a control coming toward the thumb is what
the ask has meant by "make it feel nice" throughout. Under Reduce Motion it
takes the colour and not the movement, which is the rule every press in this app
follows.

**A row says it can be tapped by speaking, and a footer is the fallback when it
cannot.** Neither of a row's two gestures announces itself — swipe-to-delete is
invisible by design in iOS, and tapping a row to edit is invisible too, so both
are discoverable only by someone who already knows the platform. One rule with
a stated exception covers it. A settings row *speaks*: under the name, in the
caption slot, it says what tapping it would edit — `Daily total · kcal`,
`Measurement · kg` — and it keeps its chevron. History and tracker detail
cannot do that: no chevron, and the trailing half of the row is already a
value. They get the footer instead — "Tap a row to edit it, or swipe to
delete.", one sentence in the plain secondary footer style, no icon and no
colour, under the **first** day's section rather than at the bottom of a list
that may be a year long. Not "swipe left": the gesture is on the trailing edge,
which is the other side in a right-to-left layout. The Log again sheet needs
neither — its rows have one gesture and it is drawn, since every row carries
the repeat disc and the whole row is that button. Three explanations of one
gesture is what this rule exists to stop: a caption, a chevron *and* a
paragraph was what settings had for a while.

**A press applies on the frame the touch lands.** Nothing about a pressed state
fades in, anywhere: only the release is drawn. Two earlier attempts at "a press
you can see" changed what was drawn and not when, and a tap is shorter than a
fade (TODO item 32).

**And the touch is no longer held back to get there.** A list withholds a touch
before the control under it may respond, so that it can decide whether the
finger is scrolling, and that put about 150ms in front of every row in the app —
measured, and the reason a row felt slower than the Log pill, which is not in a
list. The app turns it off, and the price is that a flick starting on a row
flashes that row on its way (TODO item 40).

Three of those rows are really *two* controls side by side — a History row, a
home card and an active settings row each pair something that opens with a disc,
a `+` or a drag handle — and there the wash covers the part you actually pressed
rather than the whole row. That is the row saying which of its two buttons you
got. The ones that fill are a settings row with nothing beside it and a Log
again row, where the whole row really is one button.

Notably absent: no dashboard, no home feed, no onboarding carousel, no profile.

## iPad (1.1)

The same app in a readable centered column, with the existing bottom actions,
native sheets and system number input. Narrow windows adapt to their available
width. iPhone remains primary and its UI is unchanged; iPad gains no separate
features or navigation model. Log and Log again have a Close control on iPad.

An open iPhone Duo gets the same centered column. Closed, it is an iPhone that
also works in landscape. Where the system runs the bar down the side, Log and
Log again sit at the bottom of it instead of along the bottom of the screen:
Log a tall pill, Log again a small circle above it.

## First launch

The app is useful immediately or the promise is broken. Up to 1.0 that meant
creating **Calories**, **Protein** and **Weight** behind your back. Since 1.1 it
means one screen, which can be answered by pressing the single button on it.

**Units** — metric or imperial, preselected from the phone's region. It decides
what the trackers below are created with, *Weight* in `kg` or in `lb`, and
nothing else. A unit is a word on a tracker, editable afterwards like any other,
so this is a starting point rather than a setting the app keeps.

**Start with** — six trackers, three of them ticked: Calories and Protein in a
**Food** group, both daily totals, Weight in its own, and unticked beside them
**Carbs** and **Fats** for anyone who counts all four macros, and **Dentist**,
a *last time* tracker. That last row is why the list is worth having at all: the
kind shipped in 1.0 and nothing in the app introduced it. It is a dentist rather
than a water filter because a filter assumes you own one, and because the App
Store screenshot already shows a dentist — the listing and first launch now
teach the kind with the same example.

**Start** creates what is ticked, and the screen is gone. Pressing it without
reading anything gives exactly the three trackers every earlier install was
given, in the region's units — so the fastest way past the screen is also the
old default, and "skip" costs the same one tap it would have as a word.

**It is the empty state, not a tour.** The app draws it whenever the document is
completely empty, which is a fresh install and a *Delete All Data*: deleting your
last tracker by hand leaves a tombstone behind, so that is the ordinary "No
trackers" screen instead — until the tombstone expires at 180 days, which is the
one way this screen reaches an install that has been used. There is no "has been
welcomed" flag to keep in step with the data and nothing to dismiss. A cleared
install and a fresh one land on the same screen, which is the whole reason those
two used to disagree.

**It heads itself, and home's navigation bar is hidden on it.** The gear and the
clock both led somewhere empty before a tracker exists, and with them on screen
this read as home with a different list. The cost is that Settings — and so
Import and *Restore Previous Data* — is behind pressing Start: one tap, and the
recovery slot survives it, but somebody who arrived here because their data
would not load is offered trackers rather than a way back to it. The quarantine
notice still appears at the top of the screen, which is the only thing that says
the old files were kept.

No tour, no signup, no permission prompts (notifications aren't used at all).

## Data, export, import

- Storage is local, on-device. That's the source of truth.
- **Export** writes one file containing everything: the schema version, the
  trackers, the entries and the tombstones. Human-readable JSON, with the
  format documented in the repo so anyone can write a converter. There is no
  preset record and no goal field to export — presets became "a past entry you
  liked" and goals were decided against, both below.
- **CSV export** as well: one whole-history file with one row per entry,
  including batch and tracker IDs plus the tracker's current name, unit and
  kind. Keeping a batch's rows together makes the file useful in a spreadsheet
  without throwing away the relationship between values logged at once.
- **Either file leaves through the share sheet** — AirDrop, Messages, Mail,
  anything that takes a file, with Files among them. It carries a dated name,
  `boring-tracker-2026-08-17.json`.

  There was a *Save to Files* row apiece for a while, and both were **removed**
  once the share sheet worked: two doors to the same bytes are two things to
  keep in step, and Files is one tap inside the sheet. TECH.md has the rest of
  that story, because the bug behind it constrains how the settings screen may
  be arranged.
- **Import** restores from an export file. Merge or replace, stated clearly
  before it happens, because this is the one destructive action in the app.
  Either way the document it replaces is kept as a one-step recoverable backup:
  merge sounds additive, but the file it takes in carries deletions, so it can
  remove entries too. The backup is silent and automatic — no second tap for
  the safe option.
- Backup and cross-device is the user's business: save the export to Files,
  iCloud Drive, wherever. The app doesn't run a sync service (rule 4).

## Scope

**v1 shipped** with: trackers (all three kinds), logging by typing a number,
logging a last-time tracker with one tap, backdating, editing and deleting,
history list, graphs, the Log again sheet, JSON + CSV export, JSON import, dark
mode.

Two things this list used to promise arrived in a different shape than the words
expected. The log sheet's row of recent **values** was built and then removed
(TODO item 11): people do not log the same number twice, they log the same food.
And presets were never a later feature to design — they are the **Log again**
sheet, which delivered them by *removing* a model type rather than adding one.

**Next**, and in this order for the "minimum taps" promise: the home screen
widget, App Shortcuts / Siri, the Lock Screen widget.

### Decided against

Not "never" in every case, but not now, and not to be quietly reintroduced:

- **Goals and targets.** Tempting, and it's how every other macro app works.
  But a goal is a number you already know, and the app showing `1,340` next to
  a goal of `2,000` is doing subtraction you can do yourself. It also drags in
  progress rings, over/under coloring, and eventually judgment — which rule 9
  forbids. Show the number. That's the feature.
- **Sync, in v1.** Using the app on an iPhone *and* an iPad is a real goal, so
  sync is wanted eventually — but not in the first version, and not by adopting
  a database to get it. The document is built mergeable from the start (see
  TECH.md) and the transport is chosen later. Until then, export/import moves
  data between devices, and ordinary iPhone backups protect it.
- **A rating prompt.** About carries a *Leave a Review* row that opens the App
  Store on this app's write-a-review sheet, and it is a **link, not a prompt**.
  `requestReview` puts a rating dialog in front of somebody who did not ask for
  one, which is the same category as streaks, badges and notifications that rule
  4 refuses; a row that is inert until somebody goes looking for it is the
  opposite. The distinction is the whole reason the row exists, and if it ever
  turns into a prompt the row should be removed instead. Why have one at all,
  given the app asks for nothing else: App Store ranking is heavily
  rating-weighted, there is no marketing budget and no launch, the listing is
  the entire distribution strategy, and a passive link is the cheapest honest
  lever on that. It sits *above* the Support message rather than inside it,
  because that message opens by talking the reader out of giving money and a
  review link reached through it is two taps behind a deflection.
- **Apple Health.** Useful and first-party, but it's a permission prompt and a
  pile of unit and edge-case handling for something most users won't turn on.
- **Apple Watch, Mac.** A Watch app is the best possible fit for this
  philosophy and still real, ongoing work — it is not the next thing, and the
  widgets above are. iPad was deliberately deferred for 1.0 and is included
  in 1.1 at the scope above; SHIPPING.md keeps the first-release decision.
- **Reminders, intervals and due dates on a last-time tracker.** The obvious
  next feature, and permanently out: it is the half of a maintenance app that
  PHILOSOPHY.md rule 9 forbids, and adding it would make every other card in the
  app a candidate for one. Elapsed time is information; a nudge is a different
  product.
- **Barcode scanning, food database, AI photo estimation, recipes, social,
  coaching, streaks.** Permanently out. See PHILOSOPHY.md.

## Technical direction

Swift and SwiftUI on iOS 18, zero third-party packages, MIT licensed, with
**one JSON file decoded into plain structs at launch** as both the store and the
export format. [TECH.md](TECH.md) is the whole of it — including the benchmark
that chose a file over SwiftData, which is worth reading before proposing a
database, and what the tests deliberately do and do not cover.
