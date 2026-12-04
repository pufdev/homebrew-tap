cask "sleepy" do
  version "0.3.0"
  sha256 "6f279fc54f106e2715321c8c1530be4378ae97f8c0f75adcecfb071ff0b4181b"

  url "https://github.com/pufdev/sleepy/releases/download/v#{version}/Sleepy-#{version}.zip"
  name "Sleepy"
  desc "Menu bar shutdown timer"
  homepage "https://github.com/pufdev/sleepy"

  depends_on macos: :sequoia

  app "Sleepy.app"
end
