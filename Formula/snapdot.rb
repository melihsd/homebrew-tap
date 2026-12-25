class Snapdot < Formula
  desc "Hands-off restic backups for macOS with an LED status in the menu bar"
  homepage "https://melihsd.github.io/snapdot/"
  url "https://github.com/melihsd/snapdot/archive/refs/tags/v0.6.6.tar.gz"
  sha256 "221c0e3920dd9cea0e1d8d342417daabc567a53ccb1a1ae0fd2395b938487c08"
  license "MIT"

  depends_on macos: :sonoma
  depends_on "restic"

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release"
    bin.install ".build/release/snapdot"
    bin.install "scripts/snapdot-backup.sh" => "snapdot-backup"
    pkgshare.install "examples"
  end

  def caveats
    <<~EOS
      Start Snapdot once (also after every upgrade) to set up its background jobs and the menu bar app:
        snapdot

      Then click the LED bar in the menu bar -> Settings to connect your repository.
      Before uninstalling, remove the background jobs with:
        snapdot uninstall-agents
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/snapdot --version")
  end
end
