class Csvql < Formula
  desc "Ultra-fast SQL query engine for CSV files with SIMD parsing and parallel execution"
  homepage "https://github.com/melihbirim/csvql"
  version "3.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/melihbirim/csvql/releases/download/v3.0.3/csvql-macos-aarch64.tar.gz"
      sha256 "ef44a6c8803d6304a65e0d4e7a2aa8fa29111a4ce77c9913ba80cd0d346eef2b"
    end
    on_intel do
      url "https://github.com/melihbirim/csvql/releases/download/v3.0.3/csvql-macos-x86_64.tar.gz"
      sha256 "2ae4426dabcfe3c966aa9589e47c4856a479728ae3fbd4378447ee82bc2f4d61"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/melihbirim/csvql/releases/download/v3.0.3/csvql-linux-x86_64.tar.gz"
      sha256 "f479de67df008d4c52754db3eac32aaeee694c44123ec6d6b8d8e1f0c3b6d406"
    end
  end

  def install
    bin.install Dir["csvql-*"].first => "csvql"
  end

  test do
    (testpath/"test.csv").write("name,age\nAlice,30\nBob,25\n")
    output = shell_output("#{bin}/csvql \"SELECT name FROM 'test.csv' WHERE age > 26\"")
    assert_match "Alice", output
  end
end
