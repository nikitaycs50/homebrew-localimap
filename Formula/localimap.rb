class Localimap < Formula
  desc "Local IMAP server for backing up and migrating mail with any mail client"
  homepage "https://localimap.com"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikitaycs50/localimap/releases/download/v0.1.0/localimap-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "3c3862c3cfb7a5e5c76270bc2dfbd3fd52c949e5f8430c178925b06a85713a54"
    end
    on_intel do
      url "https://github.com/nikitaycs50/localimap/releases/download/v0.1.0/localimap-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "97d60f2827ac6b0ba270f472b2cbdd887c9ba966cb1c32a66e30c33fb664ef1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nikitaycs50/localimap/releases/download/v0.1.0/localimap-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3825ffda979c5317584a0f1111e42ff73f20fed0d8e14cb4a7428227bf0bb10c"
    end
    on_intel do
      url "https://github.com/nikitaycs50/localimap/releases/download/v0.1.0/localimap-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aea6b2a8044d27a48e276eb65c1c41c57b97f94efd790cbc5909c44621c534a2"
    end
  end

  def install
    bin.install "localimap"
  end

  service do
    run [opt_bin/"localimap", "serve"]
    keep_alive crashed: true
    process_type :background
    log_path var/"log/localimap.log"
    error_log_path var/"log/localimap.log"
  end

  def caveats
    <<~EOS
      Open the dashboard (create an account, start the server, see setup steps):
        localimap

      Or run the server in the background and at login via Homebrew:
        brew services start localimap

      Mail client settings: server 127.0.0.1, IMAP port 1143, SMTP port 1025.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/localimap --version")
    ENV["LOCALIMAP_HOME"] = (testpath/"home").to_s
    system bin/"localimap", "account", "add", "brewtest", "--password", "secret"
    assert_match "brewtest", shell_output("#{bin}/localimap account list")
  end
end
