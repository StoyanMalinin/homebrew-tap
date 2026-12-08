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
      sha256 "760ddeb73b571554587caf3145c6db1d05857f9d80ccfabb3d602ff7c27c2f4a"
    end
    on_intel do
      url "https://github.com/StoyanMalinin/something/releases/download/v0.1.0/something-daemon-0.1.0-x86_64-macos.tar.gz"
      sha256 "f16d58ff9de6fb09eb3e034d5ee6116af3be19ea61b1526dd83327fc4d7d1ac7"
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
