# typed: false
# frozen_string_literal: true

# Generated from packaging/homebrew/vaquero.rb.tmpl in stazelabs/vaquero by
# scripts/formula, run by the release workflow. DO NOT EDIT.
class Vaquero < Formula
  desc "Local-first ticket tracker with coordination for agents"
  homepage "https://github.com/stazelabs/vaquero"
  version "0.1.12"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/stazelabs/vaquero/releases/download/v0.1.12/vaquero_0.1.12_darwin_amd64.tar.gz"
      sha256 "43efd912414c79a83e55f6d8117b0a7e92b072945bb1f2e522a7808facf97826"

      define_method(:install) do
        bin.install "vaquero"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/stazelabs/vaquero/releases/download/v0.1.12/vaquero_0.1.12_darwin_arm64.tar.gz"
      sha256 "39b0fa3db2e019aba18b88bbe26a317ed36ed12588d5d356986e07098eec8a11"

      define_method(:install) do
        bin.install "vaquero"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/stazelabs/vaquero/releases/download/v0.1.12/vaquero_0.1.12_linux_amd64.tar.gz"
      sha256 "79b8984fe4927938b481187afadf76e82c756da364720d099f093292bc47992a"
      define_method(:install) do
        bin.install "vaquero"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/stazelabs/vaquero/releases/download/v0.1.12/vaquero_0.1.12_linux_arm64.tar.gz"
      sha256 "80d9a6fd0c87464ba9e7abd164e37e587ba19f06413a23127e058e82825f5e19"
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
