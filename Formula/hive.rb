# frozen_string_literal: true

class Hive < Formula
  desc "CLI and local MCP server for Hive messaging"
  homepage "https://github.com/flemzord/hive"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_darwin_arm64.tar.gz"
      sha256 "b870f0b38f479392584299d701f281f255309c9fe6b74d5f7d96927e57f5fcef"
    end
    on_intel do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_darwin_amd64.tar.gz"
      sha256 "0123c90b2a532deff556d111c743b0aec60c6853e00e4163c1979d6ce9b7d492"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_linux_arm64.tar.gz"
      sha256 "5dff8a3aa8fdd3721c1124cc5bd03519fa46e72abf727d6ae41612e66faec713"
    end
    on_intel do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_linux_amd64.tar.gz"
      sha256 "05b5bad839550cf911b4bcf7cb1a1003522ca1dba9a714a041d26aacfb2f610b"
    end
  end

  def install
    bin.install "hive"
    prefix.install "LICENSE", "THIRD-PARTY-NOTICES.txt", "Inter-LICENSE.txt"
  end

  test do
    assert_equal "hive #{version}", shell_output("#{bin}/hive --version").strip
  end
end
