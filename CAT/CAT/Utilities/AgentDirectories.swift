import Foundation

nonisolated enum AgentDirectories {
    /// Well-known hidden directories used by AI coding agents.
    static let knownNames: Set<String> = [
        ".claude",
        ".openClaw",
        ".cursor",
        ".codex",
        ".aider",
        ".copilot",
    ]
}
