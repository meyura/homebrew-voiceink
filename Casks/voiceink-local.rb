cask "voiceink-local" do
  version "2.31"
  sha256 "81c3d9609a20f362dabf7d308cd46d90d04d8d64ac93718e95376c58ae836f2c"

  url "https://github.com/meyura/homebrew-voiceink/releases/download/v#{version}/VoiceInk-#{version}.zip"
  name "VoiceInk (Local Build)"
  desc "Voice-to-text transcription app for macOS (local build)"
  homepage "https://github.com/Beingpax/VoiceInk"

  app "VoiceInk.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/VoiceInk.app"]
  end
end
