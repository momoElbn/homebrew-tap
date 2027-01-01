# Written by packaging/macos/cask.sh in momoElbn/vramless. Don't edit it here.
cask "vramless" do
  version "0.10.3"

  on_macos do
    sha256 "53c284561541aef53e40e1adcc2c93725a6eee15b2d5306d04b98d871c3144bb"

    url "https://github.com/momoElbn/vramless/releases/download/v0.10.3/Vramless-macOS.dmg"

    app "Vramless.app"
    binary "#{appdir}/Vramless.app/Contents/Resources/bin/vramless"

    # The app may not be notarized: without this macOS then refuses to open it.
    postflight_steps do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Vramless.app"]
    end
  end
  on_linux do
    on_arm do
      sha256 "ecc0d50ac789a62c200fe67a66e278f5475d8779c4adf35d5a0886c8ab4850a6"
      url "https://github.com/momoElbn/vramless/releases/download/v0.10.3/vramless_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "4dcfac4f7ae1f0f1b93ba580ffff71d20eae527fba62d9b52a7333ca48ca8175"
      url "https://github.com/momoElbn/vramless/releases/download/v0.10.3/vramless_#{version}_linux_amd64.tar.gz"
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
