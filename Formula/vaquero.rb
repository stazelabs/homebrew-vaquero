# typed: false
# frozen_string_literal: true

# Generated from packaging/homebrew/vaquero.rb.tmpl in stazelabs/vaquero by
# scripts/formula, run by the release workflow. DO NOT EDIT.
class Vaquero < Formula
  desc "Local-first ticket tracker with coordination for agents"
  homepage "https://github.com/stazelabs/vaquero"
  version "0.1.14"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/stazelabs/vaquero/releases/download/v0.1.14/vaquero_0.1.14_darwin_amd64.tar.gz"
      sha256 "6ae8331f3a2c771a31cd3eaf4e44a7c58d36cac66779fba1cd9fb0c6469e7ddb"

      define_method(:install) do
        bin.install "vaquero"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/stazelabs/vaquero/releases/download/v0.1.14/vaquero_0.1.14_darwin_arm64.tar.gz"
      sha256 "571dd1c1c7d4657207a35c2c7d2587a4069a8191c26ed25919e2112e4bbe34eb"

      define_method(:install) do
        bin.install "vaquero"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/stazelabs/vaquero/releases/download/v0.1.14/vaquero_0.1.14_linux_amd64.tar.gz"
      sha256 "9bff59976c82e30c7fb82e92fd7ec29319287d900d8a30639a452ec1a1c0097a"
      define_method(:install) do
        bin.install "vaquero"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/stazelabs/vaquero/releases/download/v0.1.14/vaquero_0.1.14_linux_arm64.tar.gz"
      sha256 "39bd35f136c94b1c53f8456585d184326e0f5b0cc4d3a33c522340071ba79c0c"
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
