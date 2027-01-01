# Written by packaging/macos/cask.sh in momoElbn/vramless. Don't edit it here.
cask "vramless" do
  version "0.10.2"

  on_macos do
    sha256 "e448742d285a0828117e9ffb3a24a98c89ebf7ddb0db5dd3886926c801a46ea3"

    url "https://github.com/momoElbn/vramless/releases/download/v0.10.2/Vramless-macOS.dmg"

    app "Vramless.app"
    binary "#{appdir}/Vramless.app/Contents/Resources/bin/vramless"

    # The app may not be notarized: without this macOS then refuses to open it.
    postflight_steps do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Vramless.app"]
    end
  end
  on_linux do
    on_arm do
      sha256 "653910c1143376401ece4a33016d5be93a1aa50b76d338f78c3dcf30d7187c76"
      url "https://github.com/momoElbn/vramless/releases/download/v0.10.2/vramless_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "fba7d08508402cf0fe38e0e487286308285819d64a27f0c331971621b8be7f3d"
      url "https://github.com/momoElbn/vramless/releases/download/v0.10.2/vramless_#{version}_linux_amd64.tar.gz"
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
