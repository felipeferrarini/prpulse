# Changelog

All notable changes to PRPulse. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

## [0.16.1] - 2026-12-02

### Changed

- **Drafts of others leave To review.** They showed at the end of the list and under the **Draft** pill. Now a pull request of someone else shows up only once it is marked ready for review; the **Draft** pill is about your own drafts.

### Fixed

- **Closed pull requests no longer linger.** GitHub's search can take a while to notice that a pull request was closed or merged and keeps returning it as open. PRPulse now checks the state of each one and drops those that are no longer open, so they disappear on the next refresh.

## [0.16.0] - 2026-11-25

### Added

- **Nudge one person about several of your pull requests.** With **Select** on in **My PRs**, the bar has a **Nudge** button. It lists whoever can be nudged on at least one of the pull requests you ticked (`mia · 3 of 4` when it is not on all of them) and sends the nudge on each of those, with a line of your own if you choose **With a message…**. The usual limits apply to each pull request, so one that is blocked for that person is skipped and the rest still go.

## [0.15.0] - 2026-11-25

### Added

- **Pick several of your pull requests to send to someone.** **Select** now also sits above **My PRs**. Tick the ones you want (a stack ticks all of its pull requests) and **Copy links** puts one address per line on the clipboard. The arrow beside it writes them as **Title and link** or as a **Markdown list**, and the share button hands them to Messages, Mail and the like. In **To review** the same buttons sit beside the review ones, and Select no longer needs a review agent to be set up.

## [0.14.3] - 2026-11-18

### Added

- **The footer says when it is updating.** While a refresh runs, "Updated 8:55" becomes "Updating…" with a breathing dot, so you do not have to look at the mascot to know.

## [0.14.2] - 2026-11-17

### Fixed

- **Drafts of other people no longer count.** A draft that waited for your review was in the icon, the "N pending", the notifications and the **Review** pill, even though it is not ready to be reviewed. It now stays in the list, under the **Draft** pill, and counts only once it is marked ready. Your own drafts are unchanged.

## [0.14.1] - 2026-11-17

### Added

- **More filter pills.** Besides the ones that ask something of you, the pills now cover where the others stand: **Ready to merge** and **Reviewed** (pull requests you reviewed), **No review**, **In review** (yours, asking nothing of you) and **Draft** (yours and of others). Each shows how many there are, and picking one dims the rest, like the other pills.

## [0.14.0] - 2026-11-12

### Changed

- **Review with AI opens the app you choose.** The review no longer runs inside PRPulse: **Review with …** takes the pull request to Claude Desktop, the Codex app, Cursor, a terminal (Claude Code, Codex or Cursor Agent) or a command of your own, with the request, the folder and the skill ready. The terminal is the one macOS uses for `.command` files, and Settings → Agents lets you pick another one. The apps only fill in the message, so you press Enter; the terminals start the agent right away. *Review each* needs a terminal destination.
- The default request now says to answer in the app and not post on GitHub unless you ask, since you can approve a comment there.

### Removed

- **The background review.** The ✦ button, the list of reviews in progress, the approval of commands inside PRPulse, the follow-up box, the **Approvals** setting and the `agent-runs.json` history are gone (PRPulse deletes it). The review in the background depended on a protocol of the `claude` command that is not documented, and it never had what the apps have (commands to approve, model and effort).

## [0.13.0] - 2026-11-12

### Added

- **To review lists every PR.** The PRs you already reviewed stay in the list, after the ones that wait for you: first the requests to you, then the PRs nobody has reviewed, then the ones you reviewed that can be merged, the ones you reviewed that cannot yet, and drafts. A small warning marks a PR with a merge conflict. The icon, the count and the notifications still follow the PRs that wait for your review.
- **Nudge anyone on the team.** On a PR of yours that lacks reviews, **Nudge** lists everyone on the team who has not reviewed it, each person once per PR (up to three times, three hours apart, stronger each time). The menu has **Nudge** and **Nudge with a message…**.
- **Nudge to merge.** On a PR of someone else that you reviewed and that already has the reviews it needs, **Tell … it can be merged** nudges its author. Only the reviews are looked at, not the checks. It leaves just a comment, with no new review request.

## [0.12.0] - 2026-11-11

