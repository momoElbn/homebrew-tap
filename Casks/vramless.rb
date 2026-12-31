# Written by packaging/macos/cask.sh in momoElbn/vramless. Don't edit it here.
cask "vramless" do
  version "0.8.5"

  on_macos do
    sha256 "a238f6968283367683f422b04e433786aaffdf41d304a2efc1fd21ef5ae6bb0b"

    url "https://github.com/momoElbn/vramless/releases/download/v0.8.5/Vramless-macOS.dmg"

    app "Vramless.app"
    binary "#{appdir}/Vramless.app/Contents/Resources/bin/vramless"

    # The app may not be notarized: without this macOS then refuses to open it.
    postflight_steps do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Vramless.app"]
    end
  end
  on_linux do
    on_arm do
      sha256 "e7ea8e5c6711dc48f40975af10ae61e58b84030fb2ed8d7e77aa7ca98feea1ce"
      url "https://github.com/momoElbn/vramless/releases/download/v0.8.5/vramless_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "65e8c6c1b010d8fa09607408c72818481a8be2b537e63db8ecfe616ae7c7bf74"
      url "https://github.com/momoElbn/vramless/releases/download/v0.8.5/vramless_#{version}_linux_amd64.tar.gz"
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
