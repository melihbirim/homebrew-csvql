class Csvql < Formula
  desc "Ultra-fast SQL query engine for CSV files with SIMD parsing and parallel execution"
  homepage "https://github.com/melihbirim/csvql"
  version "3.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/melihbirim/csvql/releases/download/v3.3.0/csvql-macos-aarch64.tar.gz"
      sha256 "99be99fe107406f6e07b216013e0bae318210dd25eacd823e237a6e51456aef5"
    end
    on_intel do
      url "https://github.com/melihbirim/csvql/releases/download/v3.3.0/csvql-macos-x86_64.tar.gz"
      sha256 "07ff98656d0e5b99130088a90212e5b34b61b126a73a0d08719a09b09e47259b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/melihbirim/csvql/releases/download/v3.3.0/csvql-linux-x86_64.tar.gz"
      sha256 "2edcb95ab86a36b940b5391d732f64c5ed0a72e4897c9bb6f76c7bd5995e6ff3"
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