### Added

- **Sort every list.** A menu above each list orders it by priority (the default), oldest first, newest first, recent activity or project, and **To review** also by author. The choice is remembered.
- **Search and filter what to review.** **To review** has a search box for the title and the branch, and filters by author and by project. They reset every time the popover opens.
- **An arrow and an entrance.** The popover has an arrow that points at the menu bar icon, and it grows out of the icon when it opens and shrinks back when it closes (nothing moves if Reduce Motion is on).
- **It looks for updates every time it starts.** With *Keep PRPulse up to date* on, the app checks when it opens, not only once a day by Sparkle's own clock, and says nothing when there is nothing new.

### Changed

- **The refresh button spins around its own centre.** Before, the whole button turned, hover box included.
- **My PRs shows all of them.** Every open PR of yours is listed in one section, the most urgent first: conflict, what needs an answer, CI, ready to merge, no review yet, in review, drafts. The icon still counts only the ones that ask something of you. The *Waiting for review* section and its setting are gone, since nothing is hidden any more.

## [0.11.0] - 2026-11-04

### Added

- **Nudge a reviewer.** Right click one of your pull requests and pick **Nudge** to ask someone who commented or asked for changes to look again. Their mascot shakes (a new `nudged` mood, drawn for every built-in mascot), a sound plays and a notification shows, until they open the pull request; a second notification follows after 15 minutes. You can add a line of up to 140 characters. It needs a commit after their last activity, is spaced three hours apart and capped at three per person per pull request, and each nudge is louder than the last. It goes through GitHub (a new review request and a comment with a hidden marker), so it needs no server; it is the only thing PRPulse writes to GitHub. It is on by default for the person who receives it: Settings → **Notifications** has **React to nudges**, **Nudge sound** and **Sound**, which picks any macOS sound (Sosumi by default) or an audio file you drop into the sounds folder, and the mascot's menu can pause them.

### Fixed

- A pull request you were asked to review again shows in the list again. It used to stay hidden once you had reviewed it, even when the author asked for a new review.

## [0.10.0] - 2026-10-31

### Added

- **Sign in from the app.** On the connection step and in Settings, **Sign in with GitHub** runs `gh auth login --web` for you: PRPulse shows the one-time code, copies it, opens github.com/login/device and waits until you approve. **Paste token** fills the token field from the clipboard when it holds a GitHub token.
- **Your team's OAuth App.** Pick **Sign in with the browser**, paste the Client ID of an OAuth App someone on the team registered and sign in from the browser, with no token and no `gh`. A company can fill the id in with `defaults write io.github.felipeferrarini.prpulse OAuthClientID -string …` or a configuration profile. The README explains how to register the app.

### Changed

- **Generate token on GitHub** is a button now, and opens the token page with the `repo` and `read:org` scopes already ticked.
- **A simpler connection step.** The three ways to sign in (the `gh` login, the browser, a token) are a list where only the one you pick shows what to do, instead of everything at once. When `gh` is not installed, it shows the command to install it.

## [0.9.0] - 2026-10-31

### Added

- **What's new after an update.** The first time you open a new version, a window lists what changed in it, or in every version since the last one you were shown. It is opened once per update; turn it off with **Show what's new after updating**, in the window or in Settings → What's new.

## [0.8.0] - 2026-10-31

### Added

- **Stacks.** Pull requests in a GitHub stack are put together in one row, with a layers icon, how many there are, and their place (`1/3`) on each of them. Click it and the list becomes that stack, bottom first, with two actions: review the stack as a whole (one conversation that sees all of its pull requests, from the bottom to the top) or review each one. The same goes for your own pull requests. A host without stacks, like GitHub Enterprise Server, shows the plain list.
- **Several pull requests at once.** **Select** above the list of reviews puts a checkbox on each row (a stack ticks all of its own), and **Review together** gives the chosen ones, from any repository, to one conversation, or **Review each** starts one for each. A review of several repositories opens in the first one's folder and can read the clones of the others, but not write to them. The request text has a new `{urls}` placeholder for the list.

## [0.7.0] - 2026-10-30

### Added

- **What's new.** A page in Settings with what changed in each version of PRPulse: the current one open, the earlier ones one click away. It reads the changelog that ships with the app.

