# typed: false
# frozen_string_literal: true

# Generated from packaging/homebrew/vaquero.rb.tmpl in stazelabs/vaquero by
# scripts/formula, run by the release workflow. DO NOT EDIT.
class Vaquero < Formula
  desc "Local-first ticket tracker with coordination for agents"
  homepage "https://github.com/stazelabs/vaquero"
  version "0.1.11"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/stazelabs/vaquero/releases/download/v0.1.11/vaquero_0.1.11_darwin_amd64.tar.gz"
      sha256 "e8a5d4f69a580a70894157673b791b3a768e549886296cf982bcb740de70d164"

      define_method(:install) do
        bin.install "vaquero"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/stazelabs/vaquero/releases/download/v0.1.11/vaquero_0.1.11_darwin_arm64.tar.gz"
      sha256 "4f3b978421444321edb39d834b51246a60b2b0342e129cee73b09ba02ee4a20c"

      define_method(:install) do
        bin.install "vaquero"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/stazelabs/vaquero/releases/download/v0.1.11/vaquero_0.1.11_linux_amd64.tar.gz"
      sha256 "e4744d7f741f79dfb39e4b7909f2c1f20c9b0359dfab151361e97e472341ae30"
      define_method(:install) do
        bin.install "vaquero"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/stazelabs/vaquero/releases/download/v0.1.11/vaquero_0.1.11_linux_arm64.tar.gz"
      sha256 "b452b7b7595dc1aab69f05145af058d4431abb611b51dfda2a97dbf49f91b9d8"
      define_method(:install) do
        bin.install "vaquero"
      end
    end
  end

  service do
    run [opt_bin/"vaquero", "serve"]
    keep_alive true
    log_path var/"log/vaquero.log"
    error_log_path var/"log/vaquero.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vaquero version")
  end
end
