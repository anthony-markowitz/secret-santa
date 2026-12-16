# Secret Santa site: context for Claude

## What this is
A static GitHub Pages site (public repo) that walks ~20 family members through our
Christmas Eve Secret Santa on DrawNames. Audience: all iPhone users, several older and
not tech-savvy. Optimize for big text, few taps, zero logins. Each person gets an
individual iMessage from Anthony containing just the page URL (link preview = og.png).

Live URL: https://anthony-markowitz.github.io/secret-santa/
DrawNames group invite: https://www.drawnames.com/t/qJ4lX6k
DrawNames iOS app: https://apps.apple.com/us/app/drawnames-secret-santa-app/id932002377

## Key facts (keep the page consistent with these)
- Event: Thursday, Dec 24, 2026, Christmas Eve at cousin JJ and Patrick's (Big Patrick; they're hosting). $50 limit. 20 participants.
- Deadline: draw a name + wish list done by **Saturday, Dec 19, 10am**.
- Gifts: wrapped, tag says "To: [name]" with no "From".
- Household exclusions are already configured in DrawNames; don't mention them on the page.
- Two Patricks are listed in DrawNames as "Big Patrick" and "Little Patrick".
- Guess-your-Santa reveal game at the party: undecided, not on the page yet.

## DrawNames behavior (verified by Anthony's screen recordings, Dec 16 2026)
App (recommended, "Easiest"):
- Invite link -> "Join via app" -> pick your name. **No email or account needed.**
- Home shows "Add gifts" then "Draw a name" directly underneath.
- "Add gifts" opens Gift Finder (product search). Typing shows **"Add '<text>' as text"**
  under the suggestions; that adds free-text wishes. Wish list asks for "at least 3 gifts"
  (a minimum, not a cap).
- "My wish list" has a **Hobbies and interests** box (pencil icon).

Web browser:
- Invite link -> "Continue in the browser" -> pick name -> **email required** ("Join via
  email", iOS may offer Hide My Email) or Google/Facebook/Apple buttons (Apple path untested)
  -> 5-digit code emailed (iOS autofills) -> may ask "Pick a wish list" (choose
  "Make a new wish list") -> optional age/gender screen ("I'll do this later" skips).
- **Draw a name** is far down the group page: below the full list of names and
  "Add a children's wish list", under "My drawn name".
- Gift Finder on web did NOT show "Add as text". Web users: tap + on a product, paste a
  store link, or write ideas in Hobbies and interests (⋯ -> Edit).

Business model: free; earns affiliate commissions on Gift Finder/Amazon links.

## Page content decisions
- Steps: 1 Join (app "Recommended"; browser is a fallback with a "Heads up" warning:
  email + code, harder free-text ideas, must come back via this page), 2 Draw a name (+ screenshot tip),
  3 Add 3 gift ideas + Hobbies and interests.
- "What to write": 3 gift ideas (things you'd like; a small luxury is great) and the
  Hobbies box (what you're into, treats, sizes/colors, things to skip).
- Plan timeline, FAQ, footer "Text Anthony".
- Design: warm & festive. Pine #14432f, cranberry #c4203a, gold #e8b64c.
  DM Serif Display headings, Nunito Sans body. Light/dark via CSS light-dark().

## Privacy
The repo and site are PUBLIC. Keep family details to first names already on the page.
Put the family roster, phone notes, and message drafts in `private/` (gitignored).
Never commit screen recordings (gitignored).

## Workflow
- Edit `index.html` directly; keep it a single self-contained file.
- After layout changes, check at 375px width (iPhone) in light and dark mode.
- If the title/tagline changes, regenerate og.png: `tools/render-og.sh`.
- Commit and push to main; Pages redeploys in ~1 min. iMessage caches link previews,
  so preview changes may take a while to show for already-sent links.
- Anthony sends all messages himself. Draft text, don't send anything.

## Open items / possible next steps
- Decide on the guess-your-Santa reveal game; if yes, add an "On the night" section.
- Friday evening / Saturday morning: reminder text for anyone still marked
  "Hasn't drawn a name yet" in DrawNames.
- After the deadline, consider updating the page (e.g., "Wish lists are in, happy shopping").
