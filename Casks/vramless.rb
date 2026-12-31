# Written by packaging/macos/cask.sh in momoElbn/vramless. Don't edit it here.
cask "vramless" do
  version "0.8.7"

  on_macos do
    sha256 "b779e3983177583aa9f74e9921fa452900296da09d3200edc8a68b51aa055eae"

    url "https://github.com/momoElbn/vramless/releases/download/v0.8.7/Vramless-macOS.dmg"

    app "Vramless.app"
    binary "#{appdir}/Vramless.app/Contents/Resources/bin/vramless"

    # The app may not be notarized: without this macOS then refuses to open it.
    postflight_steps do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Vramless.app"]
    end
  end
  on_linux do
    on_arm do
      sha256 "1c589305dc3a1e69b1f03ff6832dd8731cbc7e47848ddbb15531ffc5f95748c3"
      url "https://github.com/momoElbn/vramless/releases/download/v0.8.7/vramless_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "8a0b183118426eab7e1f87c26da66574c04f6498170d43631a7f24e7e3da749e"
      url "https://github.com/momoElbn/vramless/releases/download/v0.8.7/vramless_#{version}_linux_amd64.tar.gz"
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
