# Generated with JReleaser 1.27.0 at 2026-12-06T06:03:21.176199967Z

class PluginModernizer < Formula
  desc "Plugin Modernizer Tool"
  homepage "https://github.com/jenkins-infra/plugin-modernizer-tool"
  version "3442.v207b_e0d0f29d"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/jenkins-infra/plugin-modernizer-tool/releases/download/3442.v207b_e0d0f29d/jenkins-plugin-modernizer-3442.v207b_e0d0f29d-linux-aarch_64", :using => :nounzip
    sha256 "fb0e731baf03d8d7f51f750ebac303117575a1adcda52b9ea911ce78e299ae39"

    def install
      bin.install "jenkins-plugin-modernizer-3442.v207b_e0d0f29d-linux-aarch_64" => "plugin-modernizer"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/jenkins-infra/plugin-modernizer-tool/releases/download/3442.v207b_e0d0f29d/jenkins-plugin-modernizer-3442.v207b_e0d0f29d-linux-x86_64", :using => :nounzip
    sha256 "921c59526d6fac7f3a3d0d0f4989041bdc2b11d159c48ea6465d890c2020e115"

    def install
      bin.install "jenkins-plugin-modernizer-3442.v207b_e0d0f29d-linux-x86_64" => "plugin-modernizer"
    end
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/jenkins-infra/plugin-modernizer-tool/releases/download/3442.v207b_e0d0f29d/jenkins-plugin-modernizer-3442.v207b_e0d0f29d-osx-aarch_64", :using => :nounzip
    sha256 "cd06617d0fdd7bdb024c7d9a818340de6ae447f567d5eb86e664b1ee8c273c5e"

    def install
      bin.install "jenkins-plugin-modernizer-3442.v207b_e0d0f29d-osx-aarch_64" => "plugin-modernizer"
    end
  end


  test do
    output = shell_output("#{bin}/plugin-modernizer --version")
    assert_match "3442.v207b_e0d0f29d", output
  end
end
