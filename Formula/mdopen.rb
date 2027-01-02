class Mdopen < Formula
  desc "Render GitHub-Flavored Markdown to a self-contained HTML5 file and open it"
  homepage "https://github.com/tangentyh/mdopen"
  url "https://github.com/tangentyh/mdopen/releases/download/v1.2.0/mdopen-1.2.0.tar.gz"
  sha256 "40826179e0a90333d66433242cc52003b81037f76f79ab185d3cad5df4e294a0"
  license "MIT"
  head "https://github.com/tangentyh/mdopen.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "pandoc"

  def install
    bin.install "bin/mdopen"
    pkgshare.install Dir["share/mdopen/*"], "VERSION"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mdopen --version")

    (testpath/"sample.md").write <<~MARKDOWN
      # Hello

      | A | B |
      | - | - |
      | 1 | 2 |
    MARKDOWN

    system bin/"mdopen", testpath/"sample.md", testpath/"sample.html"
    html = (testpath/"sample.html").read
    assert_match "<title>Hello</title>", html
    assert_match 'class="table-wrap"', html
  end
end
