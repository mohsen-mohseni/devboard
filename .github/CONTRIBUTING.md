# Contributing to Devboard

Thank you for helping. By taking part, you agree to the [Code of Conduct](CODE_OF_CONDUCT.md).

## Report a bug or suggest an idea

[Open an issue](https://github.com/mohsen-mohseni/devboard/issues/new/choose) and pick the form that fits. Search the
existing issues first.

Never include your GitLab token, and hide private project names, titles and addresses in screenshots.

Report security problems [privately](SECURITY.md), not in an issue.

## Change the code

For anything larger than a small fix, open an issue first, so we can agree on the idea before you spend time on it.

You need Ubuntu 22.04 or newer, Blood 0.0.28 and Clang 16 or newer. The README lists
[what each file does](../README.md#project-layout).

1. Fork the repository and create a branch.
2. Make your change. Add or update a test when you change what the Blood code does.
3. Check it:

   ```sh
   blood check
   blood lint
   blood test
   ```

4. If you changed the interface or the window, build the package with `packaging/build-deb.sh`, install it and try it.
5. Open a pull request that says what changed and why. Add a screenshot if it changes how Devboard looks.

## What fits Devboard

- It only reads from GitLab. Changes that need more than the `read_api` access need a discussion first.
- The token stays on the user's computer and goes only to their GitLab.
- The interface loads nothing from the internet.
- Text on screen is short and plain.

Contributions are released under the [MIT License](../LICENSE).
