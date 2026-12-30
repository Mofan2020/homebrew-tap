# frozen_string_literal: true

cask "fastets" do
  version "2.0.0"

  on_arm do
    sha256 "3d12de76b321f5949075759380cb0114df2bb79437a4141f187ff854ced4c1a4"

    url "https://github.com/Mofan2020/FastETS/releases/download/v#{version}/FastETS-macOS-arm64.zip"
  end
  on_intel do
    sha256 "8b5d414b12527f71ca07e409510e0d7d07324aa46a22aba245234c7f14a9c04a"

    url "https://github.com/Mofan2020/FastETS/releases/download/v#{version}/FastETS-macOS-x64.zip"
  end

  name "oh?"
  desc "Homework helper for ETS100 listening exercises"
  homepage "https://github.com/Mofan2020/FastETS"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Oh.app"

  uninstall quit: "com.skyc8266.oh"

  caveats <<~EOS
    The app is ad-hoc signed and not notarised. macOS may ask you to allow it
    in System Settings → Privacy & Security the first time you open it.
  EOS
end
