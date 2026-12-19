class Fivehour < Formula
  desc "Claude Code usage in the menu bar, with a hand-off to your next account"
  homepage "https://github.com/mihailupasco/fivehour"
  url "https://github.com/mihailupasco/fivehour/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "0af6bc9db4e102cef8e2817ec08049346086967802e14390e8beb77566a396f8"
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
      Copy Fivehour to Applications and open it:
        cp -R #{opt_prefix}/Fivehour.app /Applications/
        open /Applications/Fivehour.app

      After `brew upgrade fivehour`, quit Fivehour and copy it again:
        rm -rf /Applications/Fivehour.app
        cp -R #{opt_prefix}/Fivehour.app /Applications/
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
