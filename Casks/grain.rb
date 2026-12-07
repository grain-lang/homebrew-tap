cask "grain" do
  arch arm: "arm64", intel: "x86_64"

  version "0.7.3"
  sha256 arm:   "7f5c7a2f3d71988efb843abb20d189ac1d6ba4ae4b5635d58e21dda0ebbc1cb0",
         intel: "dcf84a442c35031836fce0aef55abdf7a692b74dd32935a33314e45ed16f73c9"

  on_intel do
    caveats do
      requires_rosetta
    end
  end

  url "https://github.com/grain-lang/grain/releases/download/grain-v#{version}/grain-mac-#{arch}.tar.gz"
  name "The Grain Programming Language"
  desc "Packaged Grain binary, including the compiler, runtime & stdlib"
  homepage "https://grain-lang.org/"

  binary "grain"
end
