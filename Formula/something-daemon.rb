class SomethingDaemon < Formula
  desc "Fuzzy file search daemon backed by a live in-memory index"
  homepage "https://github.com/StoyanMalinin/something"
  version "0.1.0"
  license "MIT"

  head do
    url "https://github.com/StoyanMalinin/something.git", branch: "master"
    depends_on "zig" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/StoyanMalinin/something/releases/download/v0.1.0/something-daemon-0.1.0-aarch64-macos.tar.gz"
      sha256 "864c00bebed017108c0504eba9ad21223e41c8760bb1f127ae7f27c24c04070a"
    end
    on_intel do
      url "https://github.com/StoyanMalinin/something/releases/download/v0.1.0/something-daemon-0.1.0-x86_64-macos.tar.gz"
      sha256 "20956fe1be34bacd5dbf6b097d9ca2ea677e721439d8ddd94fe418fd39fae772"
    end
  end

  def install
    if build.head?
      ENV["ZIG_GLOBAL_CACHE_DIR"] = buildpath/".zig-global-cache"
      system "zig", "build", "daemon", "-Doptimize=ReleaseFast",
             "--cache-dir", buildpath/".zig-cache",
             "--prefix", prefix
    else
      bin.install "something-daemon"
    end
  end

  service do
    run [opt_bin/"something-daemon"]
    keep_alive true
    log_path var/"log/something-daemon.log"
    error_log_path var/"log/something-daemon.log"
  end

  test do
    assert_predicate bin/"something-daemon", :executable?
  end
end
