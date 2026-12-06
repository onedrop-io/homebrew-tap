# OneDrop's Homebrew tap

![onedrop: every git worktree running at its own URL](images/onedrop.png)

```sh
brew install onedrop-io/tap/onedrop
```

Every git worktree gets its own copy of your whole app (its database, queues and services, with a copy of your main
checkout's data) at its own URL, so you and your coding agents can each check your own work. It runs in your computer's
Docker with no account, sleeps when nobody's using it, and moves to [OneDrop](https://onedrop.io) with `onedrop link`
when your team needs to see it.

```sh
cd ~/code/shop
onedrop up                    # this worktree's copy, and its URL
onedrop status                # every worktree's URL

onedrop login                 # when your team needs to see it:
onedrop link                  # the repository's worktrees now run on OneDrop
onedrop url                   # a URL anyone on the project can open
```

The same commands (`url`, `open`, `status`, `exec`, `shell`, `logs`) work either way.

The first `onedrop up` offers to tell your coding agents (Claude Code, Codex, Cursor) how to use it, including writing
`.onedrop/dev`, the script that starts your app. Start with the [guide](https://docs.onedrop.io/guides/local-worktrees).

macOS and Linux (x86_64). Without Homebrew: `curl -fsSL https://onedrop.io/cli | sh`.

`Formula/onedrop.rb` follows each OneDrop release within the hour (`.github/workflows/update.yml`); change it in
OneDrop's repository (`desktop/cli/dist`), not here.
