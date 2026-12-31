# Written by packaging/macos/cask.sh in momoElbn/vramless. Don't edit it here.
cask "vramless" do
  version "0.9.0"

  on_macos do
    sha256 "a16a87f51b7d3ff53cb49978b718990c41b8ad096695f82c1c049a83f9f01310"

    url "https://github.com/momoElbn/vramless/releases/download/v0.9.0/Vramless-macOS.dmg"

    app "Vramless.app"
    binary "#{appdir}/Vramless.app/Contents/Resources/bin/vramless"

    # The app may not be notarized: without this macOS then refuses to open it.
    postflight_steps do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Vramless.app"]
    end
  end
  on_linux do
    on_arm do
      sha256 "a023cd36024c59824a84f8d30db580801e824cf3f92b6e4c1aa5613f6136b1cf"
      url "https://github.com/momoElbn/vramless/releases/download/v0.9.0/vramless_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "db966626498a66a2e4e58751933cf3d7cf6a63b33701d1fcee2424185697234a"
      url "https://github.com/momoElbn/vramless/releases/download/v0.9.0/vramless_#{version}_linux_amd64.tar.gz"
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
