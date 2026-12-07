class NoteDocxExport < Formula
  include Language::Python::Virtualenv

  desc "Export Obsidian and Markdown notes to consistently formatted DOCX documents"
  homepage "https://github.com/DamagerCloud/note-docx-export"
  url "https://github.com/DamagerCloud/note-docx-export/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "85588c37fc17789415a16e4f23545555959b58f06995decf7741cc3a55138346"
  license "MIT"

  depends_on "python@3.15"

  uses_from_macos "libxml2"
  uses_from_macos "libxslt"

  pypi_packages package_name: "note-docx-export"

  resource "lxml" do
    url "https://files.pythonhosted.org/packages/7c/b6/bf9f4746ced527642368ca56a9afe7f8c640fbf672c0f3d64d90f3d4a11f/lxml-6.2.1.tar.gz"
    sha256 "6cb01e7459e7a99d0e446ef323ec4e2c50549407d606756d1ed5f3e0dc82b8c6"
  end

  resource "pypdf" do
    url "https://files.pythonhosted.org/packages/1e/e1/ec8f4d155c997c45917153a5521e60d6ee6389d68abdcbc8e44e564caffc/pypdf-6.21.4.tar.gz"
    sha256 "c8817e3f888d47a087872ded69812c1ef30cacb871d6e053e0c00bbaf0bc2163"
  end

  resource "python-docx" do
    url "https://files.pythonhosted.org/packages/a9/f7/eddfe33871520adab45aaa1a71f0402a2252050c14c7e3009446c8f4701c/python_docx-1.2.0.tar.gz"
    sha256 "7bc9d7b7d8a69c9c02ca09216118c86552704edc23bac179283f2e38f86220ce"
  end

  resource "typing-extensions" do
    url "https://files.pythonhosted.org/packages/f6/cc/6253133b5bb138fc3306cebfbda2c520f545d36b5be2c7255cc528bb45d6/typing_extensions-4.16.0.tar.gz"
    sha256 "dc983d19a509c94dba722ee6abd33940f7c05a89e243c47e907eb4db6f1a43e5"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    (testpath/"note.md").write("# Test document\n\nPlain text for a DOCX export test.\n")
    system bin/"note-docx-export", testpath/"note.md",
           "--vault-root", testpath, "--no-field-refresh"
    assert_path_exists testpath/"outputs/note-docx-export/note.docx"

    vault = testpath/"vault"
    vault.mkpath
    system bin/"note-docx-export", "install-skill", "--vault", vault
    skill = vault/".opencode/skills/note-docx-export"
    assert_path_exists skill/"SKILL.md"
    assert_path_exists skill/"config/format.json"
    assert_path_exists skill/"config/Требования к оформлению документов.md"
  end
end
