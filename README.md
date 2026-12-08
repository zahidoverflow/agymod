# <img src="logo.png" width="36" height="36" align="top" alt="agymod logo" /> agymod

> Antigravity CLI (agy) Multi account manager with account auto-switches when quota is reached.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Bash](https://img.shields.io/badge/Shell_Script-121011?logo=gnu-bash&logoColor=white)](https://www.gnu.org/software/bash/)
[![GitHub](https://img.shields.io/badge/github-%23121011.svg?logo=github&logoColor=white)](https://github.com/zahidoverflow/agymod)

**agymod** is a lightweight, open-source account manager for Antigravity CLI (`agy`) that automatically rotates between multiple Google accounts when quota limits are reached. Work uninterrupted through API rate limits with seamless, identity-verified account switching.

---

## 📸 Preview

<details>
<summary><strong>Interactive Account Selector (<code>agymod --accounts</code>)</strong></summary>

<br>

![Interactive Account Selector](assets/interactive_selector.png)

</details>

<details>
<summary><strong>Quota &amp; Model Status Monitor</strong></summary>

<br>

![Quota Status Monitor](assets/quota_status.png)

</details>

---

## 🎯 Problem &amp; Solution

Antigravity CLI (`agy`) enforces a **5-hour rolling quota and a weekly quota per Google account**, interrupting long sessions with manual logouts and desktop keyring conflicts.

**agymod** solves this with:
- ✅ Automatic account rotation &amp; instant re-launch on quota
- ✅ Interactive account selector (`agymod --accounts` with `Ctrl+A` add &amp; `Ctrl+R` remove)
- ✅ One-command account addition, authentication, and removal
- ✅ Token identity verification (`id_token_email` &amp; JWT `id_token` email claim matching)
- ✅ Authoritative OS Keyring isolation &amp; synchronization
- ✅ Local-only token storage with strict `0600`/`0700` permissions

---

## 🚀 Quick Start

### Installation

**One-Liner Userspace Install (Recommended — No `sudo` required):**
```bash
curl -fsSL https://raw.githubusercontent.com/zahidoverflow/agymod/main/install.sh | bash
```

<details>
<summary><strong>Alternative Installation Methods (Direct Download, Global <code>sudo</code> &amp; Manual Git Clone)</strong></summary>

<br>

**Direct Userspace One-Liner (without `install.sh`):**
```bash
mkdir -p ~/.local/bin && curl -fsSL --proto '=https' --tlsv1.2 https://raw.githubusercontent.com/zahidoverflow/agymod/main/agymod -o ~/.local/bin/agymod && chmod +x ~/.local/bin/agymod
```

**Global Installation (Requires `sudo`):**
```bash
sudo curl -fsSL --proto '=https' --tlsv1.2 https://raw.githubusercontent.com/zahidoverflow/agymod/main/agymod -o /usr/local/bin/agymod && sudo chmod +x /usr/local/bin/agymod
```

**Manual Git Clone:**
```bash
git clone https://github.com/zahidoverflow/agymod.git
cd agymod
mkdir -p ~/.local/bin && cp agymod ~/.local/bin/
```

</details>

### Setup (2 minutes)

```bash
# Add and authenticate your accounts
agymod --add-account-auth your-email-1@gmail.com
agymod --add-account-auth your-email-2@gmail.com
agymod --add-account-auth your-email-3@gmail.com

# Or manage accounts interactively (Ctrl+A to add, Ctrl+R to remove)
agymod --accounts

# Verify setup
agymod --status
```

### Start Using

```bash
# Interactive session (auto-rotates and re-launches on quota)
agymod

# Interactive account selector menu
agymod --accounts

# Run a single prompt
agymod "solve this challenge"

# When quota is hit, just press Enter (or 'y') and it auto-switches & launches!
Did you hit quota? (Y/n)
>
[!] ACCOUNT-AUTH-ROTATED
```

---

## 📚 Commands Reference

```bash
# Account Management
agymod --accounts                           # Interactive selector (Ctrl+A add, Ctrl+R remove)
agymod --add-account-auth email@gmail.com   # Add account and authenticate (one command)
agymod --add-account email@gmail.com        # Add account only (authenticate later)
agymod --auth 1                             # Authenticate existing account (1-based index)
agymod --your-email@gmail.com               # Quick switch by email and launch
agymod --remove-account email@gmail.com     # Remove account by email or index
agymod --status                             # Full status overview

# Usage & Management
agymod                                      # Start interactive session
agymod "your prompt here"                   # Non-interactive prompt
agymod --your-email@gmail.com "prompt"      # Quick switch by email and run prompt
agymod --logs                               # View activity logs
agymod --reset                              # Reset all accounts, tokens, and state
agymod --help                               # Show help
```

---

## 💡 Usage Examples

<details>
<summary><strong>Example 1: Quick Email-Based Switching</strong></summary>

<br>

```bash
# Switch to specific account by email and launch agy
$ agymod --your-email-2@gmail.com
[->] Switched to: your-email-2@gmail.com (Account 2)

# Switch and run a single prompt
$ agymod --your-email-3@gmail.com "solve this challenge"
[->] Switched to: your-email-3@gmail.com (Account 3)
[agymod] Using account: your-email-3@gmail.com (3/3)
```

</details>

<details>
<summary><strong>Example 2: Long HackTheBox Challenge (Auto-Rotation)</strong></summary>

<br>

```bash
$ agymod
[agymod] Using account: your-email-1@gmail.com (1/3)

> solve this challenge...
> deeper investigation...
> trying different approach...

Did you hit quota? (Y/n)
>

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[!] ACCOUNT-AUTH-ROTATED
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Previous account: your-email-1@gmail.com
Current account:  your-email-2@gmail.com (2/3)

[agymod] Using account: your-email-2@gmail.com (2/3)
> continue investigation...
```

</details>

<details>
<summary><strong>Example 3: Removing Expired Accounts &amp; Adding New Ones</strong></summary>

<br>

```bash
# Remove an account whose subscription expired (automatically re-indexes remaining tokens)
$ agymod --remove-account old-account@gmail.com
[OK] Account removed: old-account@gmail.com

# Add and authenticate a new account
$ agymod --add-account-auth new-account@gmail.com
```

</details>

<details>
<summary><strong>Example 4: CTF Competition (Multi-Account Pool)</strong></summary>

<br>

```bash
# Setup 5 accounts for maximum uptime
for i in {1..5}; do
  agymod --add-account-auth account-$i@gmail.com
done

# Work continuously through the competition
agymod

# Quota rotation happens automatically across all 5 accounts
# 5 × 5-hour quota windows = continuous uninterrupted operation
```

</details>

---

## 🔧 Architecture &amp; Configuration

<details>
<summary><strong>How It Works (Token Isolation &amp; D-Bus Keyring Guard)</strong></summary>

<br>

1. **Isolated Token Storage**: Each account's OAuth token is stored separately in `~/.agymod/tokens/<index>-token.json` with `0600` permissions.
2. **Identity Verification**: Before loading or saving any token, `agymod` verifies the token's email claim (`.id_token_email` in `agy 1.5+` or decoded `.id_token` JWT in older versions) to prevent cross-account contamination.
3. **Keyring Isolation**: `agy` is executed with `DBUS_SESSION_BUS_ADDRESS="unix:path=/dev/null"` so desktop keyrings cannot silently overwrite the active account, while keeping `~/.gemini/antigravity-cli/antigravity-oauth-token` and `secret-tool` synchronized.
4. **Smart Auto-Rotation**: When quota is reached, `agymod` automatically skips unauthenticated or mismatched accounts and launches the next verified account.

```text
Account 1 Token ─┐
Account 2 Token ─┼─→ [agymod (verifies email & isolates D-Bus)] ─→ ~/.gemini/antigravity-cli/antigravity-oauth-token
Account 3 Token ─┘
                                      ↓
                                    [agy]
                                      ↓
                               Antigravity API
```

</details>

<details>
<summary><strong>Configuration Directory &amp; Custom Rotation Order (<code>sequence.json</code>)</strong></summary>

<br>

`agymod` stores all state locally inside `~/.agymod/`:

```text
~/.agymod/                 (chmod 700)
├── accounts.json          # Account registry (chmod 600)
├── state.json             # Current account & rotation counter (chmod 600)
├── sequence.json          # Custom account rotation order (chmod 600)
├── tokens/                (chmod 700)
│   ├── 0-token.json       # Account 1 OAuth token (chmod 600)
│   ├── 1-token.json       # Account 2 OAuth token (chmod 600)
│   └── 2-token.json       # Account 3 OAuth token (chmod 600)
└── agymod.log             # Activity log (chmod 600)
```

**All tokens stay local.** Never uploaded anywhere.

Edit `~/.agymod/sequence.json` to customize the rotation sequence:

```json
{
  "order": [0, 2, 1],
  "description": "Account rotation order. Modify 'order' array to change login sequence. Example: [0, 2, 1] means account 0 first, then 2, then 1"
}
```

This changes rotation from `[Account 1 → Account 2 → Account 3]` to `[Account 1 → Account 3 → Account 2]`.

</details>

<details>
<summary><strong>Requirements &amp; Dependency Installation (<code>agy</code>, <code>bash</code>, <code>jq</code>, <code>libsecret</code>)</strong></summary>

<br>

- **agy** — Antigravity CLI ([install here](https://antigravity.google/))
- **bash** 4.0 or higher
- **jq** — JSON processor *(auto-downloaded to `~/.local/bin/jq` over HTTPS if missing)*

**Manual Userspace `jq` Installation (No `sudo`):**
```bash
mkdir -p ~/.local/bin
curl -fsSL https://github.com/jqlang/jq/releases/download/jq-1.7.1/jq-linux-amd64 -o ~/.local/bin/jq && chmod +x ~/.local/bin/jq
```

**Package Manager Installation (Optional):**
```bash
# macOS
brew install jq

# Arch Linux / CachyOS
sudo pacman -S jq libsecret

# Ubuntu/Debian
sudo apt-get install jq libsecret-tools

# Fedora/RHEL
sudo dnf install jq libsecret
```

</details>

---

## 🔒 Security

- ✅ **Local Storage**: Tokens stored only in `~/.agymod/`
- ✅ **No Cloud Upload**: Your tokens never leave your machine
- ✅ **No Credential Logging**: OAuth tokens and secrets are never written to logs or process arguments (`ps aux`)
- ✅ **Token Identity Verification**: Validates `id_token_email` / JWT `id_token` email claims before saving or loading any token to prevent cross-account contamination
- ✅ **OS Keyring Isolation**: Isolates `agy` sessions from desktop keyring overwrite while keeping file and keyring tokens synchronized
- ✅ **Strict Permission Enforcement**: Enforces `umask 077`, `0700` on `~/.agymod` and `~/.gemini/antigravity-cli`, and `0600` on all token, state, and log files
- ✅ **Parameterized JSON Handling**: Uses parameterized `jq` `--arg` / `--argjson` bindings and strict email validation to prevent command or filter injection
- ⚠️ **Auto-Approval Flag**: `agymod` invokes `agy` with `--dangerously-skip-permissions` by default for uninterrupted workflows; only run it in trusted workspaces

---

## 🐛 Troubleshooting &amp; Comparison

<details>
<summary><strong>Troubleshooting Common Issues</strong></summary>

<br>

**`"Error: No accounts configured"`**
```bash
# Setup your first account
agymod --add-account-auth your-email@gmail.com
```

**`"Error: Current account not authenticated"` or `"Token mismatch"`**
```bash
# Re-authenticate the specific account (1-based index)
agymod --auth 1
```

**Quota exhausted across accounts**
Quota resets every **5 hours** (plus a weekly quota pool) per account. Either:
- Switch to another ready account via `agymod --accounts`
- Add more accounts with `agymod --add-account-auth` (or `Ctrl+A` inside `agymod --accounts`)

**`agy` not found**
```bash
# Ensure agy is installed and in PATH
which agy
agy --version
```

</details>

<details>
<summary><strong>Comparison with Alternatives</strong></summary>

<br>

| Feature | agymod | Manual Switching | CLIProxyAPI |
|---------|--------|------------------|------------|
| Automatic Rotation | ✅ | ❌ | ✅ |
| Interactive Selector (`--accounts`) | ✅ | ❌ | ❌ |
| Token Email Verification | ✅ | ❌ | ❌ |
| Local Token Storage | ✅ | ✅ | ✅ |
| Works with `agy` directly | ✅ | ✅ | ❌ (OpenAI API only) |
| Lightweight (Single Script) | ✅ | ✅ | ❌ (Go binary + server) |

</details>

---

## 📖 Documentation &amp; Contributing

- **[ABOUT.md](ABOUT.md)** — Detailed use cases and philosophy
- **[LICENSE](LICENSE)** — MIT License

Contributions are welcome! Fork the repo, create a feature branch, test thoroughly, and open a Pull Request.

---

**Made with ❤️ for builders who refuse to stop**

[![Star on GitHub](https://img.shields.io/badge/Star_on_GitHub-121011?style=flat&logo=github&logoColor=white)](https://github.com/zahidoverflow/agymod)
[![Follow on GitHub](https://img.shields.io/badge/Follow_%40zahidoverflow-121011?style=flat&logo=github&logoColor=white)](https://github.com/zahidoverflow)
