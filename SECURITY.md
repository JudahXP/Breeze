# Reporting a vulnerability

Please report security issues in the compiler, runtime, package manager, editor integrations or installers privately. The current 0.7.x line receives fixes. If an older version is affected, include its version too.

1. Use [Report a vulnerability](https://github.com/JudahXP/Breeze/security/advisories/new) when available. Otherwise use a private contact listed on [the maintainer’s profile](https://github.com/JudahXP). If neither option is available, open an issue asking only for a private contact channel. Keep all technical details private.
2. Include the commit or version, OS, architecture, target, exact command and a minimal example using synthetic data. Explain the impact and any prerequisites. Redact credentials, personal data and local paths.
3. Coordinate disclosure with the maintainer while the report is investigated and a fix is prepared. Avoid public reproducers, patches or CI logs that reveal the issue.

Breeze runs native code. Only build trusted sources and dependencies. Review imported projects before opening them with the Unity importer or enabling editor tooling.
