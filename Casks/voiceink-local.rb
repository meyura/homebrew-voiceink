cask "voiceink-local" do
  version "2.31"
  sha256 "7b29ca6fac537b7354e44f88bd936d23c8193b8e32dd67b02d67a7e0df0fdb87"

  url "https://github.com/meyura/homebrew-voiceink/releases/download/v#{version}/VoiceInk-#{version}.zip"
  name "VoiceInk (Local Build)"
  desc "Voice-to-text transcription app for macOS (local build)"
  homepage "https://github.com/Beingpax/VoiceInk"

  app "VoiceInk.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/VoiceInk.app"]
  end
end
