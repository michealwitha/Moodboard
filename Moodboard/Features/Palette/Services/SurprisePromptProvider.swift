import Foundation

protocol SurprisePromptProviding {
    func nextPrompt() -> String
}

struct SurprisePromptProvider: SurprisePromptProviding {
    static let prompts: [String] = [
        "cozy candlelit bookstore",
        "rainy afternoon at a tiny bookstore",
        "storm over a quiet harbor",
        "sunwashed desert at dusk",
        "midnight neon rain",
        "spring moss and fresh mint",
        "romantic candlelit cafe",
        "foggy morning pine forest",
        "vintage peach paper",
        "icy twilight",
        "joyful sunny marigold",
        "moody noir"
    ]

    func nextPrompt() -> String {
        Self.prompts.randomElement() ?? "cozy candlelit bookstore"
    }
}
