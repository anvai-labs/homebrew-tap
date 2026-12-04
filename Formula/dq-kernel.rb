require "language/java"

class DqKernel < Formula
  include Language::Python::Virtualenv

  desc "Data-quality checks and machine-readable evidence for Spark pipelines"
  homepage "https://github.com/anvai-labs/dq-kernel"
  url "https://github.com/anvai-labs/dq-kernel/releases/download/v0.4.0/dq_kernel-0.4.0.tar.gz"
  sha256 "35e5b2bbdc0e938b51e79d203a896f19b22a8e0e22b7400e61aa4df6c13d92d4"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # pyyaml wheels (like victor's) declare the bundled libyaml linkage.
  depends_on "libyaml"
  depends_on "openjdk@17"
  depends_on "python@3.12"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
  end
  on_linux do
    depends_on arch: :x86_64
  end

  # BEGIN GENERATED RESOURCES
  resource "certifi" do
    url "https://files.pythonhosted.org/packages/6d/39/5eec3296860b94ac20bb8ed807725b88f6adfab3f343df592afd975f5f86/certifi-2026.11.20-py3-none-any.whl"
    sha256 "7422df25243767b9877031a2248cb14d09ddac9beee846f4cef3d5c9191d488f"
  end

  resource "charset-normalizer" do
    url "https://files.pythonhosted.org/packages/d2/0d/07ab8eb9b7015274353eac2add4067bde1ab1b51912bbae505392905eedd/charset_normalizer-3.5.3-py3-none-any.whl"
    sha256 "96e268b0cbda016ac519513294fcd17032264085b600abaac58b93049477e132"
  end

  resource "filelock" do
    url "https://files.pythonhosted.org/packages/89/27/26e0ff3ad56081f0b33527ca308ff7ca75bbb6783013f63ba4f1f6cfa894/filelock-4.3.3-py3-none-any.whl"
    sha256 "a03c1dac54ffe24bd0e8478b37aa19d8f89186a9ccc90e2acac88ad809deb3b3"
  end

  resource "idna" do
    url "https://files.pythonhosted.org/packages/1a/b2/3b613e8a32f9de30d202ae40031f4946248eb716797a3ecb4fc9d9610ef5/idna-3.21-py3-none-any.whl"
    sha256 "387ab0bbea1ee7a196ea5b24eb007bad0242cc3127fe96713939942bc9e720d7"
  end

  resource "msgpack" do
    on_macos do
      url "https://files.pythonhosted.org/packages/7f/89/169c2a0b1ffeafe68a4f13d8d96b6ed1cd8d40d8262b3a6690851da7eda1/msgpack-1.2.4-cp312-cp312-macosx_11_0_arm64.whl"
      sha256 "112933726919f4239646cca9572e2c2fa5626358c670da8440aac09403100a48"
    end
    on_linux do
      url "https://files.pythonhosted.org/packages/1e/d9/f59bd841fc2fd2b74dc50ce85860a6a25f58e588dd48946aeaf2862cf990/msgpack-1.2.4-cp312-cp312-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl"
      sha256 "c4d5bbdbea8f5669b3a734d6c226772804fb120848f99cbe63a0ddee63b049c9"
    end
  end

  resource "numpy" do
    on_macos do
      url "https://files.pythonhosted.org/packages/5c/f4/06db317e93dd6d618786004c1761214b113832bb77294c8513776956702a/numpy-2.5.5-cp312-cp312-macosx_11_0_arm64.whl"
      sha256 "b96e9ee49ccbdb5676359f852a4497f7a9c5df6c377d8877f5330d6fd3ff42e4"
    end
    on_linux do
      url "https://files.pythonhosted.org/packages/99/61/522b973ba38987b22a4a71beaed2ea6ac9fd4f687baaa2bc9a45100625e0/numpy-2.5.5-cp312-cp312-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl"
      sha256 "704d819265e5d1064d932968e9ee85fff2103ccc78c05b878c06943ba27b8507"
    end
  end

  resource "packaging" do
    url "https://files.pythonhosted.org/packages/ba/7b/5504f91c9c2733f693d7759e50ede5d27119d4da7e5836c46d3b5ff81d56/packaging-26.4-py3-none-any.whl"
    sha256 "81383611a09c1bc0b08b76e0fd5829d7c6824c65b27a6aee339da133f4233ea2"
  end

  resource "pandas" do
    on_macos do
      url "https://files.pythonhosted.org/packages/3c/09/de1a750767d6884efb0aabaed17931d547cecb121f09b0a00b2e3250b377/pandas-3.1.2-cp312-cp312-macosx_11_0_arm64.whl"
      sha256 "88f565b046befa51b6729a4c1e919302209cf4026ef0414264f01514842b0984"
    end
    on_linux do
      url "https://files.pythonhosted.org/packages/b3/23/bbcf4ce35c6d19c4b124a988bb7826ce524725468c714e2c25509809cecc/pandas-3.1.2-cp312-cp312-manylinux_2_24_x86_64.manylinux_2_28_x86_64.whl"
      sha256 "fd9db4e343bdea7949c1daa8c532839ebf3ab00176b435b51cd8528af1e3d045"
    end
  end

  resource "poetry-core" do
    url "https://files.pythonhosted.org/packages/b7/25/7ed0a2ea4fe12f7fd0394387b5debbcd6fdbd06e5ac9daab96ba11471da8/poetry_core-2.5.0-py3-none-any.whl"
    sha256 "98ee465b66f7e14bb9fbe68fb5e00d0cff184f036993ec94610ae4b5612f3add"
  end

  resource "py4j" do
    url "https://files.pythonhosted.org/packages/bd/db/ea0203e495be491c85af87b66e37acfd3bf756fd985f87e46fc5e3bf022c/py4j-0.10.9.9-py2.py3-none-any.whl"
    sha256 "c7c26e4158defb37b0bb124933163641a2ff6e3a3913f7811b0ddbe07ed61533"
  end

  resource "pyasn1" do
    url "https://files.pythonhosted.org/packages/19/1f/3eefd5c84c35cae44549ce1c7f7e58f7945b34f5a6bce07a135438522073/pyasn1-0.6.5-py3-none-any.whl"
    sha256 "4017b0fce125096b8573b39c989fdb1a4b19cf761e683398184550fea0e66587"
  end

  resource "pydeequ" do
    url "https://files.pythonhosted.org/packages/59/91/742862cd683e17de293c2ce4b5cd433b555de15181be37d7e9fb9889243c/pydeequ-1.7.0-py3-none-any.whl"
    sha256 "022ef4f75bdd1a1d1089df6881c44011aa5340f10dd1c326871cece6b7f0923c"
  end

  resource "pyhocon" do
    url "https://files.pythonhosted.org/packages/25/d9/810f7d07989dbe565712869094d2d595bed2af7474e02bb210563cee17c1/pyhocon-0.3.63.tar.gz"
    sha256 "7c98db21453c0390c6cedc376576fee4e0a153da5f2201bc681cf886820f4a7c"
  end

  resource "pyparsing" do
    url "https://files.pythonhosted.org/packages/38/bb/d215ee7c73b61497b28a5503f9f53523f294fcc936762b7caf90e0c1c2b5/pyparsing-3.3.3-py3-none-any.whl"
    sha256 "ece8c00a69cf01b45d0b1dedabb469c90d8caf996d4fda40f147627a122849a4"
  end

  resource "pyspark" do
    url "https://files.pythonhosted.org/packages/95/ce/81e53e729790556e3983e95de1a7d5df91a34adfcd34b5a5ab0e0c6e9b33/pyspark-3.5.9.tar.gz"
    sha256 "ea27adc39ddac9413b8951e45aa748cbed6c785971b81386efc41938f6243d93"
  end

  resource "python-dateutil" do
    url "https://files.pythonhosted.org/packages/2f/a9/52b89563d154433d79b51ed1eb4842bf7334cb2696891a7fe135618853d7/python_dateutil-4.0.0-py3-none-any.whl"
    sha256 "a5e246f79eb80475e691bf93862cead98decd8a498cf53ba0516fcdc0f50dc1c"
  end

  resource "pyyaml" do
    on_macos do
      url "https://files.pythonhosted.org/packages/c7/30/efaabf2d135d11f32cbd4752f3b7df0d592894ee3ca252bbba013a7d5891/pyyaml-6.0.4-cp312-cp312-macosx_11_0_arm64.whl"
      sha256 "4d30c2f186612bd2f9f07c08a4c96721af59cfc8da3ec7cb27dfa2834e8bb019"
    end
    on_linux do
      url "https://files.pythonhosted.org/packages/94/80/1d27f7084b983b7cfd1fb35e65a38276d9eddfdcdabc0922bb26cf9521bc/pyyaml-6.0.4-cp312-cp312-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl"
      sha256 "93bfb2459195406a518e2f487a9bbf01df240175f31e06f5a252ac6734c7bbf0"
    end
  end

  resource "requests" do
    url "https://files.pythonhosted.org/packages/a0/f4/c67b0b3f1b9245e8d266f0f112c500d50e5b4e83cb6f3b71b6528104182a/requests-2.34.2-py3-none-any.whl"
    sha256 "2a0d60c172f83ac6ab31e4554906c0f3b3588d37b5cb939b1c061f4907e278e0"
  end

  resource "setuptools" do
    url "https://files.pythonhosted.org/packages/ef/55/6dc6d6bb953bdfc52519a0059592c52b6e3b8ad51cf8256dffceb55b0610/setuptools-84.2.1-py3-none-any.whl"
    sha256 "ca140b45d5325a9478f880e351484f62fef15f336462e449ca0c03c873d589c2"
  end

  resource "tzdata" do
    url "https://files.pythonhosted.org/packages/0a/66/9a06c2227fedfd4919f0eaaa8b94377d9730882a7e4f95823c9a331ab5e1/tzdata-2026.6-py2.py3-none-any.whl"
    sha256 "0a10eec6e13ef16b627fabed9a5f2ba61a62b1c67f327305f4e7e412a70b4aec"
  end

  resource "urllib3" do
    url "https://files.pythonhosted.org/packages/92/9d/c4e665119135114480843e7ab388fa94d8480650450e6f8e26b70d323a4c/urllib3-2.8.0-py3-none-any.whl"
    sha256 "0cf3cae568d36aa9576b28dfb35f11328f1cb974ca7647d9475ebb86c75ac6e3"
  end

  resource "wheel" do
    url "https://files.pythonhosted.org/packages/2e/29/69cfbb602cd91690c55d38ba9fe53e6a7e76a6fa647bf38f19c138d25449/wheel-0.48.0-py3-none-any.whl"
    sha256 "3217dcc807155e45db462d7ef2431f5ddda0d7273b700d05a67b271ceb1287ab"
  end
  # END GENERATED RESOURCES

  def install
    venv = virtualenv_create(libexec, "python3.12", system_site_packages: false)
    vendor = buildpath/"vendor"
    vendor.mkpath
    downloads = resources.to_h do |resource|
      cached = resource.cached_download
      destination = vendor/cached.basename.sub(/\A\h{64}--/, "")
      cp cached, destination
      [resource.name, destination]
    end
    # Install the pinned backends before either source-only dependency. Nothing
    # may contact PyPI or resolve a different dependency during brew install.
    ENV["PIP_NO_INDEX"] = "1"
    backends = %w[packaging setuptools wheel poetry-core]
    venv.pip_install downloads.values_at(*backends), build_isolation: false
    venv.pip_install downloads.except(*backends).values, build_isolation: false
    venv.pip_install buildpath, build_isolation: false
    system "python3.12", "-m", "pip", "--python=#{libexec}/bin/python", "check"
    bin.install libexec/"bin/dq-kernel", libexec/"bin/dq-validate"
    bin.env_script_all_files libexec/"bin", Language::Java.java_home_env("17").merge(SPARK_VERSION: "3.5")
  end

  def caveats
    <<~EOS
      Includes Spark #{resource("pyspark").version} and PyDeequ in an isolated Python 3.12 environment.
      Use file:///absolute/path/config.conf for local dq-kernel configurations.
      Optional cloud and Great Expectations integrations are not bundled.
      Deequ rules additionally require the matching upstream Deequ JVM artifact.
    EOS
  end

  test do
    ENV["JAVA_HOME"] = Language::Java.java_home("17")
    ENV["SPARK_VERSION"] = "3.5"
    ENV["SPARK_LOCAL_IP"] = "127.0.0.1"
    ENV["PYSPARK_PYTHON"] = (libexec/"bin/python").to_s
    assert_match "--report-json", shell_output("#{bin}/dq-kernel --help")
    (testpath/"rules.conf").write <<~HOCON
      dqframework {
        dqrules = [{engine = businessrules, checks = [{constraint = NoNegativeValues, level = Error}]}]
      }
    HOCON
    system bin/"dq-validate", testpath/"rules.conf"
    (testpath/"invalid.conf").write "dqframework { dqrules = [] }"
    assert_match '"valid": false', shell_output("#{bin}/dq-validate --format json #{testpath}/invalid.conf", 1)
    (testpath/"smoke.py").write <<~PYTHON
      from importlib.metadata import version
      import json
      import sys
      from pathlib import Path
      from pyspark.sql import SparkSession
      from dq.cli import main

      assert version("dq-kernel") == "#{version}"
      assert version("pyspark") == "#{resource("pyspark").version}"
      spark = (SparkSession.builder.master("local[1]").appName("brew-dq-kernel")
               .config("spark.ui.enabled", "false").getOrCreate())
      try:
          Path("cli.conf").write_text('''dqframework {
            dataframes { input = brew_input }
            dqrules = [{engine = businessrules, dataframes = [input],
              checks = [{constraint = NoNegativeValues, level = Error}]}]
          }''')
          for values, expected in [([(1,), (2,)], "passed"), ([(1,), (-2,)], "failed")]:
              df = spark.createDataFrame(values, "amount long")
              df.createOrReplaceTempView("brew_input")
              sys.argv = ["dq-kernel", Path("cli.conf").resolve().as_uri(),
                          "--spark-master", "local[1]", "--report-json", "report.json",
                          "--dataset-id", "brew-fixture", "--dataset-sha256", "0" * 64]
              assert main() == (0 if expected == "passed" else 1)
              report = json.loads(Path("report.json").read_text())
              assert report["schema_version"] == "dq-report/v1", report
              assert report["status"] == expected and report["summary"]["total"] > 0, report
              assert report["dataset"]["id"] == "brew-fixture", report
      finally:
          spark.stop()
    PYTHON
    system libexec/"bin/python", testpath/"smoke.py"
  end
end
