/**
 * Anthropic Workload Identity Federation (WIF) credential provider.
 * Enables keyless authentication via cloud provider workload identity.
 */
import config from "@/config";

/**
 * Check whether Anthropic WIF (keyless) auth is enabled.
 */
export function isAnthropicWifEnabled(): boolean {
  return config.llm.anthropic.wifEnabled;
}
