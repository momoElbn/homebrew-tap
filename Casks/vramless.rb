# Written by packaging/macos/cask.sh in momoElbn/vramless. Don't edit it here.
cask "vramless" do
  version "0.8.6"

  on_macos do
    sha256 "5d00476b0fe023858d9908d7c77253a87bc325b1b7f3e35cb4facdf04740f9a6"

    url "https://github.com/momoElbn/vramless/releases/download/v0.8.6/Vramless-macOS.dmg"

    app "Vramless.app"
    binary "#{appdir}/Vramless.app/Contents/Resources/bin/vramless"

    # The app may not be notarized: without this macOS then refuses to open it.
    postflight_steps do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Vramless.app"]
    end
  end
  on_linux do
    on_arm do
      sha256 "abd221c71c956c5e7e9c0ffce1d72e441ba573198ddce9f1d9871eda85815cb7"
      url "https://github.com/momoElbn/vramless/releases/download/v0.8.6/vramless_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "0b9e6f283cc914bbbad1935edd79e1932042cf67b67198fb3028cc6d4fad5def"
      url "https://github.com/momoElbn/vramless/releases/download/v0.8.6/vramless_#{version}_linux_amd64.tar.gz"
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
