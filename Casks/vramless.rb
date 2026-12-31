# Written by packaging/macos/cask.sh in momoElbn/vramless. Don't edit it here.
cask "vramless" do
  version "0.8.4"

  on_macos do
    sha256 "9e6de5ffe45e47e14dd97f48576e69bcfd2976e5c5e47e8fa8f22eef840794a0"

    url "https://github.com/momoElbn/vramless/releases/download/v0.8.4/Vramless-macOS.dmg"

    app "Vramless.app"
    binary "#{appdir}/Vramless.app/Contents/Resources/bin/vramless"

    # The app may not be notarized: without this macOS then refuses to open it.
    postflight_steps do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Vramless.app"]
    end
  end
  on_linux do
    on_arm do
      sha256 "aed4e54b810a2312b7b347bdf77c3d05e10dc781fc184ea751ac13e53b1437a2"
      url "https://github.com/momoElbn/vramless/releases/download/v0.8.4/vramless_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "c479d5e30d174036dd96e854b47f6ffb703bd93b5d66c81b3221292eef48bf48"
      url "https://github.com/momoElbn/vramless/releases/download/v0.8.4/vramless_#{version}_linux_amd64.tar.gz"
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
