# PR: Add support for Anthropic Workload Identity Federation (keyless auth)

## Summary

This PR adds support for Anthropic's Workload Identity Federation (WIF), enabling keyless authentication for Anthropic LLM providers. When `ARCHESTRA_ANTHROPIC_WIF_ENABLED=true` is set, the API key requirement is lifted and authentication is handled via cloud provider workload identity.

## Changes

### New Files
- **`platform/backend/src/clients/anthropic-credentials.ts`** — WIF credential provider with `isAnthropicWifEnabled()` check function, following the same pattern as `bedrock-credentials.ts`

### Modified Files

| File | Change |
|------|--------|
| `platform/backend/src/config.ts` | Added `wifEnabled` config field reading `ARCHESTRA_ANTHROPIC_WIF_ENABLED` |
| `platform/backend/src/clients/llm-client.ts` | Made Anthropic API key optional when WIF is enabled (uses `KEYLESS_PROVIDER_API_KEY_PLACEHOLDER`) |
| `platform/backend/src/services/system-key-manager.ts` | Registered "Anthropic Workload Identity Federation" as a keyless provider |
| `platform/.env.example` | Added `ARCHESTRA_ANTHROPIC_WIF_ENABLED` env var with documentation |
| `docs/pages/platform-deployment.md` | Documented `ARCHESTRA_ANTHROPIC_WIF_ENABLED` env var in LLM Provider Configuration section |

## Definition of Done

- [x] Configurable via `ARCHESTRA_ANTHROPIC_WIF_ENABLED` environment variable
- [x] Environment variable documented in `docs/pages/platform-deployment.md` and `platform/.env.example`
- [x] Added sub-section under existing "Anthropic" section in docs with configuration guidance
- [x] Registered as keyless provider in `system-key-manager.ts` (auto-creates system API key)
- [x] Works with existing `ARCHESTRA_ANTHROPIC_BASE_URL` for custom endpoints

## How to Use

1. Set `ARCHESTRA_ANTHROPIC_WIF_ENABLED=true` in your environment
2. Ensure your cloud provider workload identity is configured (GCP service account, AWS IAM role, or Azure Managed Identity)
3. No API key needed — authentication is handled by the cloud provider's identity layer
4. Optionally set `ARCHESTRA_ANTHROPIC_BASE_URL` for custom proxy/endpoint

## Test Plan

1. Without `ARCHESTRA_ANTHROPIC_WIF_ENABLED` — existing API key auth continues to work (backward compatible)
2. With `ARCHESTRA_ANTHROPIC_WIF_ENABLED=true` — system key is auto-created, no API key error shown
3. Provider appears in keyless provider list and models are discoverable
