<div align="center">

<img src="packaging/devboard.svg" width="88" alt="">

# Devboard

**Know which of your GitLab merge requests need you, and why the others are waiting.**

A desktop app for Ubuntu, written in [Blood](https://github.com/anomalyco/blood).

[Install](#install) · [Features](#features) · [Privacy](#privacy-and-security) · [Build from source](#build-from-source)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/your-turn-dark.png">
  <img src="docs/images/your-turn-light.png" alt="The Your turn tab: four merge requests, each with its pipeline, approvals and next step" width="900">
</picture>

</div>

## Why Devboard

When you have merge requests open in several projects, finding out where each one stands means opening them one by one.
Is the pipeline green? Who has approved? Is something blocking it, and is that something you?

Devboard puts the answers in one window. For every open merge request you created, it shows the pipeline, who approved,
and either the next step for you or what it is waiting for.

## Features

- **Your turn.** Only the merge requests you can act on now, each with the step to take: merge it, resolve conflicts,
  fix the pipeline or resolve threads. Drafts are left out.
- **Created by me.** Everything you have open, sorted into ready, needs work and waiting, with the reason.
- **Failed jobs by name.** Each one links straight to its log.
- **Desktop notifications.** When a merge request is approved or becomes ready, or its pipeline fails.
- **Works offline.** The last list stays on screen, marked with its time, until GitLab can be reached again.
- **Quick to use.** Filter by project or state, search, or do it all from the keyboard.
- **Open about its cost.** The status bar shows the CPU, memory and network that Devboard itself uses.
- **Light and dark.** Follows your desktop.

<img src="docs/images/created-by-me.png" alt="The Created by me tab, sorted into ready, needs work and waiting" width="900">

## Install

You need Ubuntu 22.04 or newer on a 64-bit Intel or AMD computer.

1. Download `devboard_0.5.0_amd64.deb` from [Releases](https://github.com/mohsen-mohseni/devboard/releases).
   If it isn't there yet, [build it from source](#build-from-source).
2. In the folder you downloaded it to, run:

   ```sh
   sudo apt install ./devboard_0.5.0_amd64.deb
   ```

3. Open **Devboard** from your apps.

To uninstall it, run `sudo apt remove devboard`.

## Connect to GitLab

1. Enter your GitLab address, such as `https://gitlab.com` or your company's own.
2. Choose **Create a token**. GitLab opens in your browser with the name and the read-only `read_api` access already
   selected.
3. Create the token, copy it, paste it into Devboard and choose **Connect**.

If the link doesn't work on your version of GitLab, open **The link didn't work?** for the steps to do it by hand.

<img src="docs/images/sign-in.png" alt="The sign-in page, with a button that creates a token on your GitLab" width="720">

## Keyboard shortcuts

| Key | Action |
|---|---|
| `1` `2` | Switch tabs |
| `J` `K` | Move down or up the list |
| `Enter` | Open the merge request in your browser |
| `/` | Find a project or title |
| `R` | Refresh now |

Devboard also refreshes by itself, from every 5 seconds to every hour.

## Privacy and security

- **Read-only.** The `read_api` token can't change anything in GitLab.
- **Your token stays on your computer.** It is kept in `~/.local/share/devboard`, which only your account can open, and is
  sent only to your GitLab. **Sign out** removes it, along with the saved list.
- **Nothing in between.** Devboard talks directly to your GitLab. Its own server accepts connections only from your
  computer and doesn't store the token.
- **Encrypted.** Addresses without `https://` are refused unless you allow them.

## Self-hosted GitLab

- Your GitLab must support TLS 1.3, and your computer must trust its certificate.
- For a GitLab without HTTPS, start Devboard with `devboard-app --allow-http`. Your token is then sent unencrypted.
- GitLab Community Edition doesn't report how many approvals are missing, so Devboard leaves that number out.

## Good to know

- Devboard runs while its window is open, and so do its notifications. Closing the window stops it.
- It reads your 200 most recently updated merge requests.
- To use a browser tab instead of the window, run `devboard --open`.

## Built with Blood

Devboard's server is written in [Blood](https://github.com/anomalyco/blood): the GitLab client, the rules that decide
what each merge request needs, and the web server behind the window. It compiles to a single program of about 6 MB with
the whole interface inside. A small Python script shows that interface in a native window, using GTK and WebKit.

Blood is pre-alpha, so building Devboard needs the exact version named below.

### Build from source

You need Blood 0.0.28 and Clang 16 or newer.

```sh
git clone https://github.com/mohsen-mohseni/devboard.git
cd devboard
blood check && blood test   # check the code and run the tests
packaging/build-deb.sh      # writes dist/devboard_0.5.0_amd64.deb
```

### Project layout

| Path | What it does |
|---|---|
| `src/verdict.blood` | Decides whether a merge request is ready, waiting or needs work |
| `src/action.blood` | Decides your next step |
| `src/gitlab.blood` | Asks GitLab and prepares the list |
| `src/usage.blood` | Measures what Devboard itself uses |
| `src/main.blood` | Command line and local server |
| `src/page.blood` | The interface (HTML, CSS and JavaScript) |
| `window/devboard-app` | The native window |
| `packaging/` | The Ubuntu package |

## Contributing

Bug reports, ideas and pull requests are welcome. Start with the [contributing guide](.github/CONTRIBUTING.md), and report
security problems [privately](.github/SECURITY.md).

## License

Devboard is available under the [MIT License](LICENSE).
