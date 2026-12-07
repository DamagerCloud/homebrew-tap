class NoteDocxExport < Formula
  include Language::Python::Virtualenv

  desc "Export Obsidian and Markdown notes to consistently formatted DOCX documents"
  homepage "https://github.com/DamagerCloud/note-docx-export"
  url "https://github.com/DamagerCloud/note-docx-export/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "85588c37fc17789415a16e4f23545555959b58f06995decf7741cc3a55138346"
  license "MIT"

  pypi_packages package_name: "note-docx-export"

  depends_on "python@3.15"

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
