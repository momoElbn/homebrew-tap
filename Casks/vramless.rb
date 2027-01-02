# Written by packaging/macos/cask.sh in momoElbn/vramless. Don't edit it here.
cask "vramless" do
  version "0.10.4"

  on_macos do
    sha256 "6277a7d30dd29349864f5478c7526f9f774c6c2df9040decc217c6042b63173b"

    url "https://github.com/momoElbn/vramless/releases/download/v0.10.4/Vramless-macOS.dmg"

    app "Vramless.app"
    binary "#{appdir}/Vramless.app/Contents/Resources/bin/vramless"

    # The app may not be notarized: without this macOS then refuses to open it.
    postflight_steps do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Vramless.app"]
    end
  end
  on_linux do
    on_arm do
      sha256 "4610ba2a64c951e6265a6dbe43c9fcbfd279b59a8093eb0f40a220d61056ef76"
      url "https://github.com/momoElbn/vramless/releases/download/v0.10.4/vramless_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "a35029da66aa735abae837fb37764d258de2a014c38f715b19779b220266cd39"
      url "https://github.com/momoElbn/vramless/releases/download/v0.10.4/vramless_#{version}_linux_amd64.tar.gz"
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
