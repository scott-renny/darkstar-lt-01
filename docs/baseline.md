# Endpoint baseline and acceptance

Recorded work: December 6–13, 2026. Documentation established December 16.

| Check | Acceptance criterion | Status |
|---|---|---|
| Host identity | Standard hostname | Recorded complete |
| Docker | Disposable hello-world container succeeds | Recorded pass |
| WSL | Approved distribution starts | Pending |
| SSH | Intended key authenticates; unauthorized access denied | MAIN-01 follow-up |
| Endpoint protection | Firewall, encryption, Secure Boot, Defender and updates assessed | Pending |
| Recovery | Approved DRP and successful restore | Dependency |
| Audit script | Run without elevation; review output and unknown states | Pending |

Preserve the existing laptop customization and configuration. Hermes remains independent; no provisioning or integration is required. Keep raw evidence private and publish only reviewed summaries. Formal control acceptance requires GRC review. NetBird migration remains deferred.

## December 16 follow-up

December 16 follow-up: hostname confirmed, Docker client and engine 29.10.1 and disposable hello-world execution passed; WSL 3.0.5.0 reported docker-desktop running under WSL 2. A separate Linux development distribution was not verified. Remote-access software presence was checked, not connectivity. No full audit, recovery acceptance or legacy infrastructure retirement is implied.
