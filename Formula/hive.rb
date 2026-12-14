# frozen_string_literal: true

class Hive < Formula
  # GitHub CLI handles authentication and redirects for private release assets.
  class PrivateRelease < AbstractFileDownloadStrategy
    def fetch(timeout: nil)
      DownloadLock.new(temporary_path).with_lock do
        unless cached_location.exist?
          temporary_path.dirname.mkpath
          gh = which("gh", ORIGINAL_PATHS)
          odie "Install GitHub CLI with brew install gh before installing Hive." unless gh

          # Unattended installs may use Homebrew's GitHub authentication.
          # Interactive installs use the user's existing gh login.
          env = {}
          token = Homebrew::EnvConfig.github_api_token
          env["GH_TOKEN"] = token if token
          system_command! gh, args: [
            "release", "download", "v#{version}", "--repo", "flemzord/hive",
            "--pattern", File.basename(url), "--output", temporary_path.to_s, "--clobber"
          ], timeout: timeout, env: env, secrets: env.values
          temporary_path.rename(cached_location)
        end
        create_symlink_to_cached_download(cached_location)
      end
    rescue ErrorDuringExecution
      odie "Install GitHub CLI, run gh auth login, and check access with gh repo view flemzord/hive."
    end
  end

  desc "CLI and local MCP server for Hive messaging"
  homepage "https://github.com/flemzord/hive"
  version "0.1.2"

  on_macos do
    on_arm do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_darwin_arm64.tar.gz", using: PrivateRelease
      sha256 "e93b9db0a16a15fda01776e9719e6c5da9bb8d5132e34e9a1fc6ed8e2459c2c8"
    end
    on_intel do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_darwin_amd64.tar.gz", using: PrivateRelease
      sha256 "b1d143085109ea01446ad7e9fef20622d9c975f95442b7a0d0ef091b17bd6de0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_linux_arm64.tar.gz", using: PrivateRelease
      sha256 "6dc7452ff5a3a5acfdffd0c9ce768b25f4e68a82b36e852317034ace681a681f"
    end
    on_intel do
      url "https://github.com/flemzord/hive/releases/download/v#{version}/hive_#{version}_linux_amd64.tar.gz", using: PrivateRelease
      sha256 "afc1e73ebb1949e07fd26727df8dd9ff9ba8ca3b2a2f3de0c85c33b7ecc3c436"
    end
  end

  def install
    bin.install "hive"
  end

  test do
    assert_equal "hive #{version}", shell_output("#{bin}/hive --version").strip
  end
end
