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
      sha256 "939100b14d190b6e37bd9a0594c40f747b86f05c64fc5f55a678f5f8639c33bc"
    end
    on_intel do
      url "https://github.com/StoyanMalinin/something/releases/download/v0.1.0/something-daemon-0.1.0-x86_64-macos.tar.gz"
      sha256 "36370d67583c6d044754b0eebb55b799a1e3a908042dad5555d5d45913f40747"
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
