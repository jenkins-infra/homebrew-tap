# Generated with JReleaser 1.27.0 at 2026-12-13T17:26:40.630395383Z

class PluginModernizer < Formula
  desc "Plugin Modernizer Tool"
  homepage "https://github.com/jenkins-infra/plugin-modernizer-tool"
  version "3472.v74b_43525191b_"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/jenkins-infra/plugin-modernizer-tool/releases/download/3472.v74b_43525191b_/jenkins-plugin-modernizer-3472.v74b_43525191b_-linux-aarch_64", :using => :nounzip
    sha256 "8d241ed1a355229c6d76027f4ee158660741bffea8b89709b95ee2fb1ba05eff"

    def install
      bin.install "jenkins-plugin-modernizer-3472.v74b_43525191b_-linux-aarch_64" => "plugin-modernizer"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/jenkins-infra/plugin-modernizer-tool/releases/download/3472.v74b_43525191b_/jenkins-plugin-modernizer-3472.v74b_43525191b_-linux-x86_64", :using => :nounzip
    sha256 "29bd95c20b22d8c40a3b140682d94bfeb1c55c3cdb789d741be56358b2abf945"

    def install
      bin.install "jenkins-plugin-modernizer-3472.v74b_43525191b_-linux-x86_64" => "plugin-modernizer"
    end
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/jenkins-infra/plugin-modernizer-tool/releases/download/3472.v74b_43525191b_/jenkins-plugin-modernizer-3472.v74b_43525191b_-osx-aarch_64", :using => :nounzip
    sha256 "aafed102eda7c8a0ea5996a417205b0d0a26e22485cbb0ff3d0c314f364cdd27"

    def install
      bin.install "jenkins-plugin-modernizer-3472.v74b_43525191b_-osx-aarch_64" => "plugin-modernizer"
    end
  end


  test do
    output = shell_output("#{bin}/plugin-modernizer --version")
    assert_match "3472.v74b_43525191b_", output
  end
end
