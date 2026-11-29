# Contributing

Thanks for helping. This list is deliberately narrow, so please read this before opening a pull request.

## What belongs here

A **technique** is a named method that someone can follow: the Pomodoro Technique, the Eisenhower Matrix, the Cornell note-taking system. Each technique gets up to three kinds of link, in this order:

1. **Origin.** Where the method came from: the creator's own site, book or original paper. Skip it if nothing reliable exists online.
2. **Guides.** Up to three of the clearest explanations of how to use the method.
3. **Research.** Peer-reviewed studies, reviews or meta-analyses that test the method or the mechanism behind it. Link an open-access copy when there is one, otherwise the DOI.

## What doesn't belong

- Apps, tools, templates, courses and printables.
- "Best apps", "top 10" and other roundup articles.
- General advice pages that aren't about one named method ("how to be more productive").
- Pages behind a paywall, sign-up form or cookie wall that hides the content.
- Pages built mainly to sell something or to earn affiliate commission.
- AI-generated pages.

## What makes a good guide

- It explains how to do the technique, step by step, rather than just describing it.
- It says where the method came from and doesn't overstate the evidence.
- It's written by someone who knows the subject, and it adds something the guides already listed don't.

When a new guide is better than one already listed, propose a swap instead of adding a fourth.

## Adding a new technique

Open a pull request that adds the technique to the right section, with:

- One objective sentence describing the technique.
- The origin link, if one exists.
- At least one guide that meets the bar above.

If you aren't sure whether something counts as a technique, open an issue first.

## Evidence labels

Each technique has one label, based only on the research linked under it:

- 🟢 **Strong:** tested directly many times, including meta-analyses.
- 🟡 **Some:** a few direct tests, or mixed results.
- 🟠 **Indirect:** only the mechanism behind it has been studied.
- ⚪ **Untested:** no studies of whether it works yet.

Add a sentence saying what the label rests on, and use the same dot in the "Find a Technique" table. If you add or replace a study that changes the picture, update the label in the same pull request. Maintainers redraw the banner (`media/src/banner.html`, rendered with `media/render.sh`) when a technique is added.

## Format

- One link per line: `- [Title](https://example.com/page) - Description.`
- Descriptions start with a capital letter, end with a period, and say who wrote the page and what it adds.
- Use the page's own title, shortened if it's long.
- Use clean URLs, with no tracking parameters.
- Keep each pull request to one technique or one link.

## Disclosure

If you wrote the page you're adding, or you work for the site that published it, say so in the pull request. That's fine, and it doesn't count against you. Every link has to meet the same bar, including the maintainers' own articles.

## Checks

A GitHub Action runs [awesome-lint](https://github.com/sindresorhus/awesome-lint) on every pull request. You can run it locally with `npx awesome-lint`.
