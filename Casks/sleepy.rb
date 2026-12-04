cask "sleepy" do
  version "0.2.0"
  sha256 "5f55666368bf5d7eb81e5c5159ef3984ed61985a23af69657985d43be1c15d2b"

  url "https://github.com/pufdev/sleepy/releases/download/v#{version}/Sleepy-#{version}.zip"
  name "Sleepy"
  desc "Menu bar shutdown timer"
  homepage "https://github.com/pufdev/sleepy"

  depends_on macos: :sequoia

  app "Sleepy.app"
end
