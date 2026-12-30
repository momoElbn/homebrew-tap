# Written by packaging/macos/cask.sh in momoElbn/vramless. Don't edit it here.
cask "vramless" do
  version "0.8.1"

  on_macos do
    sha256 "dac495b9ec41b63c28d7d5757188a62182b156f06e2e06586dda9fa649d1b38a"

    url "https://github.com/momoElbn/vramless/releases/download/v0.8.1/Vramless-macOS.dmg"

    app "Vramless.app"
    binary "#{appdir}/Vramless.app/Contents/Resources/bin/vramless"

    # The app may not be notarized: without this macOS then refuses to open it.
    postflight_steps do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Vramless.app"]
    end
  end
  on_linux do
    on_arm do
      sha256 "1c0e7316ba42e999d4b8ef364787f06dc9fccf9f14f4af5a41a180976cf388ef"
      url "https://github.com/momoElbn/vramless/releases/download/v0.8.1/vramless_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "75dca618d4e9ad5be1e49a9bf4fc6c8db8a1583494510bb37ba8d47aee3edf0d"
      url "https://github.com/momoElbn/vramless/releases/download/v0.8.1/vramless_#{version}_linux_amd64.tar.gz"
    end

    binary "vramless"
  end

  name "Vramless"
  desc "Coding agents on a scale-to-zero GPU in your own AWS account"
  homepage "https://vramless.com/"

  livecheck do
    skip "Written on release."
  end

  zap :not_required
end
