class Ok < Formula
  desc "Terminal-first password manager with TUI for vault, sync and secrets"
  homepage "https://github.com/OpenKeyring/oak-keyring"
  version "0.8.0-preview.3"
  license "MIT"
  head "https://github.com/OpenKeyring/oak-keyring.git", branch: "master"

  livecheck do
    url :homepage
    regex(/^v?(\d+(?:\.\d+)*(?:-[\w.]+)?)$/i)
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/OpenKeyring/oak-keyring/releases/download/v0.8.0-preview.3/ok-v0.8.0-preview.3-aarch64-apple-darwin.tar.gz"
      sha256 "a7de873474d35e8a96f9fafb20c16a09e6f18090f5a8a5052a98627ec3709a4e"
    end
    on_intel do
      url "https://github.com/OpenKeyring/oak-keyring/releases/download/v0.8.0-preview.3/ok-v0.8.0-preview.3-x86_64-apple-darwin.tar.gz"
      sha256 "4d17cd0d5d7410901a1b627718b97eb5d89e65d85f024812b7fb7246bd4e80b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OpenKeyring/oak-keyring/releases/download/v0.8.0-preview.3/ok-v0.8.0-preview.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9527bfc52cc09ec7bd7556ac8f6309c82f7f2eca8a71e85746fd7031974d049c"
    end
    on_intel do
      url "https://github.com/OpenKeyring/oak-keyring/releases/download/v0.8.0-preview.3/ok-v0.8.0-preview.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a3d52e5222471b2918f2410db94ce825996751c0c963eecde98f31071d6ccae2"
    end
  end

  def install
    bin.install "ok"
  end

  test do
    system bin/"ok", "--version"
  end
end
