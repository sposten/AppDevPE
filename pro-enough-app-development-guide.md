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

That's how Lendling handles the fold, with no fold-specific code at all.

#### Rules for a Resizable World

- **No fixed widths** for main content, and no reading the size of the whole screen. Your app may only own part of it.
- **Support every orientation on iPad.** iOS 27 also ignores the old setting that let an app demand full screen.
- **Keep the state when the size changes.** If someone is halfway through typing when they unfold the phone, the text must still be there. Keep state above the layout that changes, not inside one version of it.
- **Give every toolbar button a title and a symbol.** On iPhone Duo's outer display the system moves toolbars to the side and picks whichever fits.
- **Keep important things off the fold.** Standard split views, sheets and alerts do that by themselves. For custom drawing, SwiftUI has a `ReservedRegion` API that says where the fold is.
- **Grids: prefer an even number of columns,** so the crease falls between them.

To *see* it, Xcode's Device Hub can show a simulated iPhone Duo closed, half open and open. Apps need to be built with Xcode 27.1 or later for full iPhone Duo support.

> **Try It Yourself (10 mins):** Run any SwiftUI project on an iPad simulator, put the app in a window, and drag its corner from tiny to huge. Write down the first thing that breaks. If nothing does, set the text size to maximum and try again.

