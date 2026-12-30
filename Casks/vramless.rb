# Written by packaging/macos/cask.sh in momoElbn/vramless. Don't edit it here.
cask "vramless" do
  version "0.6.0"

  on_macos do
    sha256 "31287a839a0625fac6fdbc67e8da6a01e495a80298b4c4202af589190038da2b"

    url "https://github.com/momoElbn/vramless/releases/download/v0.6.0/Vramless-macOS.dmg"

    app "Vramless.app"
    binary "#{appdir}/Vramless.app/Contents/Resources/bin/vramless"

    # The app may not be notarized: without this macOS then refuses to open it.
    postflight_steps do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Vramless.app"]
    end
  end
  on_linux do
    on_arm do
      sha256 "dbf3491b1bd44dab073c6ffbb32d282c48b3ccf878ee0c8ee889686e2af5a043"
      url "https://github.com/momoElbn/vramless/releases/download/v0.6.0/vramless_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "a70cf18ee8167c0746a970830d11f0aa7a9ed6ad130fd1022a95d15baffae692"
      url "https://github.com/momoElbn/vramless/releases/download/v0.6.0/vramless_#{version}_linux_amd64.tar.gz"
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
