class Csvql < Formula
  desc "Ultra-fast SQL query engine for CSV files with SIMD parsing and parallel execution"
  homepage "https://github.com/melihbirim/csvql"
  version "3.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/melihbirim/csvql/releases/download/v3.1.0/csvql-macos-aarch64.tar.gz"
      sha256 "1cefd269172409c61321de9e07e5f97cf4a6fe6b66813b5e36c92cd936d6d141"
    end
    on_intel do
      url "https://github.com/melihbirim/csvql/releases/download/v3.1.0/csvql-macos-x86_64.tar.gz"
      sha256 "8ded2ab46cb75c4f2dab86e69e7e3e27bb3dd045fd133a2dc36a12e5a32cd12d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/melihbirim/csvql/releases/download/v3.1.0/csvql-linux-x86_64.tar.gz"
      sha256 "e9922906aa7bbd68d3531a1f638411e2bd460fb19d47dd252ba610e91429c0ec"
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
