# typed: false
# frozen_string_literal: true

# Generated from packaging/homebrew/vaquero.rb.tmpl in stazelabs/vaquero by
# scripts/formula, run by the release workflow. DO NOT EDIT.
class Vaquero < Formula
  desc "Local-first ticket tracker with coordination for agents"
  homepage "https://github.com/stazelabs/vaquero"
  version "0.1.15"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/stazelabs/vaquero/releases/download/v0.1.15/vaquero_0.1.15_darwin_amd64.tar.gz"
      sha256 "8312896f820083e95206237d8d12bd5599dbf057eb18ad30ad77a98c83f6e473"

      define_method(:install) do
        bin.install "vaquero"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/stazelabs/vaquero/releases/download/v0.1.15/vaquero_0.1.15_darwin_arm64.tar.gz"
      sha256 "d2be90edba4a62930fd07d577366ea3b28a74fe983e2f820c3b1cc842c9131a7"

      define_method(:install) do
        bin.install "vaquero"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/stazelabs/vaquero/releases/download/v0.1.15/vaquero_0.1.15_linux_amd64.tar.gz"
      sha256 "11797862e0b3faf7af89deddba82df02a7de40704f899c31972ea4a487339147"
      define_method(:install) do
        bin.install "vaquero"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/stazelabs/vaquero/releases/download/v0.1.15/vaquero_0.1.15_linux_arm64.tar.gz"
      sha256 "5fe0795746b6a8126b8f2f9bce4218526e48f2794463979970d7b75eae732ac9"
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
