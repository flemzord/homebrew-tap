# frozen_string_literal: true

class Hive < Formula
  desc "CLI and local MCP server for Hive messaging"
  homepage "https://github.com/flemzord/hive"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_darwin_arm64.tar.gz"
      sha256 "57abb6ea93188405cb23e44b9325cbb5f41f80ee332665c4648dbd94581af147"
    end
    on_intel do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_darwin_amd64.tar.gz"
      sha256 "9d0134c013fa05d92dcabb9c041f5dfa082ea7fdd670fd358b934ba9b3c55ff2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_linux_arm64.tar.gz"
      sha256 "36e3d00bf6e7ee185e219836809a06da9fb6053228535393a54099eeb33ad04a"
    end
    on_intel do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_linux_amd64.tar.gz"
      sha256 "94f1138b8f8bce4e2fc505689d56ec59b698fc190013eea93370accc60d58a06"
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
