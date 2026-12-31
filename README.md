# Devboard

Your open GitLab merge requests on one page, written in [Blood](https://github.com/anomalyco/blood).
Each row shows **project / title, pipeline, who approved, and whether it's ready to merge**, or what it is waiting for.

## Install on Ubuntu

Needs Ubuntu 22.04 or newer on a 64-bit Intel or AMD computer.

    sudo apt install ./devboard_0.4.0_amd64.deb

Open **Devboard** from your apps. It starts Devboard in the background and opens the dashboard in your browser.
Closing the tab leaves it running: right-click the icon and choose **Stop** to end it. `sudo apt remove devboard` uninstalls it.

You can also start it from a terminal with `devboard --open`, or `devboard --port 4800` for another port.

The first time, choose **Create a token** and paste the token. It only needs `read_api`.

## Use

- **Your turn:** what needs you now, across all your lists: merge, review, fix or resolve threads. Drafts are left out.
- **Notify me:** a desktop notification when a merge request is approved or becomes ready, its pipeline fails, or
  someone asks for your review. It works while the dashboard is open in a browser tab, even in the background.
- **Failed pipelines:** the names of the failed jobs, each linked to its log.
- **Keyboard:** `1`–`4` tabs, `J` / `K` move, `Enter` open, `/` find, `R` refresh.
- **Filters:** by project, by state, or by searching (press `/`).
- **Refresh every:** 5 seconds to 1 hour, remembered in this browser.
- **Status bar:** whether GitLab can be reached, and the CPU, memory and network use of the computer running Devboard.
- **Offline:** the last list stays on screen with its time, and Devboard tries again at least every 30 seconds.
  To still have it after closing the browser, tick "Remember me" when you connect.

## Where the token goes

It stays in your browser, with the last list: until you close the tab, or longer if you tick "Remember me". **Sign out** removes both.
The server listens on 127.0.0.1 only, passes the token to GitLab with each request, and never stores it.

## Self-hosted GitLab

Enter its address on the sign-in page. Limits:

- It must support **TLS 1.3**, and this machine must trust its certificate.
- Plain `http://` is refused unless you start Devboard with `--allow-http`, which sends your token unencrypted.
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
| `src/system.blood` | CPU, memory and network counters |
| `src/main.blood` | Command line, routes and server |
| `src/page.blood` | The page (HTML, CSS and JavaScript) |
| `packaging/` | The Ubuntu package |

Devboard reads the 200 most recently updated merge requests per list. Blood is pre-alpha, so expect changes when you upgrade it.
