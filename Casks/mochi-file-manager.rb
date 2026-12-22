cask "mochi-file-manager" do
  version "1.0.19"
  sha256 "f6313d8dac56053d62cb5772abebcb002559ba0e98aab235ebf760d77802682e"

  url "https://github.com/BardiaT94/Mochi/releases/download/v#{version}/Mochi.dmg"
  name "Mochi"
  desc "Calm file manager with split panels, deep search and a built-in terminal"
  homepage "https://github.com/BardiaT94/Mochi"

  auto_updates true
  depends_on macos: ">= :big_sur"

  app "Mochi.app"

  zap trash: [
    "~/Library/Application Support/mochi",
    "~/Library/Caches/mochi",
  ]

  caveats <<~EOS
    Mochi is not notarized by Apple. The first time, open it once, then go to
    System Settings > Privacy & Security and click "Open Anyway".
  EOS
end
