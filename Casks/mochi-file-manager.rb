cask "mochi-file-manager" do
  version "1.0.18"
  sha256 "61d99254e3d764f7e5918240c06573fe177d04e3505559b7f6a005d06b56e3f8"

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
