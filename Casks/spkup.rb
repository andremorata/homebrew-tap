cask "spkup" do
  version "0.10.2"
  sha256 "67f41820c6dbeb09391d8a4219a6cfbfaa9fdc8e82ddfb2d4e0113fc80401532"

  url "https://github.com/andremorata/spkup/releases/download/v#{version}/spkup-#{version}-macos-arm64-notarized.zip"
  name "spkup"
  desc "Push-to-talk dictation with local speech recognition"
  homepage "https://github.com/andremorata/spkup"

  livecheck do
    url :url
    regex(/^v(\d+\.\d+\.\d+)$/i)
    strategy :github_releases do |json, regex|
      json.filter_map do |release|
        next if release["draft"] || release["prerelease"]

        ver = release["tag_name"][regex, 1]
        next unless ver

        ver if release["assets"].any? { |asset| asset["name"] == "spkup-#{ver}-macos-arm64-notarized.zip" }
      end
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "spkup-#{version}-macos-arm64/spkup.app"

  zap trash: [
    "~/Library/Application Support/spkup",
    "~/Library/Caches/spkup",
    "~/Library/Logs/spkup",
  ]

  caveats <<~EOS
    spkup requires macOS 14.4 or later.
  EOS
end
