# typed: false
# frozen_string_literal: true

# Generated from packaging/homebrew/vaquero.rb.tmpl in stazelabs/vaquero by
# scripts/formula, run by the release workflow. DO NOT EDIT.
class Vaquero < Formula
  desc "Local-first ticket tracker with coordination for agents"
  homepage "https://github.com/stazelabs/vaquero"
  version "0.1.13"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/stazelabs/vaquero/releases/download/v0.1.13/vaquero_0.1.13_darwin_amd64.tar.gz"
      sha256 "2d711fe6067ada25360f344b906d1e6463f42e3ee985f2f031c2baf5232ff062"

      define_method(:install) do
        bin.install "vaquero"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/stazelabs/vaquero/releases/download/v0.1.13/vaquero_0.1.13_darwin_arm64.tar.gz"
      sha256 "face8a3fd1934eb23e4d34e5c8fa78edf5385af87e52c687f4a6f871ea77e29c"

      define_method(:install) do
        bin.install "vaquero"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/stazelabs/vaquero/releases/download/v0.1.13/vaquero_0.1.13_linux_amd64.tar.gz"
      sha256 "f1256c52b8f18fa38b560ef8c3757daea676799334bfb014f44a6dc26a3c0cd8"
      define_method(:install) do
        bin.install "vaquero"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/stazelabs/vaquero/releases/download/v0.1.13/vaquero_0.1.13_linux_arm64.tar.gz"
      sha256 "ed700979808a344b8d0d1043d96a0823410c132dae1496899ca6c1fa20f955db"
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
