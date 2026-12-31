# Security policy

## Supported versions

Only the [latest release](https://github.com/mohsen-mohseni/devboard/releases/latest) gets security fixes.

## Report a problem

Please don't open a public issue. Use the
[private report form](https://github.com/mohsen-mohseni/devboard/security/advisories/new), which only the maintainer can
read.

Include the version (`dpkg -l devboard`), what happens, and the steps to repeat it. Never include a real GitLab token.

You'll get an answer in the report itself. Once a fix is released, the problem is published there, with credit to you if
you'd like it.

## What matters most

- Anything that exposes the GitLab token or sends it anywhere but the user's GitLab
- Another website or computer reaching Devboard's local server
- Text from GitLab, such as a merge request title, running as code

If your token may have leaked, revoke it in GitLab first, under **Access** > **Personal access tokens**.
