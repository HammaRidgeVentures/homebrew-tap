class JigScreen < Formula
  desc "Status screen for your Claude Code sessions when your Mac is idle"
  homepage "https://github.com/HammaRidgeVentures/jig-ui-macos"
  url "https://github.com/HammaRidgeVentures/jig-ui-macos/releases/download/v0.22.2/jig-screen-0.22.2.tar.gz"
  sha256 "ec0409e16ec808c7dbc292b57264160063e350e4530e4c01dd49ca2c07cd1da8"
  license "MIT"

  depends_on macos: :ventura

  def install
    # SwiftPM has a sandbox of its own, which can't start inside Homebrew's.
    ENV["SWIFT_BUILD_FLAGS"] = "--disable-sandbox"
    system "bash", "scripts/bundle.sh"
    prefix.install "build/Jig Screen.app"
    (bin/"jig-screen").write <<~SH
      #!/bin/bash
      # Opens Jig Screen. With an argument (--version, --snapshot out.png), runs the program itself.
      app="#{opt_prefix}/Jig Screen.app"
      if [ $# -gt 0 ]; then exec "$app/Contents/MacOS/JigScreen" "$@"; fi
      exec open "$app"
    SH
  end

  service do
    run [opt_prefix/"Jig Screen.app/Contents/MacOS/JigScreen"]
    process_type :interactive
  end

  def caveats
    <<~EOS
      Start Jig Screen now, and at every login:
        brew services start jig-screen
      Or open it once:
        jig-screen
      Then set the macOS screen saver to Never. Keep display sleep and the password.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jig-screen --version")
  end
end
