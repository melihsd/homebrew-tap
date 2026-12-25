class Snapdot < Formula
  desc "Hands-off restic backups for macOS with an LED status in the menu bar"
  homepage "https://melihsd.github.io/snapdot/"
  url "https://github.com/melihsd/snapdot/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "b711d65700a5c82d957f326a533a743a6fc8934c5584b4b4f23d2d47f9fd29ab"
  license "MIT"

  depends_on macos: :sonoma
  depends_on "restic"

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release"
    # a real app bundle, so macOS can ask for Local Network access
    system "scripts/make-app.sh", prefix, version.to_s
    bin.install_symlink prefix/"Snapdot.app/Contents/MacOS/snapdot"
    bin.install_symlink prefix/"Snapdot.app/Contents/Resources/snapdot-backup"
    pkgshare.install "examples"
  end

  def caveats
    <<~EOS
      Start Snapdot once (also after every upgrade) to set up its background jobs and the menu bar app:
        snapdot

      Then click the LED bar in the menu bar -> Settings to connect your repository.
      When macOS asks whether Snapdot may find devices on your local network, click Allow –
      otherwise it cannot reach a backup server on your home network.

      Before uninstalling, remove the background jobs with:
        snapdot uninstall-agents
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/snapdot --version")
  end
end
