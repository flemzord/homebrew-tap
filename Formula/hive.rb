# frozen_string_literal: true

class Hive < Formula
  desc "CLI and local MCP server for Hive messaging"
  homepage "https://github.com/flemzord/hive"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_darwin_arm64.tar.gz"
      sha256 "7b9514ec392cb4745b06cc34d3568b223a174df80c9ea1f19663c951171059e5"
    end
    on_intel do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_darwin_amd64.tar.gz"
      sha256 "94e339b55e7aa99fba5c79c726dbef4637152b1fa701f3a5edba18249da05b76"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_linux_arm64.tar.gz"
      sha256 "ea219637e948cfb4c9e8fb8ac6b6e6da9dcf304e66014b07ec7ef0b26c53fdb9"
    end
    on_intel do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_linux_amd64.tar.gz"
      sha256 "f602f11bab4611425d317d78cb03d81a6b6d80461af9fa0b9871a58ce9474d5c"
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
