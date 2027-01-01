# Written by packaging/macos/cask.sh in momoElbn/vramless. Don't edit it here.
cask "vramless" do
  version "0.10.1"

  on_macos do
    sha256 "028e26d83e660cc0cc4ce76f247a0c9b6e9a6a56e0622b39be08a119020c8b1f"

    url "https://github.com/momoElbn/vramless/releases/download/v0.10.1/Vramless-macOS.dmg"

    app "Vramless.app"
    binary "#{appdir}/Vramless.app/Contents/Resources/bin/vramless"

    # The app may not be notarized: without this macOS then refuses to open it.
    postflight_steps do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Vramless.app"]
    end
  end
  on_linux do
    on_arm do
      sha256 "bdf944694db2d14f525adf76d69a5b5a751671507590be636a80e4fae3defb07"
      url "https://github.com/momoElbn/vramless/releases/download/v0.10.1/vramless_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "3317f2f8c7e7008fa85b59e26daaec02b24b7c3e1a46654bb0e1729f89fb349d"
      url "https://github.com/momoElbn/vramless/releases/download/v0.10.1/vramless_#{version}_linux_amd64.tar.gz"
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
