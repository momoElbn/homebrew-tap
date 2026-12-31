# Written by packaging/macos/cask.sh in momoElbn/vramless. Don't edit it here.
cask "vramless" do
  version "0.9.1"

  on_macos do
    sha256 "266cb33becb780a47571a2f2b0ec9a448cb95f29aaa96ccdd2fdecfa258c3625"

    url "https://github.com/momoElbn/vramless/releases/download/v0.9.1/Vramless-macOS.dmg"

    app "Vramless.app"
    binary "#{appdir}/Vramless.app/Contents/Resources/bin/vramless"

    # The app may not be notarized: without this macOS then refuses to open it.
    postflight_steps do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Vramless.app"]
    end
  end
  on_linux do
    on_arm do
      sha256 "20edc9eba8c1d78cde8c97edca6b4330c6d291da93ea62e9a070f701bde407a8"
      url "https://github.com/momoElbn/vramless/releases/download/v0.9.1/vramless_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "aeabd4e09ed114cb93f5cd23cc40ab0c15cc65b0cf94838ebb752e8bc86e9bdb"
      url "https://github.com/momoElbn/vramless/releases/download/v0.9.1/vramless_#{version}_linux_amd64.tar.gz"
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
