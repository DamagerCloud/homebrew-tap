# DamagerCloud Homebrew Tap

## note-docx-export

Установка CLI и skill для экспорта Obsidian/Markdown-заметок в DOCX:

```bash
brew install DamagerCloud/tap/note-docx-export
note-docx-export install-skill --vault "/полный/путь/к/Obsidian/vault"
```

Для точного расчёта номеров страниц оглавления рекомендуется LibreOffice:

```bash
brew install --cask libreoffice
```

Исходный код и документация: <https://github.com/DamagerCloud/note-docx-export>.

## Другие пакеты

```bash
brew install DamagerCloud/tap/<package>
```

Можно сначала добавить tap, затем устанавливать пакеты по короткому имени:

```bash
brew tap DamagerCloud/tap
brew install <formula>
```

В `Brewfile`:

```ruby
tap "DamagerCloud/tap"
brew "<formula>"
cask "<cask>"
```

## Документация

`brew help`, `man brew` и <https://docs.brew.sh>.
