# Devboard

The GitLab merge requests you created, in one window, written in [Blood](https://github.com/anomalyco/blood).
Each row shows **project / title, pipeline, who approved, and whether it's ready to merge**, or what it is waiting for.

## Install on Ubuntu

Needs Ubuntu 22.04 or newer on a 64-bit Intel or AMD computer.

    sudo apt install ./devboard_0.5.0_amd64.deb

Open **Devboard** from your apps. It has its own window, and closing the window stops it. Links to GitLab open in your browser.
`sudo apt remove devboard` uninstalls it.

If you prefer a browser tab, run `devboard --open` in a terminal instead.

The first time, enter your GitLab address and choose **Create a token**. GitLab opens with the name and the `read_api`
access already filled in: create the token, copy it and paste it into Devboard. If the link doesn't work on your GitLab,
the sign-in page has the steps to do it by hand.

## Use

- **Your turn:** which of the merge requests you created need you now: merge, fix or resolve threads. Drafts are left out.
- **Notify me:** a desktop notification when a merge request is approved or becomes ready, or its pipeline
  fails. It works while Devboard is open, even in the background.
- **Failed pipelines:** the names of the failed jobs, each linked to its log.
- **Keyboard:** `1` `2` tabs, `J` / `K` move, `Enter` open, `/` find, `R` refresh.
- **Filters:** by project, by state, or by searching (press `/`).
- **Refresh every:** 5 seconds to 1 hour, remembered for next time.
- **Status bar:** whether GitLab can be reached, and what Devboard itself uses: CPU, memory, and the data
  exchanged with GitLab since it started. The app window counts too, and is most of the memory.
- **Offline:** the last list stays on screen with its time, and Devboard tries again at least every 30 seconds.
  To still have it after closing Devboard, leave "Remember me" ticked when you connect.

## Where the token goes

It stays on this computer, with the last list: until you close Devboard, or longer with "Remember me". The app window keeps
it in `~/.local/share/devboard`, which only you can open. **Sign out** removes both.
The server listens on 127.0.0.1 only, passes the token to GitLab with each request, and never stores it.

## Self-hosted GitLab

Enter its address on the sign-in page. Limits:

- It must support **TLS 1.3**, and this machine must trust its certificate.
- Plain `http://` is refused unless you start Devboard with `devboard-app --allow-http`, which sends your token unencrypted.
- Community Edition doesn't report how many approvals are missing, so that number is left out.

## Build

Needs Blood 0.0.28 and Clang 16 or newer.

    blood check && blood test
    blood build -o devboard         # the program
    packaging/build-deb.sh     # dist/devboard_<version>_amd64.deb

| File | Contents |
|---|---|
| `src/verdict.blood` | Decides ready, waiting or needs work |
| `src/action.blood` | Decides what you should do next |
| `src/gitlab.blood` | The GitLab query and the rows made from it |
| `src/usage.blood` | What Devboard itself uses |
| `src/main.blood` | Command line, routes and server |
| `src/page.blood` | The page (HTML, CSS and JavaScript) |
| `window/devboard-app` | The app window (Python, GTK and WebKit) |
| `packaging/` | The Ubuntu package |

Devboard reads the 200 most recently updated merge requests you created. Blood is pre-alpha, so expect changes when you upgrade it.
