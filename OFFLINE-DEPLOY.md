# Offline deployment (intranet, GitHub-only egress)

This repo is designed to be cloned through GitHub into a restricted intranet
and used fully offline with the Copilot agent on Windows. Skills must not
depend on external websites at use time; external links are provenance only.

## Install

```powershell
git clone https://github.com/basara123789/CopilotSkills.git
cd CopilotSkills
.\install.ps1 -Target C:\path\to\your\project   # project skills: <project>\.github\skills
# or
.\install.ps1 -User                             # user skills: $HOME\.copilot\skills
```

Update later with `git pull` in this repo, then re-run `install.ps1`.

## What works offline

- All skills under `.github/skills/` — plain Markdown instructions, no network needed.
- `vendor/componentry/` — selected MIT-licensed React components copied into
  this repo (see `vendor/componentry/README.md` for the list, dependencies,
  and license). Copy a `.tsx` file into your project; adjust the `cn` import
  to your project's utility path.

## What does NOT work offline

- Scrolltide (scrolltide.co), 21st.dev, and CodePen are external websites.
  The `free-ui-resources` skill lists them for home/outside use only.
  Scrolltide's library builds are not vendored here: their license allows
  use in your own/client websites but prohibits redistributing the builds
  as templates or kits. Their GitHub skill repos (scrolltide/ai-studio-skill,
  scrolltide/components-skill) can be cloned directly through GitHub if
  intranet policy allows cloning third-party repos.
- npm packages (e.g. framer-motion) still need an internal registry or a
  pre-populated node_modules; vendored components list their dependencies.
