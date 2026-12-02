cask "sleepy" do
  version "0.1.0"
  sha256 "19215580425d7b321e1b7a0c3b1e01ec548d238e6da7da0f63c9d791b7e1b324"

  url "https://github.com/pufdev/sleepy/releases/download/v#{version}/Sleepy-#{version}.zip"
  name "Sleepy"
  desc "Menu bar shutdown timer"
  homepage "https://github.com/pufdev/sleepy"

  depends_on macos: :sequoia

  app "Sleepy.app"
end
