cask "wgtoggle" do
  version "1.20.0"
  sha256 "5f062b7bb84aed956e7ac837f2ffd8284a7f3f35c7ce676d6d8e36481a4372e0"

  url "https://github.com/ppodolak/wgtoggle/releases/download/v#{version}/WGToggle-#{version}.dmg"
  name "WGToggle"
  desc "Menu bar app for running multiple WireGuard and OpenVPN tunnels at once"
  homepage "https://github.com/ppodolak/wgtoggle"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on formula: "wireguard-go"
  depends_on macos: :ventura

  app "WGToggle.app"
  binary "#{appdir}/WGToggle.app/Contents/Resources/wgtoggle"
  bash_completion "#{appdir}/WGToggle.app/Contents/Resources/completions/wgtoggle.bash"
  zsh_completion "#{appdir}/WGToggle.app/Contents/Resources/completions/_wgtoggle"
  fish_completion "#{appdir}/WGToggle.app/Contents/Resources/completions/wgtoggle.fish"

  # The app is ad-hoc signed, not notarized: clear the quarantine flag so it opens.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/WGToggle.app"],
        writable_paths: ["WGToggle.app"],
        writable_base:  :appdir
  end

  uninstall quit: "local.wgtoggle"

  zap delete: [
        "/etc/sudoers.d/wgtoggle",
        "/Library/PrivilegedHelperTools/wgtoggle",
      ],
      trash:  [
        "~/Library/Logs/WGToggle",
        "~/Library/Preferences/local.wgtoggle.plist",
      ]
end
