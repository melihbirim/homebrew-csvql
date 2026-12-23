class Csvql < Formula
  desc "Ultra-fast SQL query engine for CSV files with SIMD parsing and parallel execution"
  homepage "https://github.com/melihbirim/csvql"
  version "3.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/melihbirim/csvql/releases/download/v3.3.1/csvql-macos-aarch64.tar.gz"
      sha256 "ed49ff8c0b2ed45c2d37227c425d04d9a04b87b025c24669edcf2f0b32cad7c2"
    end
    on_intel do
      url "https://github.com/melihbirim/csvql/releases/download/v3.3.1/csvql-macos-x86_64.tar.gz"
      sha256 "76d09b835e754e9d1c3fc47ec56ee6720612e15218ac8ae6258aac2198195cc8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/melihbirim/csvql/releases/download/v3.3.1/csvql-linux-x86_64.tar.gz"
      sha256 "00a3ddbe80936d0c6c89be30d8de8557b2aaa20e0ae0830d785de63d1321f01c"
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
