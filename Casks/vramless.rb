# Written by packaging/macos/cask.sh in momoElbn/vramless. Don't edit it here.
cask "vramless" do
  version "0.8.2"

  on_macos do
    sha256 "cd4c5e9ead46626a20a9f1f51d268c1a8b6d50917a3110ca79719ba362ccd6da"

    url "https://github.com/momoElbn/vramless/releases/download/v0.8.2/Vramless-macOS.dmg"

    app "Vramless.app"
    binary "#{appdir}/Vramless.app/Contents/Resources/bin/vramless"

    # The app may not be notarized: without this macOS then refuses to open it.
    postflight_steps do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Vramless.app"]
    end
  end
  on_linux do
    on_arm do
      sha256 "f713a6d87e7ab3ba856bbc7f78fd07f41670a53d863a7a9505aec34694302932"
      url "https://github.com/momoElbn/vramless/releases/download/v0.8.2/vramless_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "690ed7c5b4a7ab18d2769f77eabb99a7f41b13378a68ffe0d847a35d5fdaa879"
      url "https://github.com/momoElbn/vramless/releases/download/v0.8.2/vramless_#{version}_linux_amd64.tar.gz"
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
