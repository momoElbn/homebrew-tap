# Written by packaging/macos/cask.sh in momoElbn/vramless. Don't edit it here.
cask "vramless" do
  version "0.8.3"

  on_macos do
    sha256 "5481f73ab54352606ff665d0c42807d7c6b16b0e9a312d7397ccf14b94018735"

    url "https://github.com/momoElbn/vramless/releases/download/v0.8.3/Vramless-macOS.dmg"

    app "Vramless.app"
    binary "#{appdir}/Vramless.app/Contents/Resources/bin/vramless"

    # The app may not be notarized: without this macOS then refuses to open it.
    postflight_steps do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Vramless.app"]
    end
  end
  on_linux do
    on_arm do
      sha256 "1b36d660b0576265d375e35569255fa6eff7ec03e76ba5d537afeb36e117f4fa"
      url "https://github.com/momoElbn/vramless/releases/download/v0.8.3/vramless_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "0645dd8400d5fd6e31056843f5404cf199692e18f2dea16ee078b9833d0b6b5c"
      url "https://github.com/momoElbn/vramless/releases/download/v0.8.3/vramless_#{version}_linux_amd64.tar.gz"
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
