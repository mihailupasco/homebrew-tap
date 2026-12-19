class Fivehour < Formula
  desc "Claude Code usage in the menu bar, with a hand-off to your next account"
  homepage "https://github.com/mihailupasco/fivehour"
  url "https://github.com/mihailupasco/fivehour/archive/refs/tags/v1.1.1.tar.gz"
  sha256 "e770c18c6a45e76a39d039e24e5afbe8d2b25694eb4d2a3287ae8fef1a64302a"
  license "MIT"
  head "https://github.com/mihailupasco/fivehour.git", branch: "main"

  depends_on macos: :ventura

  def install
    # The swiftc build needs only the Command Line Tools. The app is built on this Mac
    # and never downloaded, so Gatekeeper doesn't quarantine it.
    system "scripts/build-app.sh", "--swiftc"
    prefix.install "build/swiftc/Fivehour.app"
  end

  def caveats
    <<~EOS
      Open Fivehour once and it offers to copy itself to Applications:
        open #{opt_prefix}/Fivehour.app

      After `brew upgrade fivehour`, run the same command: the new version
      replaces the copy in Applications.
    EOS
  end

  test do
    app = prefix/"Fivehour.app"
    assert_predicate app/"Contents/MacOS/Fivehour", :executable?
    system "codesign", "--verify", app
    assert_equal version.to_s,
      shell_output("plutil -extract CFBundleShortVersionString raw #{app}/Contents/Info.plist").strip
  end
end
