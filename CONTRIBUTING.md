# Contributing

*Excerpted from <https://github.com/pacstall/pacstall/wiki/Pacscript-101>.*

## Creating a PR

* Please **do not** create Pacscripts on GitHub. We use pre-commit to ensure
  that our repo is of the highest quality, and using GitHub will bypass those
  checks. We **will not** accept any PR suspected of being made entirely using
  tools that do not use git directly.

## PR Etiquette

* Please **do not** click the "Update branch" button every time your branch is
  out of date. This will cause unnecessary spam to our Discord, will waste the
  CIs time, and clutter the squash commit.

* Please test your package locally before creating a PR. Preferably you should
  test on your own computer, along with the [Pacstall docker
  container](https://github.com/pacstall/repo-maintain/pkgs/container/pacstall).
  We are not your package testers, nor should you expect us to be. We may help
  you along the way, but do not ask us to test. That is your job.

* Use the "Add suggestion to batch" button to group related suggestions into a
  single commit, instead of making multiple commits.

## LLM (AI) contributions

All pull requests that contain code written by large language models (AI "chatbots"),
in whole or in part, ***must*** disclose such use. Commits using AI ***must***
include the `Co-authored-by: ${AI Tool Used}` field or they will not be merged.
Both a written disclosure in the pull request's description *and*
the `Co-authored-by` field must be given.

While these programs are incredibly useful tools for outlining, problem solving,
and bug fixing, they still frequently make mistakes, introduce more than necessary,
hallucinate nonexistent variables, and diverge from the codebase's formatting style.

In any case, all code, whether human or machine written, will be reviewed by humans
and should be adequately tested, but the standards used in the review process
may differ depending on the origin of the code.
