# PicoClaw

Ultra-lightweight personal AI assistant/agent framework written in Go.
Inspired by [nanobot](https://github.com/HKUDS/nanobot).

## Project Structure

```
cmd/picoclaw/main.go    # CLI entry point (agent, gateway, auth, cron, skills commands)
pkg/
  agent/                # Agent loop, context management, memory
  auth/                 # OAuth & token management
  bus/                  # Message bus system
  channels/             # Multi-channel integrations (Telegram, Discord, Slack, etc.)
  config/               # Configuration management
  cron/                 # Scheduled task service
  heartbeat/            # Heartbeat service
  logger/               # Logging system
  migrate/              # Migration from OpenClaw
  providers/            # LLM provider abstractions (Claude, OpenAI, Zhipu, Groq, etc.)
  session/              # Session management
  skills/               # Skill loading & installation
  tools/                # Built-in tools (shell, filesystem, web, edit, etc.)
  utils/                # Utilities
  voice/                # Voice transcription (Groq)
skills/                 # Built-in skill definitions (github, summarize, tmux, weather, etc.)
config.example.json     # Configuration template
```

## Build & Development

Go module: `github.com/sipeed/picoclaw`

```bash
# Build
make build              # Build for current platform -> build/picoclaw-{platform}-{arch}
make build-all          # Build for all platforms

# Install
make install            # Build + install to ~/.local/bin + copy built-in skills

# Format
make fmt                # go fmt ./...

# Test
go test ./...           # Run all tests
go test ./pkg/...       # Run package tests only

# Dependencies
make deps               # go get -u ./... && go mod tidy
```

## Key Design Decisions

- Targets <$10 hardware with <10MB RAM
- Cross-platform: Linux, Darwin, ARM64, RISC-V, x86_64
- Multi-LLM provider support (Anthropic, OpenAI, Zhipu, Groq, Gemini, vLLM)
- Multi-channel messaging (Telegram, Discord, Slack, DingTalk, Feishu, WhatsApp, QQ, MaixCAM)
- Workspace at `~/.picoclaw/workspace/` with sessions, memory, skills, and agent personality files

## Testing

Test files are located alongside source in `pkg/` directories:
- `pkg/auth/` - OAuth, PKCE, token store tests
- `pkg/channels/` - Slack integration test
- `pkg/logger/` - Logger tests
- `pkg/migrate/` - Migration tests
- `pkg/providers/` - Claude & Codex provider tests

## Code Style

- Standard Go formatting (`go fmt`)
- No external linter configured yet
- Error handling follows Go idioms (return early on error)
- Package-level separation of concerns
