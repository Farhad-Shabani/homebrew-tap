cask "aria" do
  version "0.15.1"
  sha256 "5a7c02475f780e6842108b2280fd34f3245668bea8e9f7c3b619b4e6d09737dc"

  url "https://github.com/Farhad-Shabani/aria/releases/download/v#{version}/Aria.dmg"
  name "Aria"
  desc "Local voice assistant for dictation, speech, and AI agents"
  homepage "https://github.com/Farhad-Shabani/aria"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Aria.app"
  binary "#{appdir}/Aria.app/Contents/Helpers/aria"

  uninstall launchctl: "io.github.farhad-shabani.aria.daemon",
            quit:      "io.github.farhad-shabani.aria.mac"

  zap quit:  "io.github.farhad-shabani.aria.inputmethod.Dictation",
      trash: [
        "~/.aria",
        "~/Library/Input Methods/AriaInputMethod.app",
        "~/Library/Logs/aria-daemon.log",
        "~/Library/Preferences/io.github.farhad-shabani.aria.mac.plist",
      ]
end
