# Demo sheet 2 — Skills: anatomy and installation

**Slot:** 02:10–02:15 (5 minutes, hard stop) · **Leads into:** Exercise 17A, then Exercise 24
**Mode:** you drive. They have been typing for two hours — this is a deliberate breather.

> Verify the Settings path for uploading a Skill in your installed version the day before, and
> correct this sheet in pen.

## Prepare the day before

- [ ] Build the zip **correctly** once and keep it:
      `cd .claude/skills && zip -r ea-intro-planner.zip ea-intro-planner`
- [ ] Build a **broken** zip too, zipping the contents instead of the folder:
      `cd .claude/skills/ea-intro-planner && zip -r ../broken.zip .`
      You will show both. The broken one is the whole point of the demo.
- [ ] Rehearse the upload end to end, then **remove the skill again** so you can install it live.
- [ ] If your account state makes removal awkward, pre-record a 30-second screen capture of the
      install and play that instead. Decide this in advance, not at 02:12.
- [ ] Screenshot fallback slide: frontmatter, both zips, the Settings pane, the trigger test.

## Prepare 10 minutes before

- [ ] `.claude/skills/ea-intro-planner/SKILL.md` open in your editor, scrolled to the frontmatter,
      font large.
- [ ] A Finder/Explorer window showing both zips.
- [ ] An **empty new chat** ready — the trigger test must not run in a chat that already discussed skills.

## Run it (5 min)

**0:00 — The claim.** "Right now, each of you has a clever prompt in a text file that only you use.
A Skill is that prompt, versioned and shared."

**0:30 — The frontmatter.** Show `name:` and `description:` only. Scroll **past** the body —
say "the body is Exercise 17B, not now." Two rules:

- the folder name must equal `name:`;
- the `description` is the only thing that decides whether it ever fires.

**2:00 — The zip gotcha.** Open both zips side by side. In the good one the first entry is the
**folder**; in the broken one it is `SKILL.md`. Say: *this is the single most common installation
failure, and it fails silently.*

**3:00 — Install.** Settings → Capabilities → Skills → upload the good zip. Confirm it is listed and
enabled.

**4:00 — The trigger test.** New chat. Type what a colleague would type, **not** the skill name:

```
I have a stack of papers on my desk and I need to work out what my introduction
section should cover. Where do I start?
```

If it fires: "the description did that." If it does not: "then the description is wrong — and fixing
descriptions is exactly Exercise 17A." Both outcomes teach; say which you expected.

## Do not show

The skill body · writing a skill from scratch · MCP servers · the other four `ea-*` skills beyond
naming them. Exercise 17B exists for early finishers.

## The sentence that must land

> A Skill turns "Alex has a clever prompt" into "the group has a documented, versioned procedure."

## Transition

"Exercise 17A first — write a description that would actually trigger. Then Exercise 24, install your
own. Twenty minutes for both, and I will come round."
