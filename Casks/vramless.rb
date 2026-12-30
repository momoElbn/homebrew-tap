# Written by packaging/macos/cask.sh in momoElbn/vramless. Don't edit it here.
cask "vramless" do
  version "0.8.0"

  on_macos do
    sha256 "6d0330aca8180eb45f5a56ae05012bf64f7b7cc0fc0e9b5f71d84a5181ad0988"

    url "https://github.com/momoElbn/vramless/releases/download/v0.8.0/Vramless-macOS.dmg"

    app "Vramless.app"
    binary "#{appdir}/Vramless.app/Contents/Resources/bin/vramless"

    # The app may not be notarized: without this macOS then refuses to open it.
    postflight_steps do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Vramless.app"]
    end
  end
  on_linux do
    on_arm do
      sha256 "75fa5f7dcfb150b8d4c666ba1c29ed8c31a7ec37ab7d694273fd1842e3a9ec48"
      url "https://github.com/momoElbn/vramless/releases/download/v0.8.0/vramless_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "bb8e00a3bd68acfb72348f252fb5db121112874398564bdbded7dddf4f694a44"
      url "https://github.com/momoElbn/vramless/releases/download/v0.8.0/vramless_#{version}_linux_amd64.tar.gz"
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