### Changed

- The setup wizard has a step for reviews with Claude (turn them on, see whether Claude Desktop and Claude Code are ready, choose who approves), before the mascot.
- While the setup wizard or Settings is open, PRPulse shows in the Dock and the app switcher (⌘Tab), with a menu bar of its own (Quit, the editing commands, Close), so the window can be found again after another app takes the front. It goes back to the menu bar alone when the last window closes.

### Fixed

- Every step of the setup wizard now scrolls when its content is taller than the window (the Exceptions step cut off its last switch), and so does the list of pages in Settings.

## [0.6.0] - 2026-10-30

### Added

- **Review with Claude.** On a pull request waiting for your review, the `⋯` menu and the right click have a new action that opens a session in Claude Desktop with the request already written. If you have a review skill under `~/.claude` (yours or a plugin's), the request names it; otherwise it asks for a review focused on performance, security and code and project conventions. Only the PR's address and number go in the request, never its title or description. It needs Claude Desktop on the Mac, and the session opens in the repository's clone, which PRPulse finds in your usual folders (or asks for) so Claude can read the code.
- **Reviews in the background.** With Claude Code installed and signed in, "Review with Claude" runs the review on its own, without opening anything. A `✦` button in the panel header lists the reviews in progress (what the agent is reading, how long it has been going) and the ones done; opening one shows the review, with buttons to continue it in Claude Desktop or Terminal, copy it or try again. A notification and the mascot tell you when it is ready. The agent reads the code and the PR on its own (`gh pr view`, `gh pr diff`, `git log`…). Settings → Agents → **Approvals** decides the rest. **Automatic**, the default, uses Claude Code's auto mode, and PRPulse keeps the review read-only on top of it: commands run in a sandbox where the repository folder cannot be written and only GitHub can be reached, and editing files, changing git or writing to GitHub is denied. **Ask me** makes anything beyond reading wait with what it wants to do shown, with a notification and the mascot, and Allow or Deny answers it once. A review is stopped after 20 minutes. A note under a finished review says how to ask Claude Desktop to import it into its session list (Help → Troubleshooting → Import Claude Code CLI sessions). The menu keeps "Open draft in Claude Desktop" as the other choice, and the draft is also what you get without Claude Code.
- **Follow-ups.** Under a review that is ready there is a box to ask more in the same conversation, for a while after it finished (and after that PRPulse picks the session up again). Stop interrupts the answer and keeps the review.
- **A default project per organization.** If you keep all of an organization's projects under one root folder and run your sessions there, set that folder in Settings → Agents: every review of the organization opens in it. A folder picked for a single repository wins over it, and when PRPulse asks where a repository is, a checkbox sets the answer for the whole organization.
- **Settings → Agents:** turn the action on or off, see whether Claude Desktop and Claude Code are ready (and what to do when the latter is not signed in), choose who approves (Automatic or Ask me), pick the skill (automatic by default), set the default projects, edit the request text and see or forget the folders chosen for single repositories.

## [0.5.4] - 2026-10-30

### Fixed

- The setup wizard and the Settings window can now be dragged by their top strip, where a title bar would be. They have no title bar, and their content took every click, so they stayed stuck in the middle of the screen.

## [0.5.3] - 2026-10-30

### Fixed

- When finishing the wizard fails (no connection, no access to the organization, SSO not authorized, rate limit), the last step now says why. Before, the message was only shown in the connection step, so *Finish* looked like it did nothing.

## [0.5.2] - 2026-10-30

### Fixed

- The mascot step of the wizard now scrolls when there are more mascots than fit in the window (for example with many of your own packs). The title and the *Show on screen* switch stay in place.

## [0.5.1] - 2026-10-30

### Added

- Two separate switches for bots, in the Exceptions step of the wizard and in Settings, both working on the same list of bot accounts (the ones GitHub marks as bots, plus yours): *Ignore comments from bots* (on, as before) and *Ignore pull requests opened by bots*, which keeps Dependabot, Renovate and the like out of the review list even when they ask for your review. Both are on by default, also after updating: turn the second one off in Settings → Exceptions to see those PRs again.

## [0.5.0] - 2026-10-30

### Added

- A mascot that lives in the bottom right corner of the screen, reacts to the state of your pull requests (calm, asleep, alert with a count, jumping for joy with a speech bubble when something new arrives, worried about PRs that wait for 3 days or more, thinking while it refreshes, sad when GitHub is out of reach) and can be dragged anywhere. Click it to open the panel, right click it for its menu.
- Six characters: Brasa, Byte, Gota, Broto, Nimbo and Seixo. Your own go in `~/Library/Application Support/PRPulse/Mascots/` as a `sprites.png` sheet and a `mascot.json`.
- A last step in the setup wizard to pick the mascot, a Mascot page in Settings (character, size, position, your own characters) and a Show mascot item in the menu bar icon's menu.
- `make mascots` redraws the built-in mascots.

### Notes

- The mascot is on by default and says hello once after the update. Turn it off in Settings or from the menu bar icon.

## [0.4.2] - 2026-10-29

### Changed

- One icon everywhere: the app icon, the big and the small icons in the setup wizard and the logo in the popover header now use the same pull request glyph, orange and ink as the menu bar pill. The wizard shows the pill itself, with its count.

### Fixed

- The rings around the icon in the setup wizard came in from the top left corner instead of leaving the icon. Now a single ring leaves the icon, spreads and fades, slowly, and the animation stops while it is hidden.

## [0.4.1] - 2026-10-29

### Changed

- Much less memory: the panel's content is built when it opens and dropped when it closes, and the lists only build the rows you can see. With 90 pull requests the app went from 85 MB to 42 MB open and 20 MB idle in our measurements.
- `PRPULSE_DEMO=many` shows 90 fake pull requests, to try long lists.

## [0.4.0] - 2026-10-29

### Added

- More than one organization: pick several in the wizard or in Settings. PRs from all of them share the lists, and each row shows `owner/repo` when more than one is watched.
- A **Waiting for review** section under My PRs: your own PRs that went a number of days (2 by default, 1 to 7 or off in Settings) without a review. It never counts in the icon or in notifications, and each row has a Copy link button.
- A **⋯** menu on every row: open on GitHub, copy the link, and mute the repository (review rows only).
- A global shortcut, ⌥⌘P, to open and close the panel. It can be turned off in Settings.
- A **Diagnostics** page in Settings: version, last sync, GitHub request budget and a button that copies a report for bug reports. The report has no token, organization or PR names.
- The update window shows the version's changelog section as release notes.

### Changed

- Repositories to ignore are stored as `owner/name`. Settings saved by earlier versions are converted on the first launch.
- The settings window is taller to fit the new options.

## [0.3.0] - 2026-10-29

### Added

- Self update with [Sparkle](https://sparkle-project.org): the app checks for new versions and installs them in the background. Turn it off in Settings, or use "Check for Updates…" in the right click menu or in Settings. Updates are verified with an EdDSA signature, so they don't need an Apple Developer ID.
- `make appcast` signs the DMG and writes the update feed that is attached to each release.

## [0.2.0] - 2026-10-29

### Added

- A redesigned popover: action filters (review, changes, reply, CI, conflict, merge), a waiting time on every row that turns amber after a day and red after three, and a toggle between a single view and a side by side one, remembered between launches.
- A new menu bar icon: a drawn pull request glyph that becomes one orange pill with the count when something needs you, rings out for a new item and turns red on error.
- A right click menu on the icon: refresh now, open the organization's PRs on GitHub, a notifications switch, settings, about and quit.
- A new setup wizard with a live preview of the popover, a final "all set" step, and organizations ordered by how much you worked in them over the last 90 days.
- Repositories to ignore are listed from the organization instead of typed by hand.
- A new settings window with a sidebar. It counts unsaved changes, marks the section they are in, and lets you discard them or save with Cmd+S.
- Requests to you now come first in the review list.
- `make screenshots` renders the README pictures with fake data.

### Changed

- The wizard and the settings window have no system title bar: rounded corners, their own close button, Esc to close.
- The popover is its own panel anchored under the icon, so changing its layout no longer makes it jump.

## [0.1.0] - 2026-10-29

First release: the My PRs and To review lists in the menu bar, an icon that changes with the state, notifications that fire once per item, a setup wizard, English and Portuguese, a Homebrew cask.
