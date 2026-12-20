class TbUnread < Formula
  desc "Menu-bar mail light for Thunderbird (helper for the Unread Menu Bar add-on)"
  homepage "https://github.com/drsjb80/tb-unread"
  url "https://github.com/drsjb80/tb-unread/archive/refs/tags/v1.3.0.tar.gz"
  sha256 "614f6635106bb76ed8c4096b8ab3f0bbaf4ab6738f019d714c1cc093f719485f"
  license "MIT"

  # The package uses Swift 6 tools, which ship with macOS 14's Command Line Tools.
  depends_on macos: :sonoma

  uses_from_macos "swift" => :build

  def install
    cd "helper" do
      args = ["--disable-sandbox", "--configuration", "release"]
      system "swift", "build", *args
      bin_path = Utils.safe_popen_read("swift", "build", *args, "--show-bin-path").chomp
      bin.install "#{bin_path}/tb-unread"
      libexec.install "#{bin_path}/tb-unread-setup"
    end

    # Homebrew may not write to ~/Library during install, so registration is
    # a separate command. This wrapper hands it the stable "opt" path, which
    # survives upgrades, so users never type a path themselves.
    (bin/"tb-unread-setup").write <<~SH
      #!/bin/bash
      exec "#{opt_libexec}/tb-unread-setup" --helper "#{opt_bin}/tb-unread" "$@"
    SH
  end

  def caveats
    <<~EOS
      Register the helper with Thunderbird (once):
        tb-unread-setup

      Then install the "Unread Menu Bar" add-on from addons.thunderbird.net, and
      switch on tb-unread (it may be listed as Thunderbird) in
      System Settings > Menu Bar > Allow in the Menu Bar.

      Before uninstalling this formula, run:
        tb-unread-setup --uninstall
    EOS
  end

  test do
    # Homebrew runs tests with HOME set to a temporary folder.
    system bin/"tb-unread-setup"
    manifest = testpath/"Library/Mozilla/NativeMessagingHosts/tb_unread_menubar.json"
    assert_path_exists manifest
    assert_equal (opt_bin/"tb-unread").to_s, JSON.parse(manifest.read)["path"]

    system bin/"tb-unread-setup", "--uninstall"
    refute_path_exists manifest
  end
end
