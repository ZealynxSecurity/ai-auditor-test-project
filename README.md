# AI Auditor Test Project

A small Foundry project with **3 Solidity contracts** and **5 planted vulnerabilities**.

Use it to test the AI security-auditing skill you build in the
[Zealynx Academy — AI Auditor Builder](https://academy.zealynx.io/ai-agents/security/build-ai-auditor)
course (Step 10: *Testing Against Real Code*).

---

## What's inside

| File | LOC | Bugs |
|------|----:|-----:|
| `src/VulnerableVault.sol` | ~40 | 2 |
| `src/BrokenOracle.sol`    | ~30 | 2 |
| `src/UnsafeToken.sol`     | ~50 | 1 |

Total: **~130 LOC, 5 bugs**.

The bugs cover a realistic mix of beginner-to-intermediate severity classes:
access control, reentrancy, oracle staleness, precision loss, and missing
slippage protection.

---

## Quick start

```bash
git clone https://github.com/ZealynxSecurity/ai-auditor-test-project
cd ai-auditor-test-project

# Confirm it compiles
forge build
```

Then copy your `.claude/skills/` directory into this project (or install your
skill globally) and run it:

```bash
/security-scan
```

---

## How to score yourself

After your skill runs, compare its findings against
[`expected-findings.json`](./expected-findings.json) and compute:

- **Precision** = real bugs found ÷ total findings reported
- **Recall**    = real bugs found ÷ 5

**Good for a first version:** Precision > 50%, Recall > 40%, and at minimum
the reentrancy bug should be detected.
**Excellent:** Precision > 80%, Recall > 60%.

---

## Requirements

- [Foundry](https://book.getfoundry.sh/getting-started/installation) (`forge`)
- Solidity 0.8.20 (set in `foundry.toml`)

No external dependencies — everything compiles standalone.

---

## ⚠️ Warning

These contracts contain **intentional vulnerabilities**. They are for
educational use only. **Do not deploy them to any network.**

---

## License

MIT — see [LICENSE](./LICENSE).
