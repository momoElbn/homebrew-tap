# Written by packaging/macos/cask.sh in momoElbn/vramless. Don't edit it here.
cask "vramless" do
  version "0.10.0"

  on_macos do
    sha256 "86b93311e8a80110ea00fd84818f7bdd7da0e4b5a1aea2660be7ecf1f6f86295"

    url "https://github.com/momoElbn/vramless/releases/download/v0.10.0/Vramless-macOS.dmg"

    app "Vramless.app"
    binary "#{appdir}/Vramless.app/Contents/Resources/bin/vramless"

    # The app may not be notarized: without this macOS then refuses to open it.
    postflight_steps do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Vramless.app"]
    end
  end
  on_linux do
    on_arm do
      sha256 "1dadf25162997e5c1c7e4bc5a43edb7771c116b5acf954f978292dd9304c9571"
      url "https://github.com/momoElbn/vramless/releases/download/v0.10.0/vramless_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "80b9d4a8ee383b6c7970f8b4a28a3210c45e32c2fd2c7c0802e81ec2b27855b7"
      url "https://github.com/momoElbn/vramless/releases/download/v0.10.0/vramless_#{version}_linux_amd64.tar.gz"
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
