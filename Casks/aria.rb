cask "aria" do
  version "0.15.0"
  sha256 "6aa00811557bc6fc3467235a4cf95ba7622834c5fb758a1ea5b5bbd7ba68d652"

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
