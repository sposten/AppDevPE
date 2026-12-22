# The "Pro Enough" Guide to App Development, from Idea to App Store

**By Sam Posten, ProEnough LLC** · [proenough.com](https://proenough.com) · Edition 1.0 (December 2026) · Free under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)

Welcome! You have an idea for an app. Maybe it's been in your notes for a year. Maybe a friend said "somebody should make that" and you've been quietly wondering whether somebody is you.

It can be. The tools are free to start with, one person can still ship something real, and most of what stands between an idea and a store page isn't genius. It's a long list of small, learnable things: a screen that works with big text, a date that doesn't move when someone flies to Tokyo, a privacy form filled in honestly, a rejection email read calmly.

You don't need to know every framework. You need to be **Pro Enough**: able to pick an idea worth building, cut it down to something you can finish, build it so it doesn't lose people's data, get it through review, and look after it once strangers depend on it.

Our hands-on path is **Swift and SwiftUI on Apple platforms**, because one path walked to the end teaches more than five started. Android, React Native, Flutter and the web get a fair comparison, and most of the guide (ideas, design, accessibility, privacy, money, review, launch) applies wherever you ship.

Here's the route. **Part 1** covers what to settle before you write code. **Part 2** is design that works in a real hand. **Part 3** teaches SwiftUI from zero. **Part 4** is one running project: **Lendling**, a small original app that remembers what you've lent and who has it, taken from a one-page spec to a store-ready checklist. **Part 5** makes an app solid: debugging, speed, security, privacy, payments, AI agents and automation. **Part 6** ships it and keeps it alive, and ends with the "It was rejected, crashed, or nobody downloaded it, now what?" playbook. Then come a cheat sheet, a glossary, a reading list and answers.

**What was and wasn't tested.** Lendling is a real Xcode project in this guide's `code/` folder. It was built with Xcode 27.3, and its tests pass on simulators for an iPhone 17, an iPhone Duo and an iPad mini running iOS 27.2. It hasn't run on a physical device, and it was never signed, uploaded or submitted. Everything about developer accounts, TestFlight and review comes from Apple's and Google's current documentation, not from doing it for this guide. The Kotlin and Dart samples in Section 4 weren't compiled.

*Last updated: December 2026. Store fees, commissions and review rules move faster than anything else here, and several are in court right now, so check the official page before you make a money decision.*

---

## Part 1: Before You Write Code

<style>p:has(> img:only-child) { break-after: avoid; } .mermaid-figure:has(+ p > em:first-child) { break-after: avoid; }</style>

### 1. What an App Is (and the 90-Second History)

An app is a program that lives on someone else's most personal device. That one fact explains most of the rules in this guide. The program runs in a **sandbox**, a walled-off space where it can see its own files and nothing else. It has to ask before touching photos, location or contacts. It can be paused or killed at any moment, because the phone belongs to the person and the battery is small. And it usually arrives through a store that checks it first.

If you come from web development, the big change is that you don't control the deployment. A website updates when you say so. An app updates when a reviewer approves it and a phone feels like downloading it, so a bug you ship on Monday can still be on people's phones in March. Mobile developers aren't more careful by nature. They've just been burned.

#### The 90-Second History

1. **Before 2007: apps through the phone company.** Phones ran small programs long before the iPhone, on systems such as Palm OS, Symbian and Java ME. Getting one onto many phones often meant a deal with a carrier.
2. **2007: the iPhone, without an app store.** At first, outside developers were told to make web apps. Developers wanted more.
3. **2008: the stores open.** Apple's App Store opened in July and Google's Android Market, now Google Play, followed in October. For the first time, one person could reach millions of phones without asking a carrier.
4. **2014 to 2015: friendlier tools.** Apple introduced Swift to succeed Objective-C. Facebook released React Native, which let web developers build native apps with JavaScript.
5. **2018 to 2021: describe the screen, don't build it.** Flutter 1.0, SwiftUI and Android's Jetpack Compose all arrived with the same idea: say what the screen should look like for the current data, and let the framework work out the changes. Section 13 is about that idea.
6. **The 2020s: rules and robots.** Courts and regulators started prying open store payments and distribution, privacy labels became mandatory, and AI coding agents started writing a lot of the first drafts.

#### The Parts of Every App

| Part | Its job | In Lendling |
|---|---|---|
| **Interface** | What people see and touch | A list, a detail screen, a form |
| **State** | What's true right now | Which loan is selected, what's typed in the form |
| **Logic** | Your rules | "Overdue means the due date has passed and it isn't back" |
| **Storage** | What survives a restart | The loans |
| **Services** | The outside world | Notifications |
| **Packaging** | What the store needs | Icon, name, privacy details, version |

Beginners spend nearly all their time on the first row. Experienced developers spend most of it on the other five, which is why their interfaces look so calm.

> **Try It Yourself (10 mins):** Open an app you use daily and name one thing on screen from each of the first five rows. Then turn on airplane mode and use it for two minutes. Write down what still works, what fails, and whether the failure was explained to you.

### 2. Picking an Idea, and Checking Anyone Wants It

The most expensive mistake in app development is building the wrong thing well. It costs months, and nothing in the code will warn you.

#### Where Good First Ideas Come From

Look for a small, repeated annoyance in a life you know: yours, your family's, your job's, your hobby's. "Small" keeps it finishable. "Repeated" gives people a reason to come back. "A life you know" means you can tell when it's right without a research department.

Be suspicious of three kinds of idea:

- **It only works when everyone's on it.** Social networks, marketplaces and dating apps are useless to the first user, and the first user is the hardest one to get.
- **It's a feature of the phone.** Flashlights, simple timers and basic notes come free. Apple's review rules also name several crowded categories, including flashlights, simple timers and fortune telling, that it won't accept unless they offer something meaningfully different.
- **It needs a promise you can't keep.** Medical, legal, money and safety apps can hurt people when they're wrong, and some must be submitted by the licensed business itself.

#### Check the Shelf First

Search both stores for your idea in the words a normal person would use. Rivals aren't bad news. They're proof that someone wants this. What you're looking for is a gap you can say in one sentence.

Read the two- and three-star reviews. Five stars says "love it" and one star says "it crashed," but the middle says "I'd use this every day if only it..." That's a free focus group.

Apple also has a public search address you can use from a terminal. This one looks for lending trackers in the US store:

```bash
curl -s "https://itunes.apple.com/search?term=lent+items+tracker&entity=software&country=us&limit=10" \
  | python3 -c "import json,sys
for app in json.load(sys.stdin)['results']:
    print(app.get('userRatingCount', 0), app['trackName'])"
```

When it ran for this guide in December 2026, the results included an app that does very nearly what Lendling does, and a second search turned up two more. We'll deal with that honestly in Section 20.

#### Talk to Five People

Find five people who have the problem. Friends are fine if they really have it. Then don't pitch. Ask about the past, because people predict their own future badly and remember last Tuesday pretty well:

| Don't ask | Ask |
|---|---|
| "Would you use an app that..." | "When did this last happen to you?" |
| "Do you like this feature?" | "What did you do about it?" |
| "Would you pay \$5?" | "What have you already tried or paid for?" |

If all five have shrugged and lived with it, that's an answer. If two of them have a grubby spreadsheet for it, you've found something. A spreadsheet is a person building your app with the wrong tool. *(The Pro Enough Guide to Starting a Small Business has more on testing demand, including asking for money early.)*

> [!TIP]
> **It's fine to build an app just for yourself.** Learning is a perfectly good reason. Only decide honestly which one you're doing, because "I'm learning" and "this will pay my rent" need different plans.

> **Try It Yourself (30 mins):** Write your idea in one sentence with no "and" in it. Find three existing apps that do something close, read ten middling reviews of each, and finish this sentence: "People like it, but they keep complaining that ______."

### 3. Scope: The One-Page Spec

First apps rarely fail because the code was too hard. They fail because version one had forty features, and in month five the fun ran out at feature nineteen.

**Scope** is what you've agreed to build. The cure for too much of it is one page, written before any code:

```text
APP           One name, one sentence.
WHO           One kind of person, in one situation.
THE JOB       What they get done that they couldn't before.
MUST          The 3 to 5 things without which it isn't this app.
NOT NOW       Everything else you thought of, with a reason for each.
DATA          What it stores, where, and who can see it.
DONE WHEN     A test a stranger could perform.
FIRST RELEASE A date, and what you'll cut if you're late.
```

**NOT NOW is the most useful section.** A good idea with nowhere to go keeps coming back. Written down with a reason, it leaves you alone.

#### How to Cut

Go through your MUST list and ask of each item: *if this were missing on day one, would the app still do its job, just less nicely?* If so, it moves. The usual suspects:

| Tempting | Why it can wait |
|---|---|
| Accounts and login | Now you're storing passwords and emails, and you owe people account deletion (Section 31). Many small apps never need one |
| Sync across devices | It turns one copy of the truth into several that disagree |
| Social features | Anything people can post needs filtering, reporting and blocking under Apple's rules |
| Settings | Often a decision you didn't want to make, handed to the user |
| A second platform | You'll do everything in this guide twice |
| Widgets, watch apps, AI features | Lovely in version 1.2, when you know what people actually do |

#### Estimating Without Lying to Yourself

List the screens, then guess for each. Then add the work nobody lists: empty screens, error messages, big text, dark mode, the icon, screenshots, a privacy policy, a support page, testing with real people, and waiting for review. For a first app, it's reasonable to assume that the part you listed is about half of it.

Cut the features, not the finish. Three things that work beautifully beat nine that mostly do.

> **Try It Yourself (20 mins):** Fill in the one-page spec for your idea. Then move one item from MUST to NOT NOW. If that felt easy, move another.

### 4. Native, Cross-Platform or Web?

This choice starts more arguments than any other, and it matters less than people think. Every option below has shipped excellent apps and terrible ones.

- **Native** means using each platform's own language and tools: Swift and SwiftUI for Apple, Kotlin and Jetpack Compose for Android. You get new features first and the best fit with the system, but two platforms mean two apps.
- **Cross-platform** means one codebase that produces both. **React Native** uses JavaScript or TypeScript and drives real native controls. **Flutter** uses a language called Dart and draws its own controls.
- **Web** means a site that works well on a phone. A **progressive web app** (PWA) can be added to the Home Screen, work offline and, on both major platforms, send notifications once installed.

Here's the same tiny screen, a lap counter, in all four native-feeling options:

```swift
// Swift, SwiftUI
struct CounterView: View {
    @State private var count = 0

    var body: some View {
        VStack(spacing: 16) {
            Text("Laps: \(count)").font(.title)
            Button("Add a lap") { count += 1 }
        }
    }
}
```

```kotlin
// Kotlin, Jetpack Compose
@Composable
fun Counter() {
    var count by remember { mutableIntStateOf(0) }
    Column(verticalArrangement = Arrangement.spacedBy(16.dp)) {
        Text("Laps: $count", style = MaterialTheme.typography.headlineMedium)
        Button(onClick = { count++ }) { Text("Add a lap") }
    }
}
```

```tsx
// TypeScript, React Native
export default function Counter() {
  const [count, setCount] = useState(0);
  return (
    <View style={{ gap: 16 }}>
      <Text style={{ fontSize: 28 }}>Laps: {count}</Text>
      <Button title="Add a lap" onPress={() => setCount(count + 1)} />
    </View>
  );
}
```

```dart
// Dart, Flutter
class _CounterState extends State<Counter> {
  int count = 0;

  @override
  Widget build(BuildContext context) => Column(spacing: 16, children: [
        Text('Laps: $count', style: Theme.of(context).textTheme.headlineMedium),
        FilledButton(
          onPressed: () => setState(() => count++),
          child: const Text('Add a lap'),
        ),
      ]);
}
```

Squint and they're the same program: a bit of state, a description of the screen, and a button that changes the state. Learn that shape once and the others are mostly vocabulary.

#### The Fair Comparison

| | SwiftUI | Compose | React Native | Flutter | Web / PWA |
|---|---|---|---|---|---|
| **Runs on** | Apple only | Android first (Compose Multiplatform reaches further) | iOS, Android, more | iOS, Android, desktop, web | Anything with a browser |
| **Current version** | Swift 6.4 | Compose 1.13, Kotlin 2.5 | 0.89 | 3.50 | n/a |
| **Best at** | Fit and new Apple features | Fit and new Android features | Teams who know React | Identical, custom-drawn design | Reach, instant updates, no store |
| **Watch out for** | One company's platforms | Many screen sizes and makers | Upgrades and native modules | Feeling native takes care | Limited system access; people don't look for apps there |
| **Needs a Mac?** | Yes | No | For iOS builds | For iOS builds | No |

Most React Native projects start with **Expo**, a toolkit that handles setup and builds and can compile iOS apps on hosted Macs. **Capacitor** wraps a web app in a native shell, which is handy when you already have a good one. A bare website in a shell runs into Apple's minimum-functionality rule, though (Section 37).

```mermaid
flowchart TD
    A["Does it need the camera, sensors, widgets or a store presence?"] -->|No| B["Build a website first"]
    A -->|Yes| C["Must it be on both iPhone and Android on day one?"]
    C -->|No| D["Go native where your people are"]
    C -->|Yes| E["Do you already know React?"]
    E -->|Yes| F["React Native with Expo"]
    E -->|No| G["Flutter or React Native: try both for a weekend"]
```

*Figure 1. A first pass at the platform question. Your own skills are allowed to overrule it.*

> [!TIP]
> **Can't decide?** Ask your five people what phone they carry, then build native for the one most of them hold. A finished app on one platform beats two halves.

> **Try It Yourself (10 mins):** Walk Figure 1 for your idea. Then argue the other side for two minutes. If the other side wins, better to learn it now.

### 5. Setup and Accounts: What's Free and What Isn't

You can learn everything in Parts 2 to 4 without paying anyone. The money starts when you want to hand your app to other people.

#### For Apple

You need a Mac that runs current **Xcode**, which is a free download. Start it, choose **Create New Project**, pick the iOS **App** template, and press the Run button. A simulated iPhone opens with your app in it. As of December 2026 that's Xcode 27.

| | Free Apple Account | Apple Developer Program |
|---|---|---|
| **Cost** | \$0 | \$99 a year |
| **Simulator** | Unlimited | Unlimited |
| **Your own phone** | Up to 3 devices; the app stops opening after 7 days until you rebuild | Yes, without the weekly rebuild |
| **TestFlight and App Store** | No | Yes |
| **Push, iCloud and similar services** | Mostly no | Yes |

To enroll you need an Apple Account with two-factor authentication, to be of legal age where you live (a parent or guardian can enroll otherwise), and your real legal name. **As an individual, that legal name is shown as the seller on the App Store.** An organization shows its own name instead, but must be a real legal entity with a D-U-N-S Number, a working website on its own domain, and an email address there. Fee waivers exist for eligible nonprofits, schools and government bodies.

#### For Google

**Android Studio** is free and runs on Windows, macOS and Linux. A **Play Console** account costs \$25, once. You'll verify your identity and, for a personal account, show that you have a real Android device.

Then comes the rule that surprises everyone. A **personal** account created after November 13, 2023 can't publish to everyone straight away. You first run a **closed test with at least 12 testers who stay opted in for 14 days in a row**. Then you apply for production access, answering questions about what you learned. Google says that review usually takes seven days or less. If someone leaves and comes back, their 14 days start again, so recruit a few spares. Put about a month in your plan.

Check what becomes public, too. Personal accounts show your legal name and country, and **Google shows your full address if you make money from the app**. If that's your home, think about it before you add a price.

#### Android Outside the Play Store

Android has always let people install apps from elsewhere. That's changing. Since September 30, 2026, apps on certified Android devices in Brazil, Indonesia, Singapore and Thailand have to come from a developer whose identity is verified, and Google plans to take that worldwide in 2027. Hobbyists and students can use a free **limited distribution** account to share with up to 20 devices without showing ID.

> [!WARNING]
> **Your developer account is a valuable target.** Whoever controls it can ship code to everyone who trusts you. Use a unique password, turn on two-factor authentication, never share the login (invite people as team members instead), and never pay strangers for "testers" or "expedited approval."

> **Try It Yourself (20 mins):** Install Xcode or Android Studio, make a new project from the basic app template, and run it in the simulator or emulator. Change the greeting to your own name and run it again. That loop, edit then run then look, is the whole job.

### 6. What It Really Costs

Apps are cheap to start and surprisingly easy to spend on. Here's the honest list for a small one.

| Item | Rough cost | Can you skip it? |
|---|---|---|
| Apple membership | \$99 a year | No, for the App Store |
| Google registration | \$25 once | No, for Play |
| A Mac, for Apple builds | Whatever you have | Hosted Mac builds help, but a Mac is far nicer |
| A real, older test phone | A cheap used one | Not really |
| Domain, support and privacy pages | Usually \$10 to \$20 a year | A free static host works too |
| Server and database | \$0 if everything stays on the phone | Yes, by design |
| Icon and artwork | \$0 to hundreds | Simple shapes you draw are fine |
| Your time | The big one | No |

The membership is a subscription. If you stop paying Apple, your app leaves the store, though people who have it keep it. A free app with no income costs you \$99 every year until you decide otherwise.

#### The Break-Even Sum

Suppose you sell a one-time unlock for \$4.99 and qualify for Apple's reduced 15% commission (Section 32). You receive about \$4.24 each time, before tax:

$$ \frac{99}{4.24} \approx 23.3 $$

So **24 sales a year** cover the membership. At \$0.99, you keep about \$0.84 and need 118. Now the uncomfortable half: only a small share of people who download a free app ever pay. If 2 in 100 do, 24 sales means 1,200 downloads. That's an assumption for the sum, not a forecast, but it shows why the price and the number of people who see your page matter more than shaving a day off the build.

#### Costs That Grow

Watch anything that charges **per use**: AI model calls, maps, text messages, cloud storage. A free app with a paid AI call inside loses more the more it succeeds. Before you add one, multiply the cost per use by uses per person per month by a hopeful number of people. If the answer makes you flinch, set a hard spending cap, move the work onto the phone, or charge for it.

> **Try It Yourself (10 mins):** You sell a \$2.99 unlock at a 15% commission, and 3 in 100 downloaders buy it. How many downloads a year cover \$99?

## Part 2: Design That Works in the Hand

### 7. Platform Guidelines and the Anatomy of a Screen

People don't learn your app from scratch. They arrive already knowing how *phones* work: swipe from the edge to go back, tap the plus to add, pull down to close a sheet. Every time you follow a convention, you get that knowledge for free. Every time you invent something, you owe a lesson.

Apple's version of those conventions is the **Human Interface Guidelines** (HIG), and Google's is **Material Design** plus the Android design guides. Both are free, readable and worth an evening. You don't have to agree with every line, but you should know when you're breaking one.

![A phone screen outline with labels: the clock and camera area at the top and the home gesture area at the bottom are hatched and marked keep out, dashed lines mark the safe area edges, rows are at least 44 points tall, and one main button sits near the bottom.](figures/screen_anatomy.svg)

*Figure 2. The parts of a screen that are yours, and the parts that aren't.*

#### Safe Areas

The **safe area** is the part of the screen not covered by the clock, the camera cutout, rounded corners, or the strip at the bottom used for gestures. SwiftUI keeps your content inside it unless you say otherwise. Backgrounds should run to the edges. Text and buttons shouldn't.

Never hard-code those distances. They differ between phones, change when the phone turns, and on some devices aren't the same on the left as on the right.

#### Points, Not Pixels

Sizes are in **points** on Apple devices and **dp** (density-independent pixels) on Android. A point is one, two or three pixels wide depending on the screen, so the same number looks about the same size everywhere.

#### Touch Targets

Fingers are blunt. Apple's guidelines give **44 x 44 points** as the default size for a control on iPhone, with 28 x 28 as the floor. Android recommends at least **48 x 48 dp**. The visible symbol can be smaller, as long as the area that responds isn't. Leave space between neighbors, especially when one of them is Delete.

#### Five Habits That Carry Most of the Weight

1. **One main action per screen**, and make it look like it.
2. **Use the standard controls.** They already handle big text, dark mode, screen readers and whatever Apple ships next year.
3. **Design the empty screen first.** It's the first thing every new user sees. Say what goes here and offer the button that adds it.
4. **Answer every tap** within a moment, even if the answer is a spinner.
5. **Make mistakes cheap.** Undo beats "Are you sure?", and "Are you sure?" beats regret. Keep confirmations for things that truly can't be undone.

> **Try It Yourself (15 mins):** On paper, draw your main screen as boxes and words only: no colors, no icons. Mark the one main action. Show it to someone for five seconds, cover it, and ask what the app does.

### 8. Text, Color and Dark Mode

#### Text

Use the built-in **text styles**: `.body`, `.headline`, `.title` and the rest. They grow and shrink with **Dynamic Type**, the system setting for text size, which a great many people change. Body text is 17 points by default on iPhone, and Apple suggests not going below 11 for anything.

```swift
Text("Cordless drill").font(.headline)     // grows with the setting
Text("Cordless drill").font(.system(size: 17))   // stuck at 17, avoid
```

Then let the layout breathe. Fixed heights cut off big text, and `lineLimit(1)` hides it. If two things sit side by side, ask what happens when each is three times as wide. Usually they should stack.

#### Contrast

**Contrast** is the difference in brightness between text and what's behind it, written as a ratio from 1:1 (invisible) to 21:1 (black on white). The usual minimum, from the web accessibility standard **WCAG** and repeated in Apple's guidelines, is **4.5:1** for normal text and **3:1** for large text (18 points and up, or bold).

![Six samples of the words Due tomorrow. Light gray on white is 2.32 to 1 and fails. Bright orange on white is 3.56 to 1 and suits large text only. Slate gray on white is 4.76, dark blue on white is 6.70, dark burnt orange on white is 7.31, and pale orange on near black is 10.09; those four pass.](figures/contrast.svg)

*Figure 3. Computed contrast ratios for six color pairs. The bright orange that looks bold in a logo is too weak for small text on white, so Lendling uses the darker one.*

Light gray text on white looks elegant on a designer's monitor and disappears on a phone in the sun. Check with a contrast calculator (there are many free ones), not with your eyes, because you already know what it says.

#### Never Color Alone

Roughly one man in twelve and one woman in two hundred have some form of color blindness, most often trouble telling reds from greens. So a red dot for "overdue" and a green dot for "fine" is, for a lot of people, two dots.

**Always give a second cue:** a word, a symbol, a shape, a bold weight. In Lendling, an overdue loan has a warning triangle, the words "Overdue by 4 days", bold text *and* a color. Take the color away and nothing is lost. That's the test.

#### Dark Mode

Don't pick colors one at a time for each mode. Use **semantic colors**, which are named for their job: `Color.primary` for main text, `.secondary` for less important text, the system backgrounds. They switch by themselves. For your own colors, put a light and a dark version in the **asset catalog** under one name and use the name in code.

Dark mode isn't "swap black and white." Saturated colors that look good on white can glare on black, so the dark version is usually lighter and a bit softer.

> **Try It Yourself (10 mins):** Turn your phone to grayscale (on iPhone: **Settings > Accessibility > Display & Text Size > Color Filters**) and use your three favorite apps. Where does something become impossible to tell apart? Turn it off afterwards.

### 9. Accessibility: Everyone Gets a Way In

Accessibility isn't a favor to a few people. Someone is blind; someone else is holding a baby. Someone has a tremor; someone else is on a bus. The same work helps all of them, and it's often a legal requirement as well: the European Accessibility Act has applied to many consumer services since June 2025, and US disability law reaches plenty of apps too.

The good news: with standard SwiftUI controls, most of it is already done. Your job is to not break it and to fill in the gaps.

#### Screen Readers

**VoiceOver** on Apple devices and **TalkBack** on Android read the screen aloud and let people move through it by swiping. Each thing they land on needs four answers: what is it called, what kind of thing is it, what's its value, and what does it do?

```swift
// Bad: VoiceOver has to guess from the name of a picture.
Button { isAdding = true } label: { Image(systemName: "plus") }

// Good: a real title, even when only the symbol is drawn.
Button("Add loan", systemImage: "plus") { isAdding = true }

// Decoration: hide it.
Image("confetti").accessibilityHidden(true)

// A row of three texts, read as one sentence.
VStack { /* item, borrower, status */ }
    .accessibilityElement(children: .combine)
```

Label the purpose, not the picture: "Add loan," not "plus sign." Don't write "button" in the label; the system says that part.

#### The Short List

| Check | How |
|---|---|
| Every control has a spoken name | Swipe through each screen with VoiceOver on |
| Text can grow to 200% and beyond | Turn on the largest accessibility text size |
| Contrast passes in light *and* dark | Contrast calculator or Xcode's Accessibility Inspector |
| Nothing depends on color alone | Grayscale filter |
| Movement can be calmed | Respect `accessibilityReduceMotion`; swap slides and zooms for fades |
| Nothing flashes more than three times a second | Just don't |
| Video has captions, sound has a visible twin | Listen on mute |
| Everything a gesture does, a button does too | Look for swipe-only actions |

#### Try It for Real

In 10 minutes with VoiceOver you'll learn more than in an hour of reading. Turn it on in **Settings > Accessibility > VoiceOver**. Swipe right to move to the next item, double-tap to activate. First set the **Accessibility Shortcut** (at the bottom of the Accessibility screen) so a triple-click of the side button turns it back off, because everything works differently once it's on.

#### Tell People

App Store pages can show **Accessibility Nutrition Labels**: which of nine features, including VoiceOver, Larger Text, Sufficient Contrast and Differentiate Without Color Alone, people can use for your app's common tasks. They're voluntary today. Apple says they'll become required for new apps and updates, without giving a date yet. Claim only what you've tested.

> **Try It Yourself (15 mins):** With VoiceOver on and your eyes closed, send a message in an app you like. Then try the same in one you find ugly. Note the first place you got stuck in each.

### 10. Screens That Fold, Turn and Resize

For years, "it fits on an iPhone" was a reasonable plan. It isn't now. The same app may run on a small phone, a tall phone, half of an iPad, a resizable window on a Mac, and since October 2026 on **iPhone Duo**, Apple's folding phone, which changes size *while your app is running*. Android has had folding phones for years.

The way out isn't a layout per device. It's never asking which device you're on, only **how much room you have**.

![Left: a narrow layout shows a list, then after a tap a detail screen. Right: a wide layout shows the list with one row outlined and the detail beside it.](figures/adaptive_layout.svg)

*Figure 4. One design, two amounts of room. A folding phone switches between them as it opens.*

#### Size Classes

Apple boils the room down to a **size class** for each direction: **compact** (tight) or **regular** (roomy). A phone held upright is compact in width. An iPad running full screen is regular. iPhone Duo is compact when closed and regular when open. The closest Android idea is the **window size class**.

You rarely have to check it yourself. `NavigationSplitView` shows a list and a detail side by side when there's room and one at a time when there isn't:

```swift
NavigationSplitView {
    LoanListView(selection: $selection)
} detail: {
    if let selection {
        LoanDetailView(loan: selection)
    } else {
        ContentUnavailableView("Pick a loan", systemImage: "shippingbox")
    }
}
```

That's how Lendling handles the fold (simplified a little here), with no fold-specific code at all.

#### Rules for a Resizable World

- **No fixed widths** for main content, and no reading the size of the whole screen. Your app may only own part of it.
- **Support every orientation on iPad.** iOS 27 also ignores the old setting that let an app demand full screen.
- **Keep the state when the size changes.** If someone is halfway through typing when they unfold the phone, the text must still be there. Keep state above the layout that changes, not inside one version of it.
- **Give every toolbar button a title and a symbol.** On iPhone Duo's outer display the system moves toolbars to the side and picks whichever fits.
- **Keep important things off the fold.** Standard split views, sheets and alerts do that by themselves. For custom drawing, SwiftUI has a `ReservedRegion` API that says where the fold is.
- **Grids: prefer an even number of columns,** so the crease falls between them.

To *see* it, Xcode's Device Hub can show a simulated iPhone Duo closed, half open and open. Apps need to be built with Xcode 27.1 or later for full iPhone Duo support.

> **Try It Yourself (10 mins):** Run any SwiftUI project on an iPad simulator, put the app in a window, and drag its corner from tiny to huge. Write down the first thing that breaks. If nothing does, set the text size to maximum and try again.

## Part 3: SwiftUI From Zero

### 11. Just Enough Swift

Swift is a friendly language with one strict habit: it wants to know, before the app runs, what every value is and whether it might be missing. That feels fussy for a week and then starts saving you. If you've met JavaScript, Python or C#, you can read most of it already.

You can try all of this without an app. Make a file called `try.swift` and run `swift try.swift` in Terminal.

```swift
let owner = "Jordan"        // let: never changes. Use this by default
var days = 3                // var: can change
days += 1

struct Loan {               // a struct groups values together
    let item: String
    var borrower: String
    var note: String?       // the ? means "might be missing"
}

var drill = Loan(item: "Drill", borrower: owner, note: nil)
let copy = drill            // structs are copied, not shared
drill.borrower = "Priya"
print(copy.borrower, drill.borrower)

if let note = drill.note {  // runs only if there is a note
    print(note)
} else {
    print("no note")
}
print(drill.note ?? "still no note")   // ?? supplies a fallback

let items = ["Tent", "Drill", "Stove"]
print(items.filter { $0.count == 5 }.sorted())   // $0 is each element
```

```text
Jordan Priya
no note
still no note
["Drill", "Stove"]
```

#### The Four Ideas That Matter Most

**Optionals.** A `String` always has text in it. A `String?` might be `nil`, meaning nothing. Swift makes you deal with the nothing before you use it: `if let`, `guard let` or `??`. The `!` operator says "trust me, it's there" and crashes the app when you're wrong. Treat every `!` as a small dare.

**Structs and classes.** A **struct** is a value: assign it and you get an independent copy, so nobody can change yours behind your back. A **class** is a shared object: two names, one thing. Use structs unless something really is one shared thing.

**Enums with cases that carry data.** An enum lists the only possibilities. Swift then makes every `switch` handle all of them, so adding a case shows you every place that needs a decision:

```swift
enum LoanStatus {
    case out
    case overdue(days: Int)
    case returned
}

func label(_ status: LoanStatus) -> String {
    switch status {
    case .out: "Out"
    case .overdue(let days): "Overdue by \(days) days"
    case .returned: "Returned"
    }
}
print(label(.overdue(days: 4)))   // Overdue by 4 days
```

**Closures.** A block of code in braces that you can hand to something else. `Button("Save") { save() }` hands the button some code to run later.

> [!NOTE]
> **Concurrency words you'll see:** `async` marks work that may take a while, `await` marks the spot where you wait for it, and `@MainActor` means "only on the main thread, where the screen lives." New Xcode projects put your code on the main actor by default, which is the right place for nearly everything in a small app.

> **Try It Yourself (10 mins):** Add a case `lost` to `LoanStatus` and run the file without changing `label`. What does the compiler say? Then make a `Loan` with a note and print it using `??`.

### 12. Views and Modifiers

A SwiftUI screen is made of **views**. A view is a small struct with one job: a `body` that says what it looks like. You build big views from little ones.

```swift
struct LoanRow: View {
    let item: String
    let borrower: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(item).font(.headline)
            Text(borrower).font(.subheadline)
        }
        .padding()
    }
}

#Preview {
    LoanRow(item: "Cordless drill", borrower: "Jordan")
}
```

`#Preview` draws the view in Xcode's canvas as you type, without running the app. Make several, one with long text, one empty, one in dark mode, and you'll catch half your layout bugs before breakfast.

#### Layout in Four Words

| Container | Arranges things |
|---|---|
| `VStack` | Top to bottom |
| `HStack` | Side by side |
| `ZStack` | On top of each other |
| `Grid`, `LazyVGrid` | In rows and columns |

`Spacer()` pushes things apart. `ScrollView` makes room. The conversation goes like this: a parent offers a size, the child picks its own size, and the parent places it. When a layout surprises you, ask who chose that size.

#### Order Matters

A **modifier** such as `.padding()` doesn't change a view. It wraps it in a new one. So these two are different:

```swift
Text("Hi").padding().background(.blue)   // color fills the padding too
Text("Hi").background(.blue).padding()   // color hugs the text, then space
```

Read modifiers top to bottom as "and then."

#### Split Early

When a `body` gets longer than a screen, pull a section out into its own `View` struct and pass it only the values it shows. That's tidier, and also faster: SwiftUI redraws the smallest view whose inputs changed, so a small view with few inputs gets left alone more often.

> **Try It Yourself (15 mins):** Build `LoanRow` in a new project with two previews: a normal one, and one where the item is "Extra-large inflatable paddleboard with pump and repair kit." Add `.dynamicTypeSize(.accessibility3)` to the second. What does the row do?

### 13. State: The One Idea to Get Right

In older toolkits you changed the screen by hand: find the label, set its text, remember to update the badge, forget the badge, ship the bug. In SwiftUI you change the **state**, and the screen is worked out from it again.

```mermaid
flowchart LR
    S["State: what's true"] -->|"body describes"| V["Screen: what you see"]
    V -->|"tap, type, swipe"| A["Action: your code"]
    A -->|"changes"| S
```

*Figure 5. The loop. You never edit the screen. You edit the truth, and the screen follows.*

So the question to ask about every piece of data is: **where does the truth live?** There should be exactly one place. Everyone else gets a copy to read, or permission to edit the original.

| You have | Use | Meaning |
|---|---|---|
| A small value only this view cares about | `@State private var` | "I own this" |
| A value a parent owns and this view edits | `@Binding var` | "I'm borrowing the original" |
| A value this view only shows | `let` | "Just tell me" |
| Shared data with some logic | an `@Observable` class | "Several screens watch this" |
| Something the system provides | `@Environment` | Color scheme, dismiss action, and so on |

Here are ownership and borrowing together. The `$` turns "the value" into "a way to edit the value":

```swift
struct VolumeScreen: View {
    @State private var volume = 0.5              // owns it

    var body: some View {
        VolumeSlider(volume: $volume)            // lends it
        Text(volume, format: .percent.precision(.fractionLength(0)))
    }
}

struct VolumeSlider: View {
    @Binding var volume: Double                  // edits the original

    var body: some View {
        Slider(value: $volume) { Text("Volume") }
    }
}
```

When data has rules of its own, give it a class marked `@Observable`. SwiftUI notes which properties each view reads and updates only those views:

```swift
@Observable
final class Stopwatch {
    private(set) var laps: [Double] = []
    var best: Double? { laps.min() }        // worked out, never stored

    func add(_ seconds: Double) { laps.append(seconds) }
}
```

Look at `best`. It would be easy to store it and update it in `add`. Then one day someone writes `removeLap` and forgets. **Don't store what you can work out.** Two copies of a fact are one bug waiting for a quiet Friday.

> [!TIP]
> **Reading older code?** You'll see `ObservableObject`, `@Published`, `@StateObject` and `@ObservedObject`. They do the same job in an older way. Use `@Observable` for new code.

> **Try It Yourself (15 mins):** Type in the lap counter from Section 4. Move the button into its own view, `AddLapButton`, that changes the count with a `@Binding`. Then add text that says "Nice!" once there are 10 laps, without adding any new `@State`.

### 14. Lists, Navigation and Forms

Most useful apps are three screens wearing a coat: a **list** of things, the **detail** of one, and a **form** to add or change one.

```swift
struct Trail: Identifiable, Hashable {
    let id: Int
    let name: String
    let miles: Double
}

struct TrailList: View {
    let trails = [
        Trail(id: 1, name: "Creek Loop", miles: 2.4),
        Trail(id: 2, name: "Ridge Path", miles: 6.1),
    ]

    var body: some View {
        NavigationStack {
            List(trails) { trail in
                NavigationLink(trail.name, value: trail)
            }
            .navigationTitle("Trails")
            .navigationDestination(for: Trail.self) { trail in
                Text("\(trail.miles, format: .number) miles")
                    .navigationTitle(trail.name)
            }
        }
    }
}
```

**`Identifiable`** means each thing has a stable `id`. SwiftUI uses it to know that this row is the same row as before, even after sorting. Never use the position in the array as the id: delete row 2, and row 3 becomes "row 2" and inherits its half-typed text. Never make a new `UUID()` inside `body`, either, or every redraw looks like a brand-new list.

**`NavigationStack`** is the push-and-go-back pile. **`NavigationSplitView`** is the side-by-side version from Section 10. **`TabView`** is for two to five separate areas. Lendling has one area, so it has no tabs. An app doesn't owe anyone a tab bar.

**Sheets** slide up for a short task with a clear end, such as a form with Cancel and Save:

```swift
.sheet(isPresented: $isAdding) {
    LoanFormView()
}
```

**`Form`** lays out text fields, toggles, pickers and date pickers in the platform's style. Two habits make forms pleasant:

- **Edit a draft, not the real thing.** Copy the values into a draft struct, let people change that, and write it back on Save. Then Cancel needs no code at all.
- **Explain problems in words, near the button, after they press it.** A grayed-out Save button with no reason is a riddle.

> **Try It Yourself (20 mins):** Extend `TrailList` with a plus button that opens a sheet with a form for a new trail: a name and a miles field. Save should do nothing except explain itself if the name is empty.

### 15. Saving Data on the Device

If an app forgets something once, people stop trusting it. Here's what to use for what:

| You're saving | Use | Not for |
|---|---|---|
| A few small preferences | `UserDefaults`, or `@AppStorage` in a view | Lists of things, secrets |
| Documents, exports, one small collection | A file, as JSON (`Codable`) | Thousands of records you search |
| Many records you sort, filter and link | **SwiftData** (or SQLite) | A single setting |
| Passwords and sign-in tokens | The **Keychain** (Section 30) | Everything else |

**SwiftData** is Apple's storage framework. Mark a class with `@Model` and it can be saved; put `@Query` in a view and it gets a live list that redraws when the data changes.

```swift
@Model
final class Loan {
    var item: String
    var borrower: String
    var dueKey: Int?

    init(item: String, borrower: String) {
        self.item = item
        self.borrower = borrower
    }
}

struct LoanCount: View {
    @Query private var loans: [Loan]
    var body: some View { Text("\(loans.count) loans") }
}
```

On Android, the equivalent is **Room**, which sits on SQLite.

#### Four Rules That Prevent Tears

1. **Save at a moment you choose, and check that it worked.** SwiftData saves by itself now and then, but calling `try context.save()` after a change means you find out right away if it failed.
2. **Plan for version two of your data.** Real people will have version one on their phones when you add a field. New optional fields, or fields with a default value, usually migrate by themselves. Renames and splits need a migration plan. Before every release, install the *old* version, add data, then install the new one on top.
3. **Give people a way out.** An export to a plain format such as CSV costs you an hour and says "this is yours."
4. **Know what gets backed up.** Files in Documents and Application Support are included in device backups. Files in Caches aren't, and the system may delete them when space is short, so keep only things you can fetch again there.

*(Tables, keys and queries are the Pro Enough Guide to Creating & Managing Databases' whole subject. The ideas carry over directly.)*

> **Try It Yourself (10 mins):** Where would you store each of these, and why? (a) whether sound is on, (b) 3,000 recipes, (c) a sign-in token, (d) a downloaded map picture you can fetch again, (e) a drawing the person made.

### 16. Talking to the Internet

A phone's connection isn't like a server's. It drops in elevators, crawls on trains, and says "connected" to hotel Wi-Fi that answers every question with a login page. Write network code expecting trouble and you'll be right often.

The basic call is short. `await` marks the pause; meanwhile the screen stays alive:

```swift
let (data, response) = try await URLSession.shared.data(from: url)
let item = try JSONDecoder().decode(ItemInfo.self, from: data)
```

It's also not finished, because it treats every kind of failure the same. The guide's `code/Networking` package is a small client that looks up a product name by barcode, the kind of thing a later version of Lendling might want. First, name what can go wrong:

```swift
public enum LookupError: Error, Equatable {
    case notFound            // the server answered: no such item
    case offline             // no usable connection
    case server(status: Int) // the server is having a bad day
    case badData             // it answered, but not with what we expected
}
```

Then turn the messy outside world into that tidy list, in one place:

```swift
private func fetch(_ request: URLRequest) async throws -> ItemInfo {
    let data: Data
    let response: URLResponse
    do {
        (data, response) = try await session.data(for: request)
    } catch let error as URLError where error.code != .cancelled {
        throw LookupError.offline
    }
    guard let http = response as? HTTPURLResponse else { throw LookupError.badData }
    switch http.statusCode {
    case 200:
        do { return try JSONDecoder().decode(ItemInfo.self, from: data) }
        catch { throw LookupError.badData }
    case 404: throw LookupError.notFound
    case 500...599: throw LookupError.server(status: http.statusCode)
    default: throw LookupError.badData
    }
}
```

(Calling every connection failure "offline" is a simplification. A timeout or a bad certificate lands there too.)

#### Retry, Carefully

A server error often clears up in a second, so trying again is kind, within limits:

- **Only repeat things that are safe to repeat.** Reading is. "Charge my card" isn't, unless the server can recognize a duplicate.
- **Wait longer each time.** A thousand phones retrying instantly will flatten a server that was just getting up.
- **Give up.** Three tries, then tell the person.
- **Don't retry "not found."** It'll still not be found.

#### Testing Without a Network

The package's tests swap the network for a stub that plays back scripted answers, so they can check a 503 followed by a success, a web page where JSON should be, and airplane mode, in a few milliseconds:

```text
✔ Test decodesAGoodAnswer() passed after 0.006 seconds.
✔ Test retriesAServerErrorThenSucceeds() passed after 0.005 seconds.
✔ Test givesUpAfterThreeTries() passed after 0.005 seconds.
✔ Test doesNotRetryNotFound() passed after 0.001 seconds.
✔ Test surprisesAreBadData() passed after 0.001 seconds.
✔ Test offlineFallsBackToTheCache() passed after 0.001 seconds.
```

> [!IMPORTANT]
> **Use HTTPS for everything.** iOS blocks plain HTTP by default through **App Transport Security**. If a tutorial tells you to switch that off, find a better tutorial.

> **Try It Yourself (15 mins):** In `code/Networking`, run `swift test`. Then write a test for a server that answers 401 (not signed in). What does the client report today, and what would you rather it reported?

### 17. Loading, Errors and Being Offline

Every screen that waits for something has at least four states: waiting, got it, got nothing, and failed. Beginners design one of them.

An enum makes the states impossible to mix up. You can't be loading *and* failed, because it's one value:

```swift
enum Loading<Value> {
    case loading
    case loaded(Value)
    case failed(LocalizedStringResource)
}

struct ForecastView: View {
    let fetch: () async throws -> String
    @State private var state = Loading<String>.loading

    var body: some View {
        Group {
            switch state {
            case .loading:
                ProgressView("Getting the forecast")
            case .loaded(let text):
                Text(text)
            case .failed(let why):
                ContentUnavailableView {
                    Label("No forecast", systemImage: "wifi.slash")
                } description: {
                    Text(why)
                } actions: {
                    Button("Try again") { Task { await load() } }
                }
            }
        }
        .task { await load() }   // cancelled for you when the view goes away
    }

    private func load() async {
        state = .loading
        do {
            state = .loaded(try await fetch())
        } catch is CancellationError {
            // The person left. Say nothing.
        } catch {
            state = .failed("Check your connection and try again.")
        }
    }
}
```

#### A Good Error Message

It says what happened, what that means for their stuff, and what to do next, in words they'd use.

| Instead of | Write |
|---|---|
| "Error 500" | "The server is having trouble. Your draft is saved. Try again in a minute." |
| "Invalid input" | "The return date is before the day you lent it." |
| "Something went wrong" | "That didn't save. Nothing was changed. Check that your phone has free space, then try again." |

Log the technical detail for yourself. Don't make the person carry it.

#### Three Levels of Offline

1. **Say so.** Explain that it needs a connection and offer a retry. That's the minimum.
2. **Show the last good copy,** and say how old it is. This covers most apps that read things.
3. **Work fully offline and sync later.** Now two devices can disagree, and you need rules for who wins. It's a real project. Don't stumble into it.

Or do what Lendling does: keep everything on the phone, and there's no offline to handle. **The easiest server to run is the one you don't have.**

> **Try It Yourself (10 mins):** Rewrite these for a normal person: "Request timed out (-1001)", "Validation failed: field email", "Unauthorized".

### 18. Permissions and Notifications

A permission prompt is a small job interview. The app says what it wants, and the person, who's busy, decides whether to trust it. On iPhone you usually get to ask **once**. After a "Don't Allow," your code can't show the prompt again; the person has to go to Settings.

So timing is everything.

```mermaid
flowchart TD
    A["Person taps 'Remind me'"] --> B["System prompt appears"]
    B -->|Allow| C["Schedule the reminder"]
    B -->|"Don't Allow"| D["Turn the switch back off"]
    D --> E["Explain, with a button to Settings"]
    C --> F["Everything else works"]
    E --> F
```

*Figure 6. Ask at the moment the reason is obvious, and carry on politely if the answer is no.*

- **Never at launch.** Nobody knows you yet.
- **Ask when they use the thing.** The switch says "Remind me the day before," they tap it, the prompt appears. No explanation needed.
- **Write a real purpose string.** For the camera, microphone, location, photos and so on, iOS shows a sentence you put in the app's `Info.plist`. "Needs camera access" tells them nothing. "Takes a photo of the item so you remember its condition" does. A missing string crashes the app and gets it rejected.
- **Often you don't need permission at all.** The system **photo picker** hands you just the picture someone chose, with no prompt. The contact picker and location button work in the same spirit.
- **Still work when the answer is no.** Apple's rules require it, and so does decency.

#### Local or Push?

A **local notification** is scheduled by the app on the phone itself. It needs no server and works offline. A **push notification** comes from your server through Apple or Google, and it's for news the phone can't know, such as a message from someone else. Reminders are local.

```swift
let content = UNMutableNotificationContent()
content.title = "Cordless drill is due back"
content.sound = .default

var when = DateComponents()
when.year = 2027; when.month = 1; when.day = 4; when.hour = 9
let trigger = UNCalendarNotificationTrigger(dateMatching: when, repeats: false)

try await UNUserNotificationCenter.current().add(
    UNNotificationRequest(identifier: loan.id.uuidString,
                          content: content, trigger: trigger))
```

Two details worth stealing. The identifier is the loan's own id, so scheduling again *replaces* the old reminder. And the date parts have no time zone, so 9 a.m. means 9 a.m. wherever the phone wakes up. iOS keeps at most 64 pending local notifications per app, so an app with hundreds of reminders has to schedule the soonest ones and top up later.

Send only what the person asked for. "We miss you!" is how apps get deleted.

> **Try It Yourself (10 mins):** Write purpose strings for (a) a birdwatching app that wants the microphone, (b) a parking app that wants location, (c) a plant app that wants the camera. Each one should say what the person gets.

### 19. Architecture Without the Ceremony

**Architecture** is deciding where code goes, so you can find it later and change one part without breaking three. The internet will offer you a dozen named patterns, some of which need five files to show a button. For a small app you need three rules.

1. **Rules go in plain code.** Anything with an *if* in it that you'd explain in English ("overdue means...") belongs in a function or struct that knows nothing about screens, databases or notifications. That's the code you can test in a millisecond.
2. **Changes go through one door.** Views read data freely, but every *change* goes through one type, so saving and its side effects can't get out of step.
3. **The outside world goes behind a protocol.** Clocks, networks and notifications are awkward in tests. Describe what you need as a **protocol**, use the real one in the app and a fake one in tests.

```mermaid
flowchart TD
    V["Views: list, detail, form"] -->|"ask for a change"| B["LoanBook: the one door"]
    B --> R["Plain rules: LoanStatus, ReminderPlan, CalendarDay"]
    B --> D["SwiftData store"]
    B --> P["ReminderScheduling (protocol)"]
    P --> N["Real notifications"]
    P --> F["A spy, in tests"]
    D -->|"@Query, read only"| V
```

*Figure 7. Lendling's whole architecture. Reading is direct; writing has one door.*

That's not a pattern with a famous name. It's just tidy. Add more structure when you feel a specific pain, not because a diagram looked impressive.

Two smells to watch for. A view that talks to the network, the database and the clock can't be tested or previewed. And a file called `Utilities` or `Manager` that keeps growing is usually three things that haven't been introduced to each other.

> **Try It Yourself (10 mins):** Sort these into *plain rule*, *the one door*, *outside world* or *view*: (a) "a trial lasts 14 days", (b) reading the current time, (c) saving a new recipe, (d) showing a red badge, (e) working out a tip, (f) sending a photo to a server.

## Part 4: One App, Start to Finish: Lendling

This part follows one small app from a sentence to a store-ready checklist. The people are made up. The code is real: open `code/Lendling/Lendling.xcodeproj` and read along. The listings here are shortened where they repeat themselves; the project has every line.

### 20. The Idea, the Rivals and the One-Page Spec

Priya lends things. A drill to Jordan, a tent to Alex, a step ladder to somebody in September. She doesn't mind. She'd just like to know where the ladder is. Asking around, she finds that everyone she knows has the same shrug and the same missing casserole dish.

**The idea in one sentence:** *remember what I lent, who has it, and when it's due back.*

#### Checking the Shelf

The store searches from Section 2 found real rivals. In December 2026, the US App Store had at least three apps close to this idea: **Akikoi**, **WHOhasit** and **Borrowly**. That stings for a minute. Then it's useful:

- The need is real. Other people thought so enough to build it.
- "First app to do this" is off the list of things we can say.
- We need a reason to exist. Priya's friends give her one: they don't want an account, or their friends' names on somebody's server. So: **no account, nothing leaves the phone, works with big text and without color.**

Is that enough to beat the others? Honestly, nobody knows. As a business plan it's thin. As a first app it's nearly perfect: small, useful to its maker, and with all the interesting problems (dates, storage, reminders, privacy) in miniature.

#### The Name

"Lendling" had no exact match in a store search. That's the *start* of a name check, not the end. Before you print it on anything, also search the web, the domain and the trademark database. *(The Pro Enough Guide to Starting a Small Business covers trademark searches.)*

#### The Spec

```text
APP           Lendling: remember what you lent and who has it.
WHO           Someone who lends things to friends and forgets.
THE JOB       See what's out, who has it, and what's overdue, in 5 seconds.
MUST          1. Add a loan: item, person, optional return date
              2. A list of what's out, most urgent first
              3. Mark it returned
              4. A reminder the day before it's due, if asked
              5. Export everything
NOT NOW       See the table below.
DATA          On this phone only. No account, no server, no analytics.
DONE WHEN     A stranger adds a loan and marks it returned, with no help.
```

| Cut | Why |
|---|---|
| Photos of items | Handy, but it adds storage, export and permission questions. First in line for 1.1 |
| Sync with iCloud | Two devices that can disagree. Only if people ask |
| "Nudge" messages to the borrower | Sending things to other people is a different, riskier app |
| Barcode lookup | Needs a server and a product database to save typing one word |
| Borrowed items (the other direction) | Doubles every label and screen |
| Categories, tags, statistics | Nobody mentioned them |
| Languages other than English | The code is ready for it; the translations aren't |

> **Try It Yourself (15 mins):** Priya's friend says, "It should also track money people owe me." Write the reply, in two sentences, that keeps the friend and rejects the feature.

### 21. The Model: A Due Date Isn't a `Date`

Start with the data, because screens are easy to change and data isn't. A loan needs an item, a borrower, a note, the day it was lent, maybe a day it's due, and maybe a day it came back. Three of those are days, and days are where the trap is.

Swift has a type called `Date`. It isn't a date. It's an **instant**: one moment, the same everywhere in the universe, with no opinion about what day it is. "Due December 24" isn't an instant. It's a square on a calendar.

![Two timelines, New York above and Tokyo below. A single vertical line marks one instant: 8 p.m. on December 24 in New York and 10 a.m. on December 25 in Tokyo.](figures/timezones.svg)

*Figure 8. Same instant, different day. Store an instant and your due date can move when your user does.*

If Lendling stored "December 24" as an instant, someone flying from New York to Tokyo could open the app and see December 25. So it gets its own small type, which has no time and no time zone because it isn't about time:

```swift
nonisolated struct CalendarDay: Hashable, Comparable, Codable, Sendable {
    let year: Int
    let month: Int
    let day: Int

    /// 20261224 for December 24, 2026. Sorts correctly and stores as an Int.
    var key: Int { year * 10_000 + month * 100 + day }
}
```

The `key` is a plain old trick: as numbers, those sort in calendar order, so the database can sort by due date without knowing anything about calendars. (`nonisolated` says this type isn't tied to the main thread. It's just data.)

Counting days between two of them goes through Apple's `Calendar`, never through division by 86,400. Where clocks change, one day a year is 23 hours long and another is 25.

#### Status Is Worked Out, Not Stored

Is a loan overdue? That depends on today, and today keeps changing. So it's never saved. It's computed:

```swift
init(due: CalendarDay?, returned: CalendarDay?, today: CalendarDay) {
    if returned != nil {
        self = .returned
        return
    }
    guard let due else {
        self = .out
        return
    }
    let days = today.days(until: due)
    if days < 0 {
        self = .overdue(days: -days)
    } else if days <= Self.soonWindow {
        self = .dueSoon(days: days)
    } else {
        self = .dueLater(days: days)
    }
}
```

Notice that `today` is passed in. This code never asks what time it is, so a test can stand on any day it likes.

Each status also supplies its own words and its own symbol, together, in one place. That's how the "never color alone" rule from Section 8 gets enforced: there's no way to show a status *without* its words.

> **Try It Yourself (10 mins):** For each, say whether it's an instant or a calendar day: (a) a birthday, (b) when a photo was taken, (c) a rent due date, (d) a video call with someone abroad, (e) a public holiday.

### 22. Three Screens

![Three hand-drawn wireframes. One: a list titled Lendling with rows for a cordless drill marked overdue with a triangle, a camping stove, a rain jacket and a board game. Two: details of the drill with a Mark as returned button. Three: a form with item, person, dates, a reminder switch and a note.](figures/lendling_wireframes.svg)

*Figure 9. The whole app. These boxes were drawn from the finished screens, so the layout is real but the styling isn't.*

**The list** answers "what's out?" It has two sections, Out and Returned, with the most urgent loan on top. Sorting and searching live in a plain struct, `LoanSections`, not in the view.

**The row** stacks its text, because side-by-side text fights over space when someone uses a large size:

```swift
VStack(alignment: .leading, spacing: 4) {
    Text(loan.item)
        .font(.headline)
    Text(loan.borrower)
        .font(.subheadline)
    StatusBadge(status: loan.status(on: today))
}
.accessibilityElement(children: .combine)
```

With VoiceOver, that last line turns three stops into one: "Cordless drill, Jordan, Overdue by 4 days."

**The form** edits a `LoanDraft`, not the loan, so Cancel is free. The draft can list its own problems, and the form shows them after the first try at saving:

```swift
var problems: [Problem] {
    var found: [Problem] = []
    if trimmedItem.isEmpty { found.append(.missingItem) }
    if trimmedBorrower.isEmpty { found.append(.missingBorrower) }
    if let due, due < lent { found.append(.dueBeforeLent) }
    return found
}
```

**The empty list** gets a sentence and a button: "Nothing is out. Lend something? Add it here so you remember who has it."

**Midnight** gets a line too. If the app sits open overnight, "Due tomorrow" becomes a lie. So the main view checks the date again whenever the app comes forward and whenever the system announces that the day has changed.

> **Try It Yourself (10 mins):** Run the app and read each screen aloud as VoiceOver would. Then find one word in the interface you'd change, and say why.

### 23. The One Door: Saving and Reminders

Consider what has to happen when a drill comes home. The loan gets a returned date. It's saved. And its reminder is canceled, or Priya's phone will nag her tomorrow about a drill that's hanging in her garage.

If the button does those three things, then sooner or later another button will do two of them. So all changes go through one class:

```swift
final class LoanBook {
    func markReturned(_ loan: Loan) throws {
        loan.returnedKey = CalendarDay(now()).key
        try save()
        updateReminder(for: loan)
    }

    private func save() throws {
        do {
            try context.save()
        } catch {
            context.rollback()
            throw error
        }
    }

    private func updateReminder(for loan: Loan) {
        reminders.cancel(id: loan.id)
        guard loan.wantsReminder, loan.returnedKey == nil, let due = loan.due,
              let plan = ReminderPlan(due: due, now: now()) else { return }
        reminders.schedule(id: loan.id, item: loan.item,
                           borrower: loan.borrower, plan: plan)
    }
}
```

Three decisions in there are worth copying:

- **Save first, then touch the outside world.** If saving fails, the reminder stays as it was, matching the data.
- **If saving fails, roll back,** so the screen doesn't show a change that never happened. Then the error goes up to the view, which tells the person.
- **`updateReminder` starts by canceling.** It doesn't try to work out what changed. It removes the old reminder and works out the right answer from scratch. Slightly wasteful, very hard to get wrong.

#### When Should It Remind You?

"The day before, at 9 a.m." sounds complete until someone lends a book at noon that's due tomorrow. The rule lives in `ReminderPlan`: 9 a.m. the day before if that's still ahead, otherwise 9 a.m. on the day, otherwise no reminder. It returns a plan. It doesn't schedule anything, so it can be tested without a phone.

Permission is asked when the person flips "Remind me the day before," never at launch. If they decline, the switch turns itself back off and a line appears with a button to Settings.

> **Try It Yourself (10 mins):** It's 10 a.m. on December 23. What does `ReminderPlan` do for a loan due (a) December 23, (b) December 24, (c) December 26? Check yourself against `ReminderPlanTests.swift`.

### 24. Tests That Earn Their Keep

Automated tests are how you change code in March without breaking what worked in December. For a small app, aim them at three places: rules with edges, the one door, and the path everybody walks.

Swift's modern framework is **Swift Testing**. One test can run over a table of cases:

```swift
@Test(arguments: [
    (-4, LoanStatus.overdue(days: 4)),
    (-1, .overdue(days: 1)),
    (0, .dueSoon(days: 0)),
    (3, .dueSoon(days: 3)),
    (4, .dueLater(days: 4)),
])
func dueDateDecidesStatus(offset: Int, expected: LoanStatus) {
    let status = LoanStatus(due: today.adding(days: offset), returned: nil, today: today)
    #expect(status == expected)
}
```

Look at the cases: yesterday, today, and both sides of the three-day line. Bugs live at edges, so tests should too.

For the one door, a **spy** stands in for notifications and writes down what it was asked to do. The database is real but kept in memory, so every test starts clean:

```swift
@Test func returningALoanCancelsItsReminder() throws {
    let loan = try book.add(draft(due: 5, remind: true))
    #expect(spy.scheduled[loan.id]?.day == today.adding(days: 4))
    try book.markReturned(loan)
    #expect(spy.scheduled.isEmpty)
    #expect(loan.returned == today)
}
```

And one **UI test** launches the app and drives it like a person: tries to save an empty form, reads the complaint, adds a bike pump, marks it returned. UI tests are slow and a bit fragile, so have a few for the paths that matter, not one per button.

```bash
cd code/Lendling
xcodebuild test -project Lendling.xcodeproj -scheme Lendling \
  -destination 'platform=iOS Simulator,name=iPhone 17' CODE_SIGNING_ALLOWED=NO
```

```text
✔ Test run with 19 tests in 4 suites passed after 0.050 seconds.
```

Nineteen tests in about a twentieth of a second. That's why the rules live in plain code. Each UI test in the same run took somewhere between 8 and 20 seconds on its own.

#### What These Tests Don't Cover

They don't prove a notification appears. In a separate one-time check on a simulator, the app asked for permission, was allowed, and left a pending notification set for 9 a.m. on January 4 for a loan due January 5. Nobody waited for January. They also can't tell you whether the app is pleasant. For that you need a person (Section 35).

> **Try It Yourself (15 mins):** Break something on purpose: in `LoanStatus`, change `days <= Self.soonWindow` to `<`. Run the tests. Which case fails? Then delete the `reminders.cancel` line from `LoanBook.delete` and see who notices.

### 25. The Accessibility Audit Finds Something

Xcode can run an accessibility check inside a UI test:

```swift
try app.performAccessibilityAudit()
```

Lendling was built with all of Part 2 in mind. The first run failed anyway:

```text
error: testListPassesTheAccessibilityAudit : Contrast nearly passed
```

The report didn't say which element. The suspects were the little gray "Out" and "Returned" headings, whose light gray is the system's own default for list headers. The obvious fix was `.foregroundStyle(.primary)`. It changed nothing. Inside a header, `.primary` means "the main shade *of this header's color*," which was still gray. `Color.primary` means the real thing, and the audit passed.

Two lessons. **Defaults are good, not perfect.** And **look at the screen after a fix.** The code said "primary," and the screen said gray.

#### Then It Found Something That Wasn't There

On the iPad and iPhone Duo simulators, the same test failed with "Text clipped," a warning that text *may* be cut off at larger sizes. So the text size went up to the largest setting, and the screen got looked at. Everything wrapped. Nothing was cut.

The audit is a smoke detector. It's excellent at noticing and has no idea whether you're making toast. The test now leaves out that one check, with a comment that says why and what to do instead:

```swift
// "Text clipped" is a guess about bigger text, and it guessed wrong on
// iPad and iPhone Duo. That one is checked by eye at the largest size.
try app.performAccessibilityAudit(for: .all.subtracting(.textClipped))
```

An exception with a reason is engineering. An exception without one is a bug with good manners. And a passing audit isn't proof of an accessible app: it can't tell whether your labels make sense. Only listening can.

> **Try It Yourself (20 mins):** The audit covers only the list. Add a test that opens "Cordless drill" and audits the detail screen. What does it report? Pick one finding and decide: real problem or toast?

### 26. Unfolding It, and Building for Release

Lendling uses `NavigationSplitView` and no device checks. On a simulated iPhone Duo, that was enough. Closed, it shows the list, with the system moving the toolbar buttons to the side by itself. Opened, it shows the list and the detail side by side. On an iPad mini, the same.

That was the reward for things we *didn't* do: no fixed widths, no "if iPad," no custom toolbar. What still deserves a human look is the half-open pose, where the fold itself takes up space, and a real device in real hands. Neither was tried for this guide.

#### The Release Build

Until now, every build was **Debug**: quick to compile, slow to run, full of extra checks. The store gets a **Release** build, which is optimized and occasionally behaves differently. Make one early, not on launch day. The package for the store is called an **archive**:

```bash
xcodebuild archive -project Lendling.xcodeproj -scheme Lendling \
  -destination 'generic/platform=iOS' -archivePath build/Lendling.xcarchive \
  CODE_SIGNING_ALLOWED=NO
```

This one is unsigned, so it proves the code compiles for a real iPhone and lets us look inside, but it can't be installed or uploaded. You'd normally use **Product > Archive** in Xcode with signing on. Things to check inside:

- The **privacy manifest**, `PrivacyInfo.xcprivacy`, made it into the app.
- `Info.plist` has a **launch screen** entry. Uploads built with the iOS 27 SDK are rejected without one.
- `ITSAppUsesNonExemptEncryption` is set, so you aren't asked the encryption question on every upload. Lendling uses no encryption of its own, so it's `NO`. Read Apple's export compliance page before you answer for yours.
- The version and build number are what you meant.

> **Try It Yourself (10 mins):** Build the archive, then list what's in `build/Lendling.xcarchive/Products/Applications/Lendling.app`. How big is the app? Find the privacy manifest and read it with `plutil -p`.

### 27. The Store-Ready Checklist

This is where the guide's Lendling stops, on purpose: nothing was submitted. But here's what stands between it and a store page. Steps marked "account" need a paid membership and come from Apple's current documentation.

| Item | Lendling's answer | Done? |
|---|---|---|
| Bundle ID that's really yours | `com.example.lendling` is a placeholder; use your own reversed domain | To do |
| Icon, 1024 x 1024, no transparency | Drawn by `code/make_icon.py` | Yes |
| Privacy policy at a public address, and linked inside the app | The link is in About; the page must exist | To do |
| Support page with a way to reach you | Same | To do |
| Runs on a real phone, including an old one | Not yet | To do |
| Largest text, VoiceOver, dark mode, grayscale | Large text and dark mode seen in the simulator; VoiceOver needs ears | Partly |
| Release build made and tried | Made, not run on a device | Partly |
| Name, subtitle, description, keywords (Section 36) | Below | Draft |
| Screenshots, with made-up people | `SampleData.swift` fills the app | To do |
| Age rating questions | Likely 4+: nothing here triggers a higher one | To do |
| App Privacy answers | "Data Not Collected," because nothing leaves the phone | To do |
| Price and countries | Free | To do |
| EU trader status | Must be answered (Section 36) | To do |
| Account: App ID, app record, signed upload | Not done here | To do |
| Account: TestFlight with at least five people | Not done here | To do |
| Review notes | Below | Draft |

A draft listing:

```text
Name       Lendling                                            (8 of 30)
Subtitle   Know who has your drill                             (23 of 30)
Keywords   lend,borrow,loan,return,tools,reminder,friends,items,stuff
Promo      Lent something? Lendling remembers who has it and reminds
           you before it's due. No account. Nothing leaves your phone.
```

And review notes, which many people leave blank and shouldn't:

```text
Lendling keeps a private list of things the user has lent to friends.
There is no account and no server, so no login is needed.
To see it working: tap +, enter an item and a name, turn on "Has a return
date", then "Remind me the day before". The notification prompt appears then.
All data stays on the device. Export is under the info button, top left.
```

> **Try It Yourself (20 mins):** Write the name, subtitle, first two lines of the description and review notes for your own app. Count the characters. Read the subtitle to someone and ask what the app does.

## Part 5: Making It Solid

### 28. Debugging and Crash Logs

Debugging isn't staring at code until it confesses. It's a small experiment: make it happen again, guess why, check the guess, change one thing.

1. **Reproduce it.** Write down the exact steps. A bug you can trigger at will is half fixed.
2. **Shrink it.** Remove steps until only the needed ones are left.
3. **Guess out loud.** "I think the draft is nil here." Now it's testable.
4. **Look instead of wondering.** Set a breakpoint and read the real values.
5. **Fix it, then write the test** that would have caught it.

#### The Tools in the Box

| Tool | Good for |
|---|---|
| **Breakpoint** (click a line number) | Stopping time and looking around |
| `po something` in the debug console | Printing any value while stopped |
| `Logger` from `OSLog` | Notes to yourself that survive, by category |
| `Self._printChanges()` in a `body` | Why did this view redraw? |
| **Memory graph** and **Instruments** | Leaks, slow code (Section 29) |
| `git bisect` | It worked last week, and nobody knows what changed |

```swift
import OSLog

let log = Logger(subsystem: "com.example.lendling", category: "reminders")
log.info("Scheduled a reminder for \(plan.day.iso)")
log.error("Save failed: \(error.localizedDescription, privacy: .public)")
```

The unified log hides text values from outsiders by default; `privacy: .public` opts one in. Never opt in a name, an address or a token.

#### Reading a Crash Report

When your app crashes on someone else's phone, you get a report: in Xcode's **Organizer** for Apple platforms, in **Android vitals** for Play. It looks like a wall. You need three bricks:

- **The exception type** says how it died. `EXC_BREAKPOINT` in a Swift app usually means a broken promise: a `!` on nil, or an index past the end of an array. `EXC_BAD_ACCESS` means touching memory that wasn't yours. A **watchdog** termination means the main thread froze too long.
- **The crashed thread** is the one that matters. Ignore the others at first.
- **The first line with your app's name on it,** reading from the top. That's your crime scene.

If you see hexadecimal numbers where function names should be, the report isn't **symbolicated**. The names live in a **dSYM** file made with each release build. Keep the archives you ship, and upload symbols when you're asked to.

People who agree to share analytics with developers send these automatically, so the reports are a sample, not a census. No reports doesn't mean no crashes.

> **Try It Yourself (15 mins):** In a throwaway project, make a button that runs `let a = [1, 2]; print(a[5])`. Run it, press the button, and find the exception type and the line. Then set a breakpoint on that line and print `a.count` with `po` before it dies.

### 29. Performance and Battery

People don't say "your main thread is blocked." They say "it's janky" and delete the app. Speed is a feature, and on a phone so is battery.

#### The Budget

A screen that refreshes 60 times a second gives you about **16.7 milliseconds** for each frame. At 120 times a second it's about **8.3**. If your work on the main thread runs longer, a frame gets skipped and scrolling stutters. So the main thread is for the interface, and slow work goes elsewhere.

#### Measure, Then Change

Guessing at performance is a hobby. Measuring is a method. **Instruments** comes with Xcode (**Product > Profile**). Start with these:

- **Time Profiler:** where did the time go?
- **SwiftUI:** which views updated, how often, and why?
- **Allocations** and **Leaks:** what's piling up?

Profile a **Release** build on a **real, older phone**. The simulator borrows your Mac's processor, so it flatters you shamelessly.

#### The Usual Suspects

| Symptom | Often it's | Try |
|---|---|---|
| Slow launch | Doing everything at startup | Load what the first screen needs, and the rest later |
| Stuttering list | Full-size photos in tiny rows | Make thumbnails, once, away from the main thread |
| Whole screen redraws | One giant view, or one giant piece of state | Split views; pass each only what it shows |
| Memory climbs forever | An image cache with no limit, or two objects holding each other | Cap the cache; look in the memory graph |
| Hot phone, flat battery | Constant location, polling a server, endless animation | Ask less often; let the system batch it |
| Big download | Unused assets, huge images, heavy packages | Check the size before and after adding a package |

Google puts numbers on this. As of December 2026, Play treats an app as badly behaved, and may show it to fewer people, when **1.09%** or more of daily users see a crash or **0.47%** or more see it freeze (an **ANR**, "application not responding").

> [!NOTE]
> **Don't optimize what nobody can feel.** Lendling sorts its list in memory every time the view redraws. With 50 loans, that's nothing. With 50,000 it would need the database to do the sorting. Priya doesn't own 50,000 things. Write it simply, measure, and change it when the number says so.

> **Try It Yourself (15 mins):** Profile any app you've built with Time Profiler while you scroll. Which of *your* functions is highest on the list? If none are, congratulations: you're done optimizing.

### 30. Security and Secrets

Start with a cheerful assumption: **anything inside your app can be read by anyone who wants to.** An app is a file on a stranger's device. People open them up with free tools all the time.

#### No Secrets in the App

An API key in your source code isn't hidden. Splitting it in half and gluing it together at run time isn't hiding it either. If a key can spend your money or read other people's data, it can't ship inside the app. Put a small server in between:

```mermaid
flowchart LR
    A["App: signs in as one person"] --> B["Your server: checks who, limits how often"]
    B -->|"key lives here"| C["Paid service"]
```

*Figure 10. The app proves who's using it. Only your server ever holds the key.*

Apple and Google both have ways for a server to check that a request came from a genuine copy of your app: **App Attest** and **Play Integrity**. They raise the cost of abuse. They don't replace limits on how much each person can use.

Some keys are *meant* to be public, such as certain map keys. Those get restricted, in the provider's settings, to your bundle ID and a spending cap.

#### The Keychain

The **Keychain** is encrypted storage for small secrets on Apple devices. Android's counterpart for keys is the **Keystore**. Use it for sign-in tokens, never `UserDefaults`, which is a readable file.

```swift
static func save(_ token: String, account: String) throws {
    SecItemDelete(query(account) as CFDictionary)
    var item = query(account)
    item[kSecValueData] = Data(token.utf8)
    // Readable after the first unlock, and never restored to another device.
    item[kSecAttrAccessible] = kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly
    let status = SecItemAdd(item as CFDictionary, nil)
    guard status == errSecSuccess else { throw KeychainError(status: status) }
}
```

The whole helper is in `code/Snippets`. It compiles, but it wasn't run for this guide. One surprise to know about: Keychain items can outlive the app. Delete the app, reinstall it, and an old token may still be there.

#### The Rest of the Short List

- **Don't build your own login** if you can avoid it. Sign in with Apple, a **passkey**, or a well-known provider beats a homemade password table.
- **Check on the server.** Hiding a button in the app isn't access control.
- **Treat everything that comes in as hostile:** links that open your app, files, pasted text, server replies.
- **Question every package.** Each dependency is a stranger with a key to your app. Have few, keep them updated, and know why each is there.
- **Never commit secrets to Git,** not even for a minute. If you do, replace the key first and clean up second.

*(The Pro Enough Guide to DevSecOps covers secrets, dependencies and pipelines in depth.)*

> **Try It Yourself (10 mins):** Your app shows AI-written gift ideas using a paid API. A friend suggests putting the key in a settings file "because users never look there." Explain in three sentences what could happen, and draw the version that's safe.

### 31. Privacy: Collect Less, Promise Less

The best privacy work is subtraction. Data you never collected can't leak, can't be demanded by a lawyer, and doesn't need a form. For every piece of personal data, ask: what do we need this for, *today*?

#### The Paperwork

| Thing | What it is | Where |
|---|---|---|
| **Privacy policy** | Plain statement of what you collect, why, who gets it, how to delete it | Public web page, linked in the store and inside the app |
| **App Privacy details** | The "nutrition label" on the App Store | Questions in App Store Connect |
| **Data safety** | Google's version | Form in Play Console |
| **Privacy manifest** | `PrivacyInfo.xcprivacy`, a file saying what your app and packages do | In the app |
| **Purpose strings** | The sentence in each permission prompt | `Info.plist` |

For its label, Apple counts data as **collected** when it leaves the device and you or a partner can keep it longer than it takes to answer the request. Data that never leaves the phone isn't collected. That's why Lendling can say "Data Not Collected."

**You answer for your packages too.** If an analytics or ads kit you added sends data, that's your label, your policy and your problem. Read what each one says it does before you add it.

The **manifest** also has to give a reason for using certain system features that could be used to fingerprint a phone, such as `UserDefaults` and file dates. Pick from Apple's list of approved reasons. Lendling calls none of those directly, so its list is empty. If an upload ever complains, the email names the category you missed.

#### Tracking Has a Precise Meaning

On Apple platforms, **tracking** means linking what you know about someone with data from *other companies'* apps or sites for advertising or ad measurement, or handing it to a data broker. If you do that, you must ask first through **App Tracking Transparency**. If you don't, don't show the prompt. Identifying a device by its quirks, called **fingerprinting**, isn't allowed at all.

#### If People Can Make an Account

- They must be able to **delete it inside the app**, not by emailing you. Google also wants a web page where someone can ask for deletion without reinstalling.
- If you offer Google, Facebook or a similar login as the main way in, Apple requires you to offer another option too, one that limits data to name and email, lets people hide their email, and doesn't track them. Sign in with Apple fits.
- If you send personal data to someone else's AI model, Apple's guidelines say you must say so clearly and get permission first.

#### Children, Europe and Age Checks

This is a map, not legal advice.

- **COPPA** is the US law about collecting personal data from children under 13. It requires verifiable parental consent, and stricter rules have been in force since April 2026. It covers apps aimed at children, even partly, and apps that know a child is using them.
- **GDPR**, in the EU and similarly in the UK, gives people rights to see, move and delete their data, and requires a legal basis for using it. It applies to you if you offer your app there, wherever you live.
- **App store age laws** are arriving in several US states, with stores passing an age range to apps. Texas's law was in effect during an appeal as of mid-2026, and others have dates in 2027. They're moving quickly. Check before you launch in the US.

If your app isn't for children, say so in the settings and don't design it to attract them. If it is, budget real time and get real advice.

> **Try It Yourself (15 mins):** For your app, make a three-column table: data, why we need it today, where it goes. Cross out every row where the middle column starts with "might." Then write a privacy policy of five sentences or fewer that's true.

### 32. Getting Paid

There are only a few ways an app makes money, and each one shapes the app.

| Model | Suits | The catch |
|---|---|---|
| **Paid up front** | Pro tools, games with a name | People must trust you before trying it |
| **Free with a one-time unlock** | Most small utilities | Income stops when new users do |
| **Subscription** | Things with ongoing costs or fresh content | You owe people something new every month |
| **Ads** | Huge audiences | Pennies per person, plus tracking questions |
| **Free, and it's fine** | Learning, portfolios, kindness | \$99 a year |

A good test for subscriptions: could you explain to a tired stranger why this *keeps* costing money? "It syncs through our server" works. "It's a tip calculator" doesn't.

#### The Rules on Digital Goods

If you unlock something digital inside your app (features, levels, content), both stores expect their own payment system by default. Physical goods and real-world services, such as a pizza or a haircut, use normal payments such as cards or Apple Pay. The exceptions keep growing, and they depend on the country.

#### What the Stores Take

As of December 2026:

| | Standard | Reduced |
|---|---|---|
| **Apple, most countries** | 30% | 15% in the **Small Business Program** (up to \$1 million in proceeds the year before; you must enroll), and for subscribers after their first paid year |
| **Google Play in the US, UK and EEA** (since June 30, 2026) **and Australia and Japan** (since September 30) | Above \$1 million a year: 20% + 5% billing for people who installed since the change; 25% + 5% for earlier installs | **10% + 5%** on your first \$1 million a year, and on subscriptions at any size |
| **Google Play elsewhere** | 30% above the first \$1 million a year | 15% on the first \$1 million and on subscriptions |

The 5% is for using Google's own billing. So for a small developer, both stores come to about 15%. Google plans to bring the new structure to other countries through 2027.

![Bars showing how a 4.99 dollar sale splits. At 30 percent you keep 3.49; at 15 percent, 4.24; at 15 percent on Google Play within the first million dollars a year, 4.24; at 25 percent on Google Play above that, for a new install, 3.74. The store's share is hatched.](figures/commission.svg)

*Figure 11. Where \$4.99 goes, before tax. Enrolling in Apple's Small Business Program is the best-paid form a small developer can fill in.*

Some places have their own Apple terms. In the **EU**, new terms since October 1, 2026 set 26% for standard in-app purchases, with lower rates for small businesses and for other payment methods, and allow other app stores and web distribution. China and Taiwan have lower standard rates, and Japan, South Korea and others have special rules too.

#### Links to Your Own Website, in the US

US apps may currently include buttons and links to buy on the web, with no special permission from Apple. Whether Apple may charge a commission on those sales is being fought over. A 2025 court order stopped it from charging one. An appeals court later said some fee could be allowed and sent the question back. Apple proposed rates in August 2026, and the **Supreme Court hears a related part of the case on January 11, 2027**. So don't build a business plan on the current answer. Re-read guideline 3.1.1 and the news before you ship a link.

#### In Code

Apple's framework is **StoreKit**. The full example is `Store.swift` in `code/Snippets` (compiled, not run against a store). The heart of it:

```swift
func buy() async throws {
    guard let product else { return }
    switch try await product.purchase() {
    case .success(.verified(let transaction)):
        await transaction.finish()
        await refresh()
    case .success(.unverified), .userCancelled, .pending:
        break   // unlock nothing
    @unknown default:
        break
    }
}
```

Three things beginners miss: listen to `Transaction.updates` for as long as the app runs, because purchases also arrive from other devices and from parents approving a request; offer **Restore purchases**; and test with a **StoreKit configuration file** in Xcode, which needs no account and no money. On Android, the **Play Billing Library** does this job, and purchases you don't acknowledge within three days are refunded automatically.

#### Be Decent About It

Show the full price and how often it's charged, bigger than any "just \$0.83 a week." Say what happens when a trial ends. Make canceling as easy as joining. These are store rules for subscriptions, consumer law in many places, and how you'd like to be treated. *(Taxes on what you earn are in the Pro Enough Guide to Starting a Small Business.)*

> **Try It Yourself (10 mins):** You sell a \$19.99 yearly subscription. What do you receive in year one and in year two (a) at Apple's standard rates, and (b) in the Small Business Program?

### 33. Working With AI Coding Agents

An AI agent can write a screen in the time it takes to describe one. That's wonderful, and it moves the hard part. Typing was never the bottleneck. Knowing what you want, and noticing when you didn't get it, still are.

Xcode 27 has coding agents built in, with a choice of models, and they can build, run tests and look at previews. Command-line agents such as Claude Code and Codex work alongside any editor.

#### What Works

- **Write the rules down once.** Put an `AGENTS.md` file in the repository: how to build, how to test, which patterns to use, what not to touch. *(The Pro Enough Guide to Git & GitHub shows one.)*
- **Give it a way to check itself.** "Make the tests pass" beats "make it work." An agent that can run `xcodebuild test` catches most of its own mistakes.
- **Ask for a plan before a big change,** and read it.
- **Keep tasks small, and commit before each one.** Then a bad result costs you one undo.
- **Ask for the version you mean.** Models learned from years of old tutorials. Say "SwiftUI with `@Observable` and `NavigationStack`, iOS 18 and later," or you may get 2020 back.

#### What to Check Every Time

| It tends to | So look for |
|---|---|
| Invent an API that sounds right | Does it compile? Is it in the documentation? |
| Silence an error instead of handling it | Empty `catch` blocks, `try?`, `!` |
| Do more than you asked | Files in the diff you didn't expect |
| Add a package for a five-line job | Changes to dependencies |
| Weaken a test to make it pass | Any edit to a test file |
| Skip the invisible parts | Labels, big text, empty and error states |
| Put a key where the code can reach it | Any long random string |

**You're the one who ships it.** The reviewer, the store and the person who lost their data won't be talking to the agent. So keep a simple rule: *don't merge code you couldn't explain to a friend.* If a part is beyond you, ask the agent to explain it, then check the explanation.

Before you paste code or data into any AI service, know what it does with what you send. Never give an agent your signing keys, store passwords or real customer data. And if the app *itself* uses AI, tell people, plan for wrong answers, and keep Section 6's sum about cost per use nearby.

> **Try It Yourself (20 mins):** Ask an agent to add a "borrowed from me most often" line to Lendling's About screen, with a test. Read the diff as if a stranger sent it. Find one thing to push back on. There's always one.

### 34. Versions, Signing and Letting a Robot Build It

#### Two Numbers

Every app has a **version**, for people (1.2.0), and a **build number**, for machines (47). Every upload to Apple needs a build number higher than the last for that version. On Android, the `versionCode` must always go up.

A sensible version scheme: bump the last number for fixes, the middle for features, the first when it's truly a new app. Tag the exact commit you shipped, so that when a crash report says 1.2.0 (47) you can look at that code.

#### Signing, Explained

**Code signing** answers two questions for the phone: who made this, and has anyone changed it since? It confuses everybody at first, because several files have to agree:

```mermaid
flowchart TD
    C["Certificate: this is who I am"] --> P["Provisioning profile"]
    I["App ID: this is the app, and what it may use"] --> P
    D["Devices: only for test builds"] --> P
    P --> S["Signed app"]
    K["Private key: stays on your Mac"] --> S
```

*Figure 12. Apple signing. The profile ties together who, what and where; the private key does the signing.*

In Xcode, turn on **Automatically manage signing**, pick your team, and let it do the paperwork. Manual signing is for when you have a reason.

On Android, you make an **upload key**, and Google keeps the real app signing key through **Play App Signing**. Back up your upload key and its password anyway. For Apple, back up the certificate with its private key.

> [!CAUTION]
> **Signing keys never go in the repository.** Someone with your key can make software that looks like it came from you. In automation, keep them in the CI service's secret storage.

#### Continuous Integration

**Continuous integration** (CI) means a clean computer builds and tests your app every time you push. It catches "works on my machine," which for apps often means "works because of a file I forgot to add."

```yaml
name: test
on: [push, pull_request]
permissions:
  contents: read
jobs:
  test:
    runs-on: macos-latest
    steps:
      - uses: actions/checkout@v4   # pin to a full commit SHA for real projects
      - name: Build and test
        run: |
          xcodebuild test -project Lendling.xcodeproj -scheme Lendling \
            -destination 'platform=iOS Simulator,name=iPhone 17' \
            CODE_SIGNING_ALLOWED=NO
```

(That workflow is an example and wasn't run for this guide. Check which Xcode and simulators the hosted image has.)

Mac time costs more than Linux time: on GitHub's list prices in December 2026, about \$0.062 a minute against \$0.006, with some usage included in each plan. **Xcode Cloud** is Apple's own service, and the paid membership includes 25 compute hours a month, which is plenty for one person. It can also handle signing and send builds to TestFlight. **fastlane** is a popular open-source tool that automates the same chores from a script.

Start with tests on every push. Automate the release once you've done it by hand enough times to be bored.

> **Try It Yourself (10 mins):** You've shipped 1.0.0 (build 3). What version and build would you use for (a) a crash fix, (b) a second upload of that fix after a mistake, (c) adding photos? Then find out where your own project keeps the two numbers.

## Part 6: Shipping, and After

### 35. TestFlight and Play Testing Tracks

You can't test your own app properly, for the same reason you can't tickle yourself. You know where to press. Hand it to people who don't.

```mermaid
flowchart LR
    A["Build"] --> B["Your own testers"]
    B --> C["Outside testers"]
    C --> D["Review"]
    D --> E["Phased release"]
    E -->|"what you learn"| A
```

*Figure 13. The road from your computer to everyone, and the loop back.*

#### On Apple: TestFlight

| | Internal testers | External testers |
|---|---|---|
| **Who** | Up to 100 members of your App Store Connect team | Up to 10,000 people, by email or public link |
| **Review first?** | No | Yes, for the first build of a version |
| **Good for** | You, your partner, quick checks | Everyone else |

Each build lasts **90 days**. Testers install Apple's TestFlight app, and can send you a screenshot with a comment.

#### On Google: Tracks

| Track | Who | Use it for |
|---|---|---|
| **Internal** | Up to 100 people | Quick checks, usually available fast |
| **Closed** | Lists you choose | Real testing, including the 12-tester, 14-day rule from Section 5 |
| **Open** | Anyone who joins | A public beta |
| **Production** | Everyone | The real thing |

#### Watching Someone Use It

Five people and an afternoon will teach you more than a survey of five hundred. Give each person a job, not a tour: "Your neighbor borrowed your ladder. Use this to remember it." Then stop talking. When they get stuck, count to ten before you help. Write down where they paused, what they tapped by mistake and what they said out loud. If three of five trip in one place, the place is wrong, not the people.

At the end ask one question: "What would you tell a friend this is for?"

> **Try It Yourself (30 mins):** Write three jobs for your app, each in one sentence, without using any word that appears on a button. Watch one person try them.

### 36. The Store Listing

Your store page is the most visited screen you'll ever design. Most people will see the icon, the name, one line and two or three screenshots, then decide.

#### The Words

| | App Store | Google Play |
|---|---|---|
| **Name** | 30 characters | 30 characters |
| **Second line** | Subtitle, 30 | Short description, 80 |
| **Long text** | Description, 4,000 | Full description, 4,000 |
| **Search terms** | Keyword field, 100 bytes | Taken from your text |
| **Changeable without a new version** | Promotional text, 170 | Most of it |

- **Say what it does before you say how nice it is.** "Know who has your drill" beats "The smart lending companion."
- **Don't repeat words** between the name, subtitle and keyword field. Separate keywords with commas and no spaces.
- **Never use a rival's name** as a keyword, or stuff the title. Both get rejected.
- **Claim only what's true today.** "Coming soon" isn't a feature.

#### Screenshots

Apple takes 1 to 10 per device size and scales them down for most other devices. For iPhone you need a medium set (1206 x 2622 pixels is one accepted size) and a large set (such as 1320 x 2868). **If your app runs on iPad, you also need 13-inch iPad screenshots,** such as 2064 x 2752. Apple says iPhone Duo screenshots become required from April 2027 for apps built with the newest tools. Google Play wants at least two for phones and takes up to eight.

They have to show the app being used, not just a logo or a login page. A short caption on each is fine. Put the best one first, use invented people and data, and check them at thumbnail size. `xcrun simctl io booted screenshot shot.png` saves one from the running simulator.

#### Age Ratings

Both stores work out a rating from your answers to a questionnaire. Apple's are 4+, 9+, 13+, 16+ and 18+. Google uses the **IARC** system, which gives each region its own familiar labels. Answer truthfully, including about chat, user-made content, ads and AI: a wrong answer can get the app removed.

#### Are You a Trader?

If you offer your app in the EU, you must say whether you're a **trader**, meaning roughly someone acting as a business. Traders have a verified address, phone number and email shown on their page in the EU. A hobbyist with a free app may not be one. A paid app or ads points the other way. You have to decide it for yourself. Individuals can give a P.O. box here, which is worth knowing if you work from home.

> **Try It Yourself (20 mins):** Find an app you like. From its first screenshot and subtitle alone, write what it does. Then do the same for yours and show it to someone who's never heard of it.

### 37. App Review, and Why Apps Get Rejected

Review is a person, with tools, who has a lot of apps to get through and has never heard of yours. Make their job easy.

Apple says that on average at least half of submissions are reviewed within 24 hours and about 90% within 48. Don't promise anyone a launch date that depends on it.

#### The Usual Reasons

Apple says that more than 40% of unresolved issues come under a single rule, **2.1, App Completeness**: crashes, placeholder text, broken links, missing demo logins. In other words, the most common reason is "not finished."

| Rule | In plain English | Avoid it by |
|---|---|---|
| **2.1** | It crashed, or it wasn't done, or we couldn't get in | Testing the release build on a real device; giving a working demo account |
| **2.3** | The page doesn't match the app | Real screenshots, honest text |
| **3.1.1** | Digital goods sold without in-app purchase | Section 32 |
| **4.2** | It's just a website, or too little | Doing something useful that a web page doesn't |
| **4.3** | We have plenty of these already | A real difference, explained in the notes |
| **5.1.1** | No privacy policy, vague purpose strings, forced login, no account deletion | Section 31 |
| **5.1.2** | Data shared without telling people, including with AI services | Ask first |

Google's reviews cover similar ground, with extra attention to permissions you don't need, a Data safety form that doesn't match what the app does, and deceptive behavior.

#### Review Notes Are Free Help

Tell the reviewer what the app is for, how to reach the interesting part, a demo login if there is one, and why you need each unusual permission. If a feature needs special hardware, include a video. Section 27 has an example.

#### When It's Rejected

It happens to professionals weekly. It's not a verdict on you.

1. **Read it twice, then walk around the block.** The message names a rule and usually includes a screenshot.
2. **Do exactly what they did,** on the device and version they name, from a fresh install.
3. **If they're right, fix that one thing,** and reply saying what changed and where to see it.
4. **If something's unclear, ask.** Reply in App Store Connect. A calm question gets a useful answer.
5. **If they're wrong, appeal.** One appeal per rejection, with facts and the rule's own words.

If the update fixes a serious bug, say so: Apple can let bug fixes through and leave other issues for next time, unless they're legal or safety problems. For true emergencies there's a request for expedited review. Save it for those.

> [!WARNING]
> **Don't hide things from review.** A secret switch that turns on a feature later can cost you the account, not just the app. If something is off during review, say so in the notes.

> **Try It Yourself (15 mins):** The rejection reads, "Guideline 2.1. We were unable to sign in with the demo account you provided." Write your reply. Then write what you'd change so that it can't happen twice.

### 38. Launch, Support and Updates

#### Launch Small, on Purpose

For a small app, launch day is quiet. That's fine, because you want to meet your first bugs with 50 users, not 50,000.

- **Your very first version goes to everyone at once.** After that you can release updates in steps. Apple's **phased release** takes seven days, and you can pause it for up to 30 days in total. Google's **staged rollout** lets you choose the percentages.

![A step chart of Apple's phased release: 1 percent on day one, then 2, 5, 10, 20, 50 and 100 percent on day seven.](figures/phased_release.svg)

*Figure 14. An update reaches 1% of people with automatic updates on the first day. Bugs found on day two are cheap.*

- **There's no undo.** You can't put the old version back on people's phones. You can only pause, fix, and ship a higher number.
- **Tell the people who have the problem.** One honest post in a community you're already part of beats a hundred press emails. Follow its self-promotion rules, and say it's yours.

#### Support

Have an address that isn't your personal one, a page with answers to the five most common questions, and a goal such as replying within two days. The best support reply is short: thank them, say what you'll do, and tell them when it's done.

Reviews are support too. You can reply publicly in both stores. Be brief and kind and never argue; the audience is everyone else reading. To ask for ratings, use the system's own request, `requestReview`, after someone has *succeeded* at something. The system shows it at most three times a year. Never send only the happy people to the store.

#### Knowing What's Going On, Without Being Creepy

You do need to know whether it crashes and whether anyone comes back. The stores already tell you, without extra code: **App Analytics** and **Xcode Organizer** on one side, **Play Console statistics** and **Android vitals** on the other.

If you truly need more, write the question first. "Do people find the export button?" is a question. "Let's log everything" is hoarding. Collect counts, not people; skip advertising identifiers; keep it briefly; say so in the policy; offer an off switch.

#### Keeping It Alive

An app is less like a book and more like a garden. Every year brings new systems, new screen sizes and new rules. As of December 2026, uploads to Apple must be built with Xcode 26 or later, and new apps and updates on Google Play must target API level 36. Both bars move up about once a year. A calm yearly calendar:

| When | Do |
|---|---|
| **June** | Watch what's new at Apple's conference. Run your app on the beta |
| **August** | Check Google's target API deadline |
| **September** | Test on the finished iOS release; ship a fix early |
| **Every quarter** | Update packages, read crash reports, retry the sign-up and purchase paths |
| **Every year** | Renew memberships, reread the privacy policy, remove something |

Write release notes for people. "Fixed reminders that arrived an hour early after the clocks changed" earns more trust than "Bug fixes and performance improvements."

> **Try It Yourself (15 mins):** Write the one question you most need answered in the first month. How could you answer it from the store's own numbers, or by asking five people, with no tracking at all?

### 39. "It Was Rejected, Crashed or Nobody Downloaded It, Now What?"

Take a breath. Each of these is common, and each has a first step.

```mermaid
flowchart LR
    A["What happened?"] --> B["Rejected"]
    A --> C["Crashing"]
    A --> D["Lost data"]
    A --> E["No downloads"]
    A --> F["Downloaded, then deleted"]
    B --> B1["Reproduce what the reviewer did"]
    C --> C1["Pause the rollout, read the top report"]
    D --> D1["Stop the release and say so"]
    E --> E1["Were there views? Fix the page or find people"]
    F --> F1["Watch five new people start"]
```

*Figure 15. Find your branch, do the one thing at the end of it, then read the details below.*

#### It Was Rejected

Start with Section 37. Then sort it: **a fact** ("it crashes on iPad"), so fix it; **a missing thing** (a policy, a demo login), so add it; or **a judgment** ("too similar to others"). Judgments are the hard ones. Don't resubmit the same build and hope. Explain in plain words who it's for and what it does that others don't, or add the thing that makes it true.

#### It's Crashing

1. **Pause the phased release.** It takes a minute and stops the spread.
2. **Open the most common crash,** not the most interesting one. Note the app version, system version and device.
3. **Reproduce it.** Try an *update* from the old version with old data on the phone, not only a clean install. That's the case developers forget.
4. **Ship the smallest fix.** One change, nothing else, with a test. Don't slip in the feature you were working on.
5. **Afterwards, ask why nothing caught it,** and add whatever would have.

#### It Lost Someone's Data

This is the serious one. Stop the release at once. Tell people plainly: what happened, which versions, what to do now ("don't delete the app; the data may still be there"). Don't push a hurried "repair" you haven't tried on a copy of a broken database. If personal data was *exposed* rather than lost, some laws give you a short deadline for telling people and regulators, 72 hours to the regulator under GDPR in many cases, so get advice the same day.

#### Nobody Downloaded It

Look at two numbers in App Analytics or the Play Console: how many people *saw* your page, and how many of those *installed*.

| You see | It means | Try |
|---|---|---|
| Few views | Nobody knows it exists | Go where the people with the problem already are. Improve the words you're searched by |
| Many views, few installs | The page isn't convincing | First screenshot, subtitle, icon, price. One change at a time |
| Installs, no return visits | The start is confusing, or it solves a one-time problem | Watch five people's first two minutes |
| Loyal users, very few of them | It works, for a small group | Ask them where they'd look for it, and what they'd call it |

And be fair to yourself. Most apps get few downloads. If you built it to learn, you've already been paid. If you built it to sell, you now have better evidence than you had before you started.

#### Someone Copied It, or Says You Copied Them

If someone uses your name, icon or screenshots, both stores have a form for reporting it. Ideas aren't protected; names, artwork and code can be. If *you* get such a complaint, don't ignore it: answer promptly, and if it's serious, talk to a lawyer before you reply.

#### You Can't Get Into the Account

Go only through the official support pages. Anyone who contacts *you* offering to restore it is a thief.

> **Try It Yourself (10 mins):** You shipped 1.1 this morning to 1% of users. Two people report an empty list after updating. Write down your next five steps in order, then the two-sentence message you'd post.

### 40. When to Stop

Nobody writes this chapter, so here it is. An app can be finished. It can also just be over. Both are fine.

**Signs it's done well enough:** the requests repeat, the crashes are gone, and the new ideas would make it a different app. Then stop adding. Keep it running, and enjoy it. "Finished" is a feature.

**Signs it's time to close it:** you dread the emails, it costs more than it gives, or you can't keep people's data safe any more. Decide with a number, chosen *before* you launch: "If fewer than 50 people use it weekly after a year, I'll close it." Numbers picked in advance are kinder than moods picked in November.

#### Closing Kindly

1. **Tell people early,** inside the app, with a date. A couple of months is decent.
2. **Make the export work,** and say where they could go next.
3. **Stop selling first.** End new subscriptions, and don't let anyone renew into a dead app.
4. **Take it off sale.** People who have it can usually keep using it. If it needs your server, say when that ends.
5. **Delete personal data you no longer need,** and say that you did.
6. **Consider giving it away:** open-source the code, or hand the app to someone who'll care for it. Both stores have a way to transfer an app to another account. Tell users before their data changes hands.

Then write down what you learned, one page, while it still stings or glows. The second app is much easier than the first. You already know about launch screens, empty lists, time zones and review notes, and that the last ten percent is where the app is.

You started with a sentence in your notes. If you've followed along, you know how to test it on five people, cut it to a page, build it so it forgives mistakes, and put it in front of strangers with a straight face. That's Pro Enough. Go make the small thing.

> **Try It Yourself (10 mins):** Write your stopping number for your own app, today, before you're attached. Put it in the spec under DONE WHEN.

## Appendix A: Cheat Sheet

### Which Tool for Which Job (SwiftUI)

| I want to | Use |
|---|---|
| Keep a value this view owns | `@State private var` |
| Let a child edit it | `@Binding`, passed with `$` |
| Share data with logic | an `@Observable` class |
| Save many records | `@Model`, `@Query`, `ModelContext.save()` |
| Save a small setting | `@AppStorage` |
| Save a token | Keychain |
| Show a list, then a detail | `NavigationSplitView` or `NavigationStack` |
| Show a short task | `.sheet` |
| Load something when a view appears | `.task { await load() }` |
| Say "nothing here yet" | `ContentUnavailableView` |
| Read a row as one sentence | `.accessibilityElement(children: .combine)` |
| Hide decoration from VoiceOver | `.accessibilityHidden(true)` |
| React to app opening or closing | `@Environment(\.scenePhase)` |

### Android Translation Table

| Apple | Android |
|---|---|
| Swift, SwiftUI | Kotlin, Jetpack Compose |
| Xcode, Simulator | Android Studio, Emulator |
| `@State` | `remember { mutableStateOf(...) }` |
| `@Observable` class | `ViewModel` with `StateFlow` |
| SwiftData | Room |
| `async`/`await`, `Task` | Coroutines: `suspend`, `launch` |
| Keychain | Keystore |
| StoreKit | Play Billing Library |
| VoiceOver | TalkBack |
| Safe area | Window insets |
| Size class | Window size class |
| TestFlight | Internal, closed and open testing |
| App Store Connect | Play Console |
| Archive (`.ipa`) | App bundle (`.aab`) |

### Numbers Worth Remembering

| Thing | Number |
|---|---|
| Touch target | 44 x 44 pt (Apple default), 48 x 48 dp (Android) |
| Contrast | 4.5:1 normal text, 3:1 large text |
| Default body text on iPhone | 17 pt |
| Frame budget | 16.7 ms at 60 Hz, 8.3 ms at 120 Hz |
| Pending local notifications on iOS | 64 per app |
| App name | 30 characters in both stores |
| TestFlight | 100 internal, 10,000 external, 90 days |
| Google closed test (new personal accounts) | 12 testers, 14 days in a row |
| Apple phased release | 1, 2, 5, 10, 20, 50, 100% over 7 days |
| Memberships | Apple \$99 a year, Google \$25 once |

### Commands

```bash
xcrun simctl list devices available          # which simulators do I have?
xcrun simctl boot "iPhone 17"                # start one
xcrun simctl io booted screenshot shot.png   # take a picture
xcrun simctl ui booted appearance dark       # switch to dark mode
xcrun simctl ui booted content_size accessibility-extra-extra-extra-large
xcodebuild test -scheme App -destination 'platform=iOS Simulator,name=iPhone 17'
xcodebuild archive -scheme App -archivePath build/App.xcarchive
swift test                                   # test a Swift package
```

### Checklist: Every Screen

- ☐ One main action, obvious
- ☐ Empty, loading, error and full states all designed
- ☐ Largest text size: nothing cut off
- ☐ Dark mode, and grayscale
- ☐ VoiceOver: every control named, sensible order
- ☐ Turned sideways, and in a small window
- ☐ Airplane mode
- ☐ Very long names, and none at all

### Checklist: Before You Submit

- ☐ Release build tried on a real, older device
- ☐ Updated over the previous version with real data in it
- ☐ Version and build numbers raised
- ☐ Every purpose string says what the person gets
- ☐ Privacy policy live, and linked inside the app
- ☐ Privacy answers match what the app *and its packages* do
- ☐ Account deletion works, if there are accounts
- ☐ Restore purchases works, if there are purchases
- ☐ No secrets in the app, no test data, no placeholder text
- ☐ Screenshots show this version
- ☐ Support page reachable
- ☐ Review notes, with a working demo login if needed
- ☐ Commit tagged, archive kept

### Checklist: After You Ship

- ☐ Install it from the store yourself
- ☐ Check crash reports on days 1, 3 and 7
- ☐ Answer the first ten messages personally
- ☐ Write down what surprised you

## Appendix B: Glossary

### A
- **Accessibility audit:** An automated check, run from a UI test, for problems such as weak contrast and missing labels.
- **Accessibility Nutrition Labels:** The list of supported accessibility features on an App Store page.
- **Actor:** A Swift type that lets only one piece of code touch its data at a time. The **main actor** is the one that owns the screen.
- **Agent (AI coding agent):** An AI tool that can edit files, run builds and check its own work.
- **`AGENTS.md`:** A file of project instructions for AI agents.
- **Android Studio:** Google's free tool for building Android apps.
- **Android vitals:** Play Console's reports on crashes, freezes and battery use.
- **ANR (Application Not Responding):** An Android freeze, when the main thread is stuck too long.
- **API (Application Programming Interface):** The agreed way for one piece of software to use another.
- **API key:** A password-like string that identifies your app to a service.
- **App Analytics:** Apple's built-in statistics about views, installs and use.
- **App Attest:** Apple's way for a server to check that a request comes from a genuine copy of your app.
- **App bundle (`.aab`):** The file you upload to Google Play.
- **App ID:** Your app's registered identity at Apple, including which services it may use.
- **App Store Connect:** Apple's website for managing apps, testers and sales.
- **App Tracking Transparency (ATT):** The required prompt before tracking someone across other companies' apps and sites.
- **App Transport Security (ATS):** The iOS rule that connections use HTTPS.
- **Archive:** A release build packaged for distribution.
- **Asset catalog:** The Xcode folder for images, icons and named colors.
- **`async`/`await`:** Keywords for work that takes time without freezing the screen.

### B
- **Binding:** Permission for a view to edit a value that another view owns.
- **Breakpoint:** A marked line where the debugger pauses the app.
- **Build number:** The machine-readable number that must rise with every upload.
- **Bundle ID:** An app's unique name in reversed-domain form, such as `com.example.lendling`.

### C
- **Capacitor:** A tool that wraps a web app in a native shell.
- **Certificate:** A file that proves who signed an app.
- **CI (Continuous Integration):** Building and testing automatically on every push.
- **Closed test:** A Google Play test limited to people you list.
- **Closure:** A block of code you can pass around like a value.
- **Code signing:** Marking an app so a device can tell who made it and that it wasn't changed.
- **Commission:** The share of a sale the store keeps.
- **Compose:** See *Jetpack Compose*.
- **Contrast ratio:** The brightness difference between text and background, from 1:1 to 21:1.
- **COPPA (Children's Online Privacy Protection Act):** The US law on collecting data from children under 13.
- **Coroutine:** Kotlin's version of asynchronous work.
- **Crash report:** A record of what the app was doing when it died.
- **Cross-platform:** One codebase for several systems.
- **CSV (Comma-Separated Values):** A plain table format any spreadsheet opens.

### D
- **D-U-N-S Number:** A business identifier Apple and Google use to verify organizations.
- **Dart:** The programming language used by Flutter.
- **Dark mode:** A light-on-dark appearance people can choose.
- **Data safety:** Google Play's privacy form and label.
- **Debug build:** A build for development, with extra checks and less speed.
- **Dependency:** Someone else's code your app needs.
- **dp (density-independent pixel):** Android's size unit that looks similar on every screen.
- **dSYM:** The file that turns the numbers in a crash report into function names.
- **Device Hub:** The Xcode 27 tool for viewing and controlling simulated devices.
- **Dynamic Type:** The iOS system for letting people choose their text size.

### E
- **EEA (European Economic Area):** The EU plus Iceland, Liechtenstein and Norway.
- **Emulator:** A pretend Android device on your computer.
- **Enum:** A type that lists the only possible values.
- **Expo:** A toolkit that makes React Native projects easier to set up and build.

### F
- **fastlane:** An open-source tool for automating builds, screenshots and uploads.
- **Fingerprinting:** Identifying a device by its combination of quirks. Apple forbids it.
- **Flutter:** Google's cross-platform toolkit, which draws its own controls.

### G
- **GDPR (General Data Protection Regulation):** The EU's privacy law.
- **GitHub Actions:** GitHub's automation service.

### H
- **HIG (Human Interface Guidelines):** Apple's design guide.
- **HTTPS:** Encrypted web traffic.

### I
- **IAP (In-App Purchase):** Buying something digital inside an app through the store.
- **IARC (International Age Rating Coalition):** The questionnaire behind Google Play's age ratings.
- **`Info.plist`:** The file of facts about an app, including its purpose strings.
- **Instant:** One moment in time, the same everywhere. What Swift's `Date` really is.
- **Instruments:** Apple's profiling tool.
- **iPhone Duo:** Apple's folding iPhone, released in October 2026.

### J
- **Jetpack Compose:** Android's modern toolkit for building screens.
- **JSON (JavaScript Object Notation):** A common text format for data.

### K
- **Keychain:** Encrypted storage for small secrets on Apple devices.
- **Keystore:** Android's protected storage for cryptographic keys.
- **Kotlin:** The main language for Android apps.

### L
- **Launch screen:** What shows for a moment while an app starts.
- **Local notification:** An alert the app schedules on the device itself.
- **`Logger`:** Apple's tool for structured log messages.

### M
- **Main thread:** The thread that draws the screen and handles taps.
- **Material Design:** Google's design system.
- **Migration:** Converting saved data from an old structure to a new one.
- **Modifier:** A SwiftUI method that wraps a view to change its look or behavior.
- **MVP (Minimum Viable Product):** The smallest version that does the job and teaches you something.

### N
- **Native:** Built with a platform's own language and tools.
- **`NavigationSplitView`:** A SwiftUI container that shows a list and detail side by side when there's room.

### O
- **`@Observable`:** Marks a class whose changes SwiftUI should notice.
- **Offline-first:** Designed to work fully without a connection and sync later.
- **Optional:** A Swift value that may be missing (`nil`).
- **Organizer:** The Xcode window for archives, crashes and metrics.

### P
- **Passkey:** A sign-in method that replaces passwords with a key on your device.
- **Permission:** The system's record of whether a person lets your app use something.
- **Phased release:** Sending an update to a growing share of people. Google's version is a **staged rollout**.
- **Play App Signing:** Google's service that holds an app's final signing key.
- **Play Billing Library:** Google's code for in-app purchases.
- **Play Console:** Google's website for managing apps.
- **Play Integrity:** Google's check that a request comes from a genuine app and device.
- **Point (pt):** Apple's size unit, one or more pixels.
- **Predicate:** A condition used to filter data.
- **Preview:** A view drawn in Xcode without running the app.
- **Privacy manifest:** A file in the app declaring data use and reasons for certain system features.
- **Privacy policy:** Your public statement of what data you use and why.
- **Profiling:** Measuring where time or memory goes.
- **Protocol:** A Swift list of abilities a type promises to have.
- **Provisioning profile:** The file that ties together an app, its signer and allowed devices.
- **Purpose string:** The sentence explaining a permission request.
- **Push notification:** An alert sent from a server.
- **PWA (Progressive Web App):** A website that can be installed and work offline.

### R
- **React Native:** A toolkit for building native apps with JavaScript or TypeScript.
- **Release build:** The optimized build people get.
- **Restore purchases:** A button that brings back what someone already bought.
- **Room:** Android's library for storing records.

### S
- **Safe area:** The part of the screen not covered by cutouts, corners or system bars.
- **Sandbox:** The walled-off space an app runs in.
- **Scope:** What you've agreed to build, and not build.
- **Screen reader:** Software that speaks what's on screen.
- **SDK (Software Development Kit):** Code and tools for building on a platform or service.
- **Semantic color:** A color named for its job, which adapts to dark mode.
- **SF Symbols:** Apple's free icon set, designed to match its text.
- **Sheet:** A panel that slides over the screen for a short task.
- **Simulator:** A pretend Apple device on your Mac.
- **Size class:** Compact or regular: how much room the app has.
- **Small Business Program:** Apple's reduced 15% commission for smaller developers.
- **Spy:** A test stand-in that records what it was asked to do.
- **SQLite:** A small database that lives in one file, used under SwiftData and Room.
- **Staged rollout:** Google Play's gradual release of an update.
- **State:** What's true in the app right now.
- **StoreKit:** Apple's framework for purchases.
- **Struct:** A value type that's copied when assigned.
- **Stub:** A test stand-in that gives scripted answers.
- **Swift:** Apple's main programming language.
- **SwiftData:** Apple's framework for saving records.
- **Swift Testing:** Apple's modern test framework.
- **SwiftUI:** Apple's toolkit for describing screens in code.
- **Symbolication:** Turning addresses in a crash report into readable names.

### T
- **TalkBack:** Android's screen reader.
- **Target API level:** The Android version an app says it's been prepared for.
- **TestFlight:** Apple's service for testing before release.
- **Token:** A string that proves someone is signed in.
- **Touch target:** The area that responds to a finger.
- **Tracking:** Linking someone's data across different companies for advertising.
- **Trader:** Under EU rules, someone offering an app as a business.
- **TypeScript:** JavaScript with types, common in React Native projects.

### U
- **UI test:** A test that taps through the app like a person.
- **Unit test:** A small, fast test of one piece of logic.
- **Upload key:** The Android key you sign uploads with.
- **`UserDefaults`:** Storage for small preferences.

### V
- **View:** One piece of a SwiftUI screen.
- **VoiceOver:** Apple's screen reader.

### W
- **Watchdog:** The part of iOS that kills apps that freeze.
- **WCAG (Web Content Accessibility Guidelines):** The standard behind most contrast rules.
- **Widget:** A small view of an app on the Home Screen or Lock Screen.
- **Window size class:** Android's version of a size class.

### X
- **Xcode:** Apple's free tool for building apps.
- **Xcode Cloud:** Apple's build and test service.
- **`xcodebuild`:** Xcode's command-line version.

## Appendix C: Where to Learn More

### Official Docs
- **Apple's SwiftUI tutorials (developer.apple.com/tutorials/swiftui):** Free, step-by-step, and the best next thing after Part 3.
- **The Swift Programming Language (docs.swift.org/swift-book):** The language's own free book, clear enough to read in order.
- **Human Interface Guidelines (developer.apple.com/design/human-interface-guidelines):** Look up a control before you design it.
- **App Review Guidelines (developer.apple.com/app-store/review/guidelines):** Read it once before you build and once before you submit.
- **Android Developers (developer.android.com):** Includes the free "Android Basics with Compose" course for beginners.
- **Play Console Help (support.google.com/googleplay/android-developer):** The current fees, testing rules and policies.
- **reactnative.dev, docs.expo.dev and docs.flutter.dev:** Good official docs, each with a first-app tutorial.
- **web.dev:** Google's guides to fast, installable websites.

### Books
- ***The Design of Everyday Things* (Don Norman):** Why doors, stoves and apps confuse people, and whose fault it is.
- ***Don't Make Me Think* (Steve Krug):** Short, funny, and the quickest way to better screens. His *Rocket Surgery Made Easy* covers testing with a few people.
- ***The Mom Test* (Rob Fitzpatrick):** How to ask about an idea without being lied to kindly.
- ***iOS Programming: The Big Nerd Ranch Guide*:** A patient classroom-style book. Check which iOS version your edition covers.

### Sites and Communities
- **Hacking with Swift (hackingwithswift.com):** Paul Hudson's huge free library, including the *100 Days of SwiftUI* course.
- **Swift by Sundell (swiftbysundell.com):** Clear articles on how Swift code fits together.
- **Apple Developer Forums (developer.apple.com/forums)** and **Stack Overflow:** Search first, then ask with a small example.
- **AppleVis (applevis.com):** Blind and low-vision users of Apple devices talk about apps. Read before you design.

### Videos
- **WWDC session videos (developer.apple.com/videos):** Free, short, and straight from the people who built the thing.
- **Stanford's CS193p:** A full university course on SwiftUI, free online.
- **Android Developers on YouTube:** The same for Compose.

### More Pro Enough Guides
Free at [proenough.com/guides](https://proenough.com/guides/):

- **JavaScript:** the language behind React Native and web apps.
- **Git & GitHub:** saving your work, and automating the tests.
- **Databases:** when the data outgrows one phone.
- **DevSecOps:** secrets, dependencies and safe pipelines.
- **Starting a Small Business:** company, taxes and selling software.
- **Technical Writing:** help pages and messages people understand.

## Appendix D: Answers

Open-ended exercises have no single answer, so they're not listed.

**§4.** There's no wrong answer if you can name the reason. "My five people all have iPhones" is a good one. "I heard Flutter is dead" isn't.

**§6.** You keep \$2.99 x 0.85, about \$2.54, per sale. 99 / 2.54 is just under 39, so 39 sales. At 3 in 100, that's 39 / 0.03 = **1,300 downloads** a year.

**§11.** The compiler refuses: "switch must be exhaustive," and it suggests adding the missing case `.lost`. That's the feature. `print(loan.note ?? "no note")` prints the note when there is one.

**§12.** The row grows taller and the text wraps onto more lines, because a `VStack` with no fixed height lets it. If you'd used an `HStack` with `lineLimit(1)`, you'd see dots instead.

**§13.** `struct AddLapButton: View { @Binding var count: Int; var body: some View { Button("Add a lap") { count += 1 } } }`, used as `AddLapButton(count: $count)`. For the message, `if count >= 10 { Text("Nice!") }`: it's worked out from the count, so it needs no state.

**§14.** `trails` has to become `@State private var`. The sheet needs its own `@State` for the name, the miles and whether to show the complaint. On Save, check the trimmed name; if it's empty, show the message and return, otherwise append and dismiss.

**§15.** (a) `UserDefaults`; (b) SwiftData or SQLite; (c) the Keychain; (d) a file in Caches, since it can be fetched again; (e) a file in Documents or Application Support, so it's backed up.

**§16.** Today it lands in `default` and reports `badData`, which is misleading. A separate `signedOut` case would be better, because the fix is different: ask the person to sign in.

**§17.** For example: "The server took too long to answer. Try again in a moment." "That email address looks incomplete. Check for a missing @." "Please sign in again to continue."

**§18.** For example: (a) "Listens for a few seconds to identify the bird you're hearing." (b) "Finds parking near you and shows the way back to your car." (c) "Takes a photo of your plant to track how it's growing."

**§19.** (a) plain rule; (b) outside world; (c) the one door; (d) view, though *when* to show it is a plain rule; (e) plain rule; (f) outside world.

**§20.** For example: "Money needs different things: amounts, partial payments, maybe interest. I'm keeping this one about stuff, but I've written your idea down." Then write it down.

**§21.** (a) day; (b) instant; (c) day; (d) instant, shown in each person's own time zone; (e) day.

**§23.** (a) Nothing: 9 a.m. today has passed. (b) 9 a.m. on December 24, the day itself, because 9 a.m. on the 23rd has passed. (c) 9 a.m. on December 25, the day before.

**§24.** The case three days ahead fails, because day 3 stops counting as "soon." Without the `cancel` line, `deletingRemovesTheLoanAndItsReminder` fails.

**§25.** On the iPhone simulator, the detail screen's audit reported weak contrast on the "Edit" button and the gray "Note" label, text-size warnings, and possible clipping. The gray label is worth fixing the way the headings were. Check the rest by eye at the largest text size and in both appearances before you change anything. Standard toolbar buttons are drawn by the system, so write down what you saw and move on.

**§26.** In the unsigned build made for this guide, the whole app was about 0.4 MB. `PrivacyInfo.xcprivacy` sits at the top level of `Lendling.app`, and `plutil -p` shows no tracking, no collected data and no listed APIs.

**§30.** Anyone can unpack the app and read the file. They can then use your key from anywhere, and you get the bill, or your account gets cut off. The safe version is Figure 10: app, then your server with the key and a per-person limit, then the paid service.

**§32.** (a) Year one: 70% of \$19.99, about **\$13.99**. Year two: 85%, about **\$16.99**. (b) About **\$16.99** both years. All before tax.

**§34.** (a) 1.0.1, with a higher build, such as 4; (b) still 1.0.1, build 5; (c) 1.1.0, build 6. In Xcode the numbers are on the target's **General** tab, as Version and Build.

**§37.** For example: "Sorry about that. The demo password had expired. We've made a new one that doesn't expire and tested it on a fresh install; the details are in the review notes." To prevent it, make the demo account permanent and add "sign in as the reviewer" to your pre-submission checklist.

**§39.** Pause the rollout. Ask both people for their versions, and tell them not to delete the app. Install 1.0 with data, update to 1.1 and reproduce it. Find out whether the data is gone or just not showing. Fix that one thing, test the update path, and ship 1.1.1. The message: "Some people see an empty list after updating to 1.1. Please don't delete the app; we've paused the update and are working on a fix."

### One Final Rule of Being "Pro Enough"

Nobody's first app is their best one, and nobody's best one came first. **Pick something small, finish it, and be kind to the people who trust it with their stuff.** The rest is reading the error message again, slowly.

---

*© 2026 Sam Posten, ProEnough LLC. This guide is free to read, print, share and adapt under the [Creative Commons Attribution-ShareAlike 4.0 International License](https://creativecommons.org/licenses/by-sa/4.0/) (CC BY-SA 4.0): credit "Sam Posten, ProEnough LLC (proenough.com)" and share any adapted versions under the same license. Latest edition: [proenough.com/guides](https://proenough.com/guides/).*
