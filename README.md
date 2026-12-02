# Homebrew tap for LocalIMAP

[LocalIMAP](https://localimap.com/) is a free, open-source IMAP server that runs on
your own Mac or Linux computer, for backing up and migrating email with the mail
client you already use.

```sh
brew install nikitaycs50/localimap/localimap
```

or

```sh
brew tap nikitaycs50/localimap
brew install localimap
```

Start it at login with `brew services start localimap`, or open the dashboard with
`localimap`.

The formula in `Formula/localimap.rb` is updated automatically by the
[release workflow](https://github.com/nikitaycs50/localimap/blob/main/.github/workflows/release.yml)
of the main repository. Please report problems at
[nikitaycs50/localimap](https://github.com/nikitaycs50/localimap/issues).
