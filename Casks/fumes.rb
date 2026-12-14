cask "fumes" do
  version "0.1.2"
  sha256 "2218ab391c3bbd3e98d38303ac92c296b154db2719025e35f0cfe1dc3c9e7847"

  url "https://github.com/andremorata/fumes/releases/download/v#{version}/fumes-#{version}.zip"
  name "Fumes"
  desc "Menu bar usage tracker for Claude Code, Codex and Gemini"
  homepage "https://github.com/andremorata/fumes"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Fumes.app"

  zap trash: [
    "~/Library/Application Support/Fumes",
    "~/Library/Preferences/com.andremorata.fumes.plist",
  ]
end
