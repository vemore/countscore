# Privacy Policy for CountScore

**Last Updated**: December 9, 2026 (v2.16)

**Effective Date**: Applies to CountScore v1.1.0 and later

**Previous versions**: v2.15 (November 25, 2026), v2.14 (November 25, 2026), v2.12 (September 25, 2026), v2.11 (September 24, 2026), v2.10 (September 19, 2026), v2.9 (September 19, 2026), v2.8 (September 18, 2026), v2.7 and v2.6 (September 16, 2026), v2.5 (September 14, 2026), v2.4 (September 14, 2026), v2.3 (September 13, 2026), v2.2 (September 11, 2026), v2.1 and v2.0 (September 9, 2026) and v1.0 (November 9, 2025). v1.0
applies to CountScore 1.0.x — the versions currently on the Play Store. See
[Version History](#version-history).

**Published at**: https://vemore.github.io/countscore/privacy-policy.html

## Introduction

This Privacy Policy describes how CountScore ("we", "our", or "the app") handles information
when you use our application. CountScore is developed by vemore and is available on the
Google Play Store.

**In short**: CountScore stores your games on your device and requires no account. It has no
analytics, no tracking and no advertising. Out of the box it sends nothing anywhere. There
are **two** optional features that can send data off your device, and both need a server:
either one **you** run, whose address you enter in Settings → Server, or **CountScore's
public server** (`https://countscore.vemore.fr.eu.org`), which **we** run and which the app uses
only after you accept a screen that names it — see [The public server](#the-public-server).
Until you do one or the other, the app makes no network request at all. The two features:

- the **AI game analysis**, which runs only when you ask for one; and
- **group sharing**, which runs only after you also create or join a group — or several, up to
  five — and only for the games you share with one of them.

Both are described in full below.

## Developer Information

- **Developer**: vemore
- **Contact Email**: scribio.ai@gmail.com
- **App Website**: https://github.com/vemore/countscore

For the purposes of the GDPR, vemore is the data controller for the processing described in
this policy.

## Information Stored on Your Device

CountScore stores the following **locally on your device**:

1. **Game Information** — game type names and settings (e.g. "Uno", "Scrabble", custom
   games), scoring rules (lowest-wins or highest-wins), colours and icons, and **any
   rules text you write for a game type**.
2. **Player Information** — player names you create, and their association with games.
3. **Score Data** — scores, round-by-round history, any comment you attach to a round,
   timestamps, and completed-game results.
4. **App Preferences** — theme, language and other interface settings.
5. **Cached analyses** — the text of any analysis you have generated, and the voice you
   last picked for one.
6. **Group membership**, if you create or join a group — the group's name, this device's
   identifier in the group, and a record of which changes have been sent. The two group
   secrets (this device's access token and the group's invite code) are kept in the
   platform's secure storage (the Android Keystore; encrypted browser storage on the web),
   not in the database, and so is your **nickname** — one for all your groups, used as it is
   when you join another one and kept after you leave a group.

### Storage technology

- **SQLite database** (via Drift) — game types, players, rounds, scores, cached analyses.
  On Android this is a local database file; in the web version it is a browser-local
  database (OPFS).
- **SharedPreferences** — app settings and preferences.
- **Local file storage** — for the optional database export/import feature (Android only).

This data is not backed up to us or uploaded anywhere, with one exception you choose game by
game: a game you **share with a group** is synchronised with your server and the group's other
devices, as described in [Group Sharing](#group-sharing). Everything else stays on your device
until you delete it.

## Feature One: AI Game Analysis

CountScore includes an optional feature that generates a written analysis of a finished game
— of any game type — using a large language model (LLM). You choose the voice it is written
in from a list of nine, and it answers in the language the app is displayed in. For a game
shared with one of your groups (see [Group Sharing](#group-sharing)), the group's language and, if you
have never picked a voice, the group's comment style apply instead.

**Nothing is sent until you choose a server.** On a new install the analysis is offered, but
the first time you tap to generate one the app shows a screen naming CountScore's public
server, saying who runs it and what would be sent; nothing is sent unless you accept. You can
decline and instead enter the address of a server you host yourself in **Settings → Server**
— the source for it is in the `backend/` directory of the public repository — in which case
we receive no data from you at any point. If you had already entered an address, or cleared
it to switch the connected features off, the app keeps your choice and never proposes the
public server on its own.

Once a server is configured, **the feature still never runs automatically.** No data is sent
unless you open a game's analysis screen and explicitly tap the button to generate one.

### What is sent

When you request an analysis, the app sends the following for that game:

- the game's name, its game type, that type's scoring rule, thresholds and maximum number of
  rounds, and the game's creation date;
- the voice you picked and the language the app is displayed in — both are settings of the
  app, not information about you;
- the **names of the players** in that game;
- every round: its number, its scores, and **any comment you typed on that round**;
- a **history for each player**, drawn from up to 10 of their other games (their past results
  under the same name).

For a game shared with your group, the same request also carries this device's group access
token, which identifies the group so that the analysis counts against its monthly AI budget,
and the voice is left out when you have never picked one.

Round comments are free text. Whatever you type there is included, so please do not put
anything sensitive in them.

Player names are chosen by you. If you enter a real full name, that name is transmitted. We
recommend first names or nicknames.

### Where it is sent

1. **To the server you chose** — either CountScore's public server, run by us (see
   [The public server](#the-public-server)), or the backend whose address you entered,
   normally a machine you own, running the CountScore server software from the `backend/`
   directory. The connection is encrypted
   (HTTPS/TLS); the app accepts an unencrypted `http://` address only for a private or
   loopback address such as `192.168.1.10` or `localhost`, so that a server on your own home
   network works without a certificate. For a game you have not shared, that server
   software is **stateless** for this feature: it does not write your game data to any
   database, and keeps no copy of it after the request completes. For a **shared** game, it
   keeps the generated analysis with the group — its text, voice, language, the model that
   wrote it, its size and cost — and adds that cost to the group's monthly AI usage, which
   every member can see. The game data sent with the request is not stored by this feature
   (the shared game is already on that server, see [Group Sharing](#group-sharing)).
2. **From there to an LLM provider**, which generates the analysis text. Which one depends on
   how that server is configured: **Amazon Web Services (Bedrock), Google (Gemini), or
   Mistral AI**. Your data is processed by that provider under **their** terms and retention
   policy, which neither we nor this app control.

Because the destination is chosen by you, the operator of that server is responsible for it.
If you point the app at someone else's server, you are trusting that operator; if you accept
the public server, that operator is us.

The generated text is returned to your device and cached locally, so an analysis is only
generated once per game.

### Your IP address

To prevent abuse of a paid API, the server software applies a rate limit (5 requests per
minute, 30 per hour). This inspects the requesting IP address in server memory only. It is
not written to a database and is discarded once the time window elapses. If a request to the
LLM provider fails, the server writes a technical error entry to its log to allow diagnosis.
Those logs are on the server you chose: on your own server, not on any machine of ours; on
the public server, on ours (see [The public server](#the-public-server)).

### Legal basis and how to avoid it entirely

The processing above is carried out **on the basis of your consent**, given twice: once by
choosing a server (accepting the public server's screen, or entering an address), and again
by tapping the generate button. **If you never choose a server, no data can leave your device
at all** — and even with one chosen, nothing is sent until you ask. There is no way for it to be triggered by anything else in the app.
Clearing the server address in Settings switches the feature back off.

## Group Sharing

Group sharing lets several devices — a family's phones, say — keep the same games and scores
up to date with each other.

**It is off until you do three things.** You must (1) choose a server — accept CountScore's
public server on the screen shown the first time you create or join a group, or enter the
address of a server you host in **Settings → Server**; (2) create a group, or join one with an invite code someone gave
you, in **Settings → Groups**; and (3) share a game. You can be in up to five groups on the
same server — family and friends, say — and each shared game belongs to one of them only.
While you are in a group, new games are shared by default: the "New game" screen shows a
switch you can turn off when you are in one group, and with several a choice between "This
device only" and each group, starting on the group you used last. An existing local game is
shared only if you choose "Share with the group" on it, and with several groups you pick
which one. Games you do not share never leave your device.

### What is sent

For each **shared** game, and kept up to date as you play:

- the game's name, its game type (name, icon, colour, elimination and game-over
  thresholds, its maximum number of rounds, its score keypad shortcut — a number and, if you typed one, a short label —
  **any rules text you wrote for it**, and — for one of the app's own preset
  types — the fixed identifier that says which preset it is, so that devices set to
  different languages agree on it), its scoring rule, its creation date and, once you
  declare the game over, the date you ended it;
- the **names and colours of its players**;
- every round: its number, **any comment you typed on it**, and its scores;
- its analysis, if one was generated.

When you create or join a group, the app also sends the **group name** and the **name you give
this device**, your nickname (both typed by you). The nickname is **one for all your
groups**: once this device has one, joining another group sends that same nickname without
asking again, so the members of **every** group you are in see it. The server issues this
device an identifier and a secret access token in each group; the token authenticates each
later request. If you change your nickname later (Settings → Groups), the app sends the new
one to the server of each of your groups, which replaces the old one; the other devices of
each group see it the next time they list the group's devices.

If you change a group's **comment style or language** (Settings → Groups → that group →
Comments and usage), the app sends your choice — one of three styles and a language code — to the server,
which keeps it with the group, where every member can see and change it. The server uses them
for the AI analysis of the group's shared games, described above. The same screen reads
from the server how much of the group's monthly AI budget has been spent; the app keeps none
of it.

Player names and round comments are chosen by you; please prefer first names or nicknames and
keep anything sensitive out of comments.

### Where it goes, and what is kept

1. **To the server you chose** — the public server, or the one whose address you entered — over HTTPS (or `http://` only on a private
   or loopback address, as above), plus a WebSocket connection over the same channel that
   only tells the app when there is something new. **Unlike the analysis, the server stores
   this data**: the current state of each shared game, and a log of every change made to it,
   which is how devices catch up after being offline. The server also records, per device,
   its name, when it joined and when it was last seen.
2. **To the other devices in that group**, which download the shared games from that server.
   Anyone who has the group's invite code can join the group and see its shared games, so
   share the code only with people you mean to share with; you can replace it in Settings.
   Every device in the group can also see the list of the group's devices — **each device's
   name, when it joined and when it was last seen** — so that a lost or sold phone can be
   recognised and removed.

No LLM provider is involved in group sharing, and nothing is sent to us unless the server you
chose is the public one.

### Leaving, and deleting

- **Deleting a shared game** deletes it on every device in its group. On the server it is
  marked deleted, but its earlier content remains in the change log.
- **Leaving a group** (Settings → Groups → that group → Leave) revokes this device's access
  token in that group — when the server can be reached at that moment; otherwise the token is
  only erased from the device — and turns your copies of that group's shared games back into
  local games. Your other groups, and their games, are not affected. It does not remove the
  games from the server or from the other devices. Clearing the server address, or opening a
  configuration code of another server, leaves every group, after asking.
- **Removing another device** (Settings → Groups → that group → Devices) revokes that device's access token,
  so it can no longer read or change the group's games, and replaces the invite code, since
  that device knew it. It does not erase the games already on that device.
- **Removing the data from the server** is done by whoever operates it — you, for your own
  server; us, for the public server: write to the address above, naming the group, and we
  delete it and everything in it. The server software deletes a group and everything in it
  when its row is removed.

### Legal basis

Consent, given by choosing a server, joining a group and sharing a game with it — and
withdrawn by leaving that group or clearing the server address.

## The public server

So that the connected features work without running a server of your own, we run one at
`https://countscore.vemore.fr.eu.org`, with the same open-source software. It is the only server the
app knows of by itself, and the app uses it **only after you accept a screen** that names it,
shown the first time you open a connected feature (generating an analysis, creating or
joining a group) — or when you choose *Use the public server* in Settings → Server. Declining
sends nothing and stores nothing. You can switch to another server, or clear the address to
turn the connected features off, at any time in Settings → Server.

- **Operator**: vemore (see [Developer Information](#developer-information)), the data
  controller for what this server processes.
- **What it receives**: exactly what is described in
  [Feature One](#feature-one-ai-game-analysis) and [Group Sharing](#group-sharing) — nothing
  else is sent to it.
- **What it keeps**: for an unshared game's analysis, nothing; for groups, the shared games,
  their change log, the analyses generated for them, the group's device list, and a count of
  the group's analyses this week. These stay until the group's last device leaves and you ask
  us to delete it, or until we close the service.
- **Who else handles it**: the server is reached through **Cloudflare**, which proxies the
  connection (it terminates TLS and sees your IP address and the traffic) under its own
  privacy policy; and an analysis is written by the LLM provider the server is configured to
  use (AWS Bedrock, Google Gemini or Mistral AI), as described above.
- **Limits**: it is free, within limits — each group may generate a few analyses per week
  (currently five), on top of rate limits per device and per IP address. When the limit is
  reached the app tells you the date it resets.
- **No guarantee of service**: it is run on a best-effort basis and may be interrupted or
  closed; your games always stay on your device.

## Reporting an AI Commentary

An analysis is written by an LLM and can be wrong or offensive. The analysis screen has
a **Report this commentary** action. It does not send anything itself: it opens **your own
email app** with a message to scribio.ai@gmail.com already filled in — a space for you to
explain the problem, the analysis's local reference (a number, the model that wrote it and
when), and the analysis text. You can edit or delete any of it, and nothing is sent unless
you press send in your email app.

If you do send it, we receive what the email contains, including your email address, and use
it only to review the report and improve how analyses are generated. We keep it in that
mailbox for as long as the report is being handled, and you can ask us to delete it at the
same address. Legal basis: your consent, given by sending the email.

## Information We Do NOT Collect

CountScore does **not** collect, transmit, store, or share:

- ❌ Personal identification information — we have no accounts, and never ask for your name,
  email, phone number or address
- ❌ Device identifiers (IMEI, MAC address, Android ID, advertising ID)
- ❌ Location data
- ❌ Usage analytics or statistics
- ❌ Crash reports or diagnostic telemetry
- ❌ Any data from other apps on your device
- ❌ Photos, contacts, or other device data

We do not use any analytics SDK, advertising SDK, or tracking library of any kind.

## How Information Is Used

- **On your device**: to store and display your games, scores and preferences.
- **In the game analysis**: solely to generate the requested analysis text and return it to
  you.
- **In group sharing**: solely to keep the shared games identical on the group's devices.

**No data is used for analytics, advertising, profiling, or any other purpose, and nothing is
ever sold.**

## Data Sharing and Third Parties

Apart from the game analysis and group sharing described above, CountScore shares no data
with anyone — and both features require you to choose the server yourself, the public one
only after accepting a screen that names it. Group sharing
also makes shared games visible to the other devices of the group you joined.

For it, the operator of the server you chose, and the LLM provider that server uses
(AWS, Google or Mistral AI), process the analysis request. Where you run the server, that
operator is you; for the public server it is us, with Cloudflare as its network proxy. We do not share data with analytics providers, advertisers, data brokers, or
social networks, and we do not sell data.

### International transfers

The LLM providers may process the request outside your country and outside the European
Economic Area. Where that occurs, it relies on the provider's own transfer safeguards
(such as Standard Contractual Clauses). If this matters to you, leave the server address
empty or choose an LLM provider and region yourself when configuring your server — the rest
of the app is unaffected either way.

## Data Security

1. **Local storage**: data on your device is protected by your device's own security
   (screen lock, disk encryption).
2. **Encryption in transit**: the analysis request and group sharing use HTTPS/TLS (and a
   WebSocket over TLS).
3. **Server-side storage**: the analysis of an unshared game leaves nothing on the server
   after answering; that of a shared game is kept with the group. Group
   sharing stores shared games on the server you configured; the device access token is
   stored there only as an argon2 hash, and on your device only in secure storage.
4. **Minimal permissions**: see [Permissions](#permissions).
5. **Open source**: the code that performs the request can be inspected by anyone.

No method of transmission over the internet is completely secure, and we cannot guarantee
absolute security.

## Your Data Rights

### Access
All your data is visible in the app.

### Deletion

**Option 1 — Delete specific data**: delete individual games, rounds, players or custom game
types in the app. Deleting a game also deletes its cached analysis.

**Option 2 — Delete all app data**: Settings → Apps → CountScore → Storage → Clear Data.

**Option 3 — Uninstall**: removes all app data permanently.

Unless you use the public server, we keep no copy of your data on any server, so there is
nothing for us to delete on our side, and nothing to restore if you delete it locally. On the
public server, ask us by email to delete a group's data. Games you shared with a group are also
held by the server you configured and by the group's other devices — see
[Leaving, and deleting](#leaving-and-deleting). For data held by an LLM provider from
an analysis request, contact that provider under their own privacy policy.

### Portability
Android builds offer a database export/import feature, giving you a copy of your data as a
file. Your data is not tied to any account or service.

### GDPR rights
Users in the EEA and the UK have rights of access, rectification, erasure, restriction,
portability and objection, and the right to withdraw consent at any time (by clearing the
server address, leaving a group, or not using the analysis feature), as well as the right to complain to a
supervisory authority. Unless you use the public server we hold no server-side copy of your
data and cannot identify you, so most of these rights are exercised directly on your device;
for data on the public server, write to us. To ask a question, use the contact details above.

## Permissions

**The one permission the released Android app declares is `INTERNET`.** It requests no
runtime permissions — the kind Android asks you to approve with a dialog — at all.

- **`INTERNET`** is declared in `android/app/src/main/AndroidManifest.xml`. It exists for the
  game analysis and for group sharing, and nothing else: the app sends no telemetry. It goes
  entirely unused until you configure a server. While you are in a group and the app is open,
  it keeps a connection to your server and synchronises shared games in the background of
  that session; it does not run when the app is closed. Android grants the permission at
  install time without asking you, because it is not a runtime permission — which is why the
  safeguards that matter are the ones described above: there is no address to send to unless
  you supply one, and no game is shared unless you join a group and share it.
- **`com.vemore.countscore.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION`** also appears in the
  released app's manifest. The app does not declare it: the `androidx.core` library adds it
  when the app is built. It is a signature-level permission private to the app, which lets it
  register its own broadcast receivers without exposing them to other apps. It grants access
  to nothing and sends nothing.
- **Unencrypted connections** are allowed by the app's network security configuration
  (`android/app/src/main/res/xml/network_security_config.xml`) solely so that a server on your
  own local network can be reached without a TLS certificate. The app itself refuses to store
  an `http://` address that is not a private or loopback one, so traffic to a public host is
  always encrypted.
- **Keeping the screen awake** during a game uses a window flag, not the `WAKE_LOCK`
  permission — nothing is requested and no data is accessed.
- **Storage**: the export/import feature uses the system file picker, which does not require
  a storage permission.

## Children's Privacy

CountScore requires no personal information to use and is suitable for all ages.

Please note that the game analysis and group sharing transmit the player names entered in
the app. If
children use the app, we recommend using first names or nicknames rather than full names, or
simply not using the analysis feature.

We do not knowingly collect personal information from children. We operate no accounts, and
the public server receives data only after the consent screen is accepted; we do not
knowingly hold any information about children there.

## Data Retention

- **On your device**: until you delete it, clear app data, or uninstall.
- **On the public server we run**: nothing unless you accepted it; then as for any server,
  below, until you ask us to delete a group or we close the service.
- **On a server**: the analysis of an unshared game stores no game data; IP addresses used
  for rate limiting live in that process's memory only and are discarded when the window
  elapses. Shared games, their change log, the analyses generated for them and the group's
  device list are kept there until the operator deletes them.
- **At the LLM provider**: governed by that provider's retention policy, which we do not
  control.

## Open Source

CountScore is open-source software licensed under the MIT License, so its privacy claims can
be independently verified. Every network request described in this policy is issued from
`lib/services/backend_client.dart` (plus the WebSocket in `lib/services/sync/sync_stream.dart`),
and the address they use comes from `lib/providers/backend_provider.dart`, whose only built-in
address is the public server, used only once its consent screen
(`lib/screens/server_consent_screen.dart`) is accepted. What group sharing sends is built in `lib/services/sync/sync_store.dart`.

**Source Code**: https://github.com/vemore/countscore

## California Privacy Rights (CCPA/CPRA)

CountScore does not sell personal information, and does not share it for cross-context
behavioural advertising. We do not collect personal information for commercial purposes, and
we maintain no profile about you.

## Changes to This Privacy Policy

We may update this policy to reflect changes in the app's functionality or in legal
requirements. Updates are posted on this page with a new "Last Updated" date, and significant
changes are announced through app updates on the Google Play Store.

### Version History

- **v2.16** (December 9, 2026): CountScore now offers a **public server**, run by us at
  `https://countscore.vemore.fr.eu.org` behind Cloudflare, so that groups, sync and the AI analysis
  work without a server of your own. The app uses it only after you accept a screen naming
  it; an install that already had a server address, or had cleared it, keeps its choice. New
  recipient (us, Cloudflare, and the LLM provider of the public server) for those who accept;
  no new category of information. Each group may generate a limited number of analyses per
  week on it.
- **v2.15** (November 25, 2026): One device can be in up to five groups on the same server.
  The "New game" screen offers a choice of group, starting on the one you used last; Settings
  → Groups lists your groups, each left on its own. Your one nickname is sent as it is when
  you join another group, so the members of every group you are in see it; it changes only
  when you rename it. No new recipient and no new category of information about you.
- **v2.14** (November 25, 2026): Your nickname in your groups is now kept on your device, in
  secure storage with the group secrets — one nickname for every group you are in — so the
  app knows it after a restart without asking your server, and offers it when you join
  another group. A change of nickname is sent to each group this device is in. No new
  recipient and no new category of information about you.

- **v2.13** (November 17, 2026): A game type can end after a maximum number of rounds (a
  number from 1 to 999, or none), set on the new preset Chouineurs and editable on every
  type. It is stored on your device with the type and, for a shared game, sent with its game
  type; an analysis request carries it with the type's other scoring rules. No new recipient
  and no new category of information about you.
- **v2.12** (September 25, 2026): A game type can have a score keypad shortcut (such as
  "×2" or "162"), set on some preset types and editable on every type, presets included. It is stored on your
  device with the type and, for a shared game, sent with its game type: a number and, if you
  typed one, a label of at most 12 characters. No new recipient and no new category of
  information about you.
- **v2.11** (September 24, 2026): The create and join dialogs now ask for your nickname in
  the group (the name the other devices see for this one), empty rather than pre-filled, and
  a device can change it later from Settings → Group (`PATCH /groups/devices/me`), which
  replaces the name stored on your server. No new recipient and no new category of
  information about you.
- **v2.10** (September 19, 2026): The AI analysis of a game shared with your group now goes
  through the group on your server: it is written in the group's language (and in the
  group's comment style if you never picked a voice), counts against the group's monthly AI
  budget, and the server keeps the generated text with the group. The request carries this
  device's group access token for that. An unshared game's analysis is unchanged. No new
  recipient and no new category of information about you.
- **v2.9** (September 19, 2026): A member of a group can now read and change the group's
  comment style and language, and see how much of its monthly AI budget has been spent. The
  style and language are sent to your server, which already stored them with the group. No
  new recipient and no new category of information about you.
- **v2.8** (September 18, 2026): Corrects the permissions section, which said the app
  declares "exactly one permission". `INTERNET` is still the only permission the app
  declares, but the released manifest also carries the app-private
  `DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION` that the `androidx.core` library adds; the
  section now names it and says what it does. Also publishes two details added to the
  policy since v2.7 that this page did not yet show: the rules text you can write for a game
  type is stored on your device and, for a shared game, sent with its game type; and a
  shared game type carries its elimination and game-over thresholds and, for one of the
  app's presets, the fixed identifier of that preset. No new recipient and no new category
  of information.
- **v2.7** (September 16, 2026): The analysis is no longer restricted to one game type and
  no longer written in one fixed voice or one fixed language. Any finished game can be
  analysed, you pick the voice from a list of nine, and the text comes back in the language
  the app is displayed in. What that adds to what is sent: the game type's scoring rules,
  the voice you picked and that display language. No new recipient, no new category of
  information about you, and nothing is sent unless you ask for an analysis, exactly as
  before.
- **v2.6** (September 16, 2026): A game can now be declared over explicitly, and a shared
  game carries that end date to the group's other devices alongside everything it already
  synchronised. No new recipient, no new category of information, and nothing is sent that
  a shared game did not already send — only one more date about a game you chose to share.
- **v2.5** (September 14, 2026): Adds **Reporting an AI Commentary**. The analysis screen can
  open a prefilled email to the developer to report generated text; the app itself sends
  nothing, and the developer receives the report only if you send it from your email app.
- **v2.4** (September 14, 2026): Group sharing now shows each device of a group the list of
  the group's devices — their names, when they joined and when they were last seen — and lets
  any of them remove another one. That information was already stored by the server (v2.3);
  what changed is that the group's other devices now receive it. Documents removing a device.
- **v2.3** (September 13, 2026): Documents **group sharing**, which the app now implements:
  what a shared game sends, that the server you configure stores it with a change history,
  that the group's other devices receive it, how leaving and deleting work, and where the
  device's access token is kept. Removes the "Features Not Yet Active" section, which said
  the app did not use sync. Updates the permissions, security, retention and consent sections
  accordingly.
- **v2.2** (September 11, 2026): The backend address became a setting with **no default**.
  Earlier versions compiled in the address of a server run by the developer, so a ZapZap
  analysis was sent there. The published app now contains no server address at all: the
  analysis feature is hidden until you enter one in Settings → Server, the server is one you
  host, and the developer neither operates a service for you nor receives your data. Also
  documents the network security configuration that lets a server on your own local network
  be reached over `http://`.
- **v2.1** (September 9, 2026): Corrects the permissions section. v2.0 stated that the
  released app requests no permissions and that `INTERNET` was present only in development
  builds. That was true of the source at the time and made the ZapZap analysis unusable in a
  release build; the permission is now declared in the main manifest, so the shipped app
  declares `INTERNET`, for that one feature.
- **v2.0** (September 9, 2026): Updated for CountScore 1.1.0. Documents the optional ZapZap
  analysis feature, which sends game data to the CountScore backend and on to an LLM
  provider. Corrects the previous version's statement that no data is ever transmitted, which
  was accurate for 1.0.x but would not be for 1.1.0. Also corrects the permissions section:
  the app does not request `WAKE_LOCK`.
- **v1.0** (November 9, 2025): Initial privacy policy for CountScore 1.0.0. Accurate for the
  1.0.x releases, which contained no networking code.

## Contact Us

**Email**: scribio.ai@gmail.com
**GitHub Issues**: https://github.com/vemore/countscore/issues (for technical questions)
**Response Time**: We aim to respond within 48-72 hours

## Consent

By using CountScore, you consent to this Privacy Policy. By tapping the button that generates
an analysis, having chosen a server — your own, or the public one after accepting its screen —
you additionally consent to that game's data being transmitted to that server as described
above. By joining a group and sharing a game, you consent to that game being stored on that
server and sent to the group's devices as described in [Group Sharing](#group-sharing).

If you do not agree with this Privacy Policy, please do not use CountScore.

---

## Summary (TL;DR)

✅ **No account, no analytics, no tracking, no ads**
✅ **Your games are stored on your device**
✅ **You control your data and can delete it anytime**
✅ **Open-source and auditable**
✅ **Free, with no hidden costs**
✅ **Nothing is sent by default** — out of the box the app makes no network request at all;
the public server we run is used only after you accept a screen naming it
⚠️ **Two exceptions, both needing a server you chose** — your own, or our public one:
- tapping "generate analysis" sends that game's player names, scores and round comments to
  that server and on to the LLM provider it uses (AWS, Google or Mistral); the server
  stores none of it;
- joining a group and **sharing a game** stores that game — player names, scores, comments,
  analysis — on that server, with its change history, and sends it to the group's other
  devices.

Declining the public server and leaving the address empty means nothing ever leaves your device.

---

*This privacy policy applies to CountScore v1.1.0 and later. For versions 1.0.x, see v1.0 of
this document in the repository history.*
