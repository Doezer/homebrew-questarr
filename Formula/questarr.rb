class Questarr < Formula
  desc "Video game management app inspired by Sonarr and Radarr"
  homepage "https://github.com/Doezer/Questarr"
  version "0.0.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/Doezer/Questarr/releases/download/v#{version}/questarr-#{version}-macos-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
    on_intel do
      url "https://github.com/Doezer/Questarr/releases/download/v#{version}/questarr-#{version}-macos-x64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    libexec.install Dir["*"]
    (bin/"questarr").write <<~EOS
      #!/bin/bash
      export NODE_ENV=production
      export HOST="${HOST:-127.0.0.1}"
      export PORT="${PORT:-5000}"
      export SQLITE_DB_PATH="${SQLITE_DB_PATH:-#{var}/questarr/sqlite.db}"
      mkdir -p "$(dirname "$SQLITE_DB_PATH")"
      if [ -f "#{etc}/questarr.env" ]; then set -a; . "#{etc}/questarr.env"; set +a; fi
      cd "#{libexec}"
      exec "#{libexec}/node/bin/node" dist/server/index.js "$@"
    EOS
    (bin/"questarr").chmod 0755
  end

  service do
    run [opt_bin/"questarr"]
    keep_alive true
    working_dir var/"questarr"
    log_path var/"log/questarr.log"
    error_log_path var/"log/questarr.log"
  end

  def caveats
    <<~EOS
      Start Questarr with:  brew services start questarr
      Then open http://127.0.0.1:5000
      Optional settings (PORT, HOST, IGDB_CLIENT_ID, ...) go in #{etc}/questarr.env
      Data lives in #{var}/questarr
    EOS
  end

  test do
    assert_predicate libexec/"node/bin/node", :executable?
    assert_predicate libexec/"dist/server/index.js", :exist?
  end
end
