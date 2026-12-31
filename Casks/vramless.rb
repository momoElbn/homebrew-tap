# Written by packaging/macos/cask.sh in momoElbn/vramless. Don't edit it here.
cask "vramless" do
  version "0.9.2"

  on_macos do
    sha256 "eeb8d31e7175d3528dfd66a3a35935edef2f171b57825e69cc5c5cb32d8fa578"

    url "https://github.com/momoElbn/vramless/releases/download/v0.9.2/Vramless-macOS.dmg"

    app "Vramless.app"
    binary "#{appdir}/Vramless.app/Contents/Resources/bin/vramless"

    # The app may not be notarized: without this macOS then refuses to open it.
    postflight_steps do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Vramless.app"]
    end
  end
  on_linux do
    on_arm do
      sha256 "4c3c863e9005c7ee6c710a81d4760b6b31c8f3395c7ee0ad2984b4bdf5550998"
      url "https://github.com/momoElbn/vramless/releases/download/v0.9.2/vramless_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "adb13addf5f0d730e35ce3813c58bd22134a737299604a9644b399e328815527"
      url "https://github.com/momoElbn/vramless/releases/download/v0.9.2/vramless_#{version}_linux_amd64.tar.gz"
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
