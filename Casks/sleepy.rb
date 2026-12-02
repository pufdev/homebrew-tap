cask "sleepy" do
  version "0.1.1"
  sha256 "9b3a77e85274532e097cbd1360b0a3912afc5c957c052d27a0c6392c0bc92fc6"

  url "https://github.com/pufdev/sleepy/releases/download/v#{version}/Sleepy-#{version}.zip"
  name "Sleepy"
  desc "Menu bar shutdown timer"
  homepage "https://github.com/pufdev/sleepy"

  depends_on macos: :sequoia

  app "Sleepy.app"
end
