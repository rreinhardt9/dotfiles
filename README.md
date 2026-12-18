# My Dotfiles

Because of the .vim submodules, don't forget to clone using `git clone --recursive repo` to get all of the submodules as well.

Once you've cloned it, just make some some symlink (be sure to use full paths) `ln -s dotfilesource linkedfile`

- Import Solarized.terminal into your terminal profiles and make it the default using the terminal preferences menu. This will make the solarized profile in vim look way better.
- I use FiraCode font from [the fira code repo](https://github.com/tonsky/FiraCode).
- Use brew to install the silver searcher `brew install the_silver_searcher`
- Diff so fancy makes the diffs so fancy `brew install diff-so-fancy`

## `prs` — browse GitHub PRs from the terminal

`bin/prs` is an fzf picker over `gh api graphql` for browsing pull requests you're
reviewing or that are yours. Setup:

1. Install dependencies: `brew install gh fzf jq`
2. Authenticate gh: `gh auth login`
3. Symlink the script onto your `PATH`:
   `ln -s ~/dev/dotfiles/bin/prs ~/.local/bin/prs`
   (`~/.local/bin` is already added to `PATH` in `.zshrc`/`.bashrc` — adjust the
   source path if you cloned dotfiles somewhere other than `~/dev/dotfiles`)
4. Run `prs` (PRs requesting your review) or `prs mine` (your open PRs). `prs --help`
   lists all presets and flags.
