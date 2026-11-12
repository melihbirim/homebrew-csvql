class Csvql < Formula
  desc "Ultra-fast SQL query engine for CSV files with SIMD parsing and parallel execution"
  homepage "https://github.com/melihbirim/csvql"
  version "3.0.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/melihbirim/csvql/releases/download/v3.0.4/csvql-macos-aarch64.tar.gz"
      sha256 "fe606f9a74e64243d33c93e57f4b63d0c39ce890c926d5a8445481fd673ddbf8"
    end
    on_intel do
      url "https://github.com/melihbirim/csvql/releases/download/v3.0.4/csvql-macos-x86_64.tar.gz"
      sha256 "34cff218310f7d83cbfa89789a798365f86574048a325dc88a6348c3cfcc4b39"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/melihbirim/csvql/releases/download/v3.0.4/csvql-linux-x86_64.tar.gz"
      sha256 "95475f56dff00c50635844e5d63a5909e0c4bee79e30d044554522f4c7255e3c"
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
