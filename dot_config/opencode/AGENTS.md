When interacting with Cloudflare, use the cf CLI unless the project has a Wrangler configuration file.

<!-- BEGIN tanstack-source: src agent setup added this block, and src agent setup --remove removes it. -->
## TanStack Source

Some repositories are on TanStack Source (source.tanstack.com), a git forge for coding agents, and not on GitHub. Before your first forge action in a repository, run `src repo view --json nameWithOwner`. When it prints the repository, the repository exists on TanStack Source. When it fails, the repository is not on TanStack Source: use `gh` and git as usual. (Exit 4 means that src has no login: when a git remote of the repository is on source.tanstack.com, run `src auth login --web` and check again.) In a repository that exists on TanStack Source:

- Use the `src` CLI for every forge action: issues, pull requests, reviews, CI, secrets, variables, private files and assets. Never use `gh` there, because gh works only with GitHub. `src` takes gh's commands and flags, for example `src pr create --fill` and `src issue list`.
- Use `src` in place of git where it has the command: `src repo clone`, `src pr checkout`, `src repo sync`, and `src repo read-file` to read a file without a clone. Commit, branch and push with git: `src auth setup-git` gives git the login of `src`. Never put a token in a git URL or on a command line.
- Load the `source` skill before you start. It explains each `src` command and how the forge works.
<!-- END tanstack-source -->
