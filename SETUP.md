# Подключение сервисов

Все команды выполняются из корня клонированного репозитория. Секреты хранятся только локально.

Если настройку выполняет AI-агент, начните с команды: `Используй findrix-system-setup и подготовь этот клон к работе`. Skill обязан остановиться на шагах project trust, OAuth и любой внешней записи.

## 1. Базовая настройка

Нужно установить Git, PowerShell 7, Python 3.11+ и хотя бы один AI-клиент: Codex, Claude Code или Gemini CLI.

```powershell
Copy-Item .env.example .env
powershell -ExecutionPolicy Bypass -File scripts/bootstrap.ps1
```

Заполните `.env` только нужными значениями. Файл уже исключён из Git.

## 2. AI-клиенты

### Codex

Codex автоматически читает `AGENTS.md`, `.agents/skills/` и `.codex/config.toml`.

```powershell
powershell -ExecutionPolicy Bypass -File scripts/start_agent.ps1 -Agent codex
```

При первом запуске подтвердите доверие к репозиторию. Codex загружает проектный `.codex/config.toml` только для trusted projects. После подтверждения проверьте `/mcp`; должны появиться `ahrefs` и `notion`. Если список пуст, убедитесь, что открыт корень репозитория и trust был подтверждён.

### Claude Code

Claude Code читает `CLAUDE.md` и `.claude/skills/`.

```powershell
powershell -ExecutionPolicy Bypass -File scripts/start_agent.ps1 -Agent claude
```

Для проектных MCP скопируйте `.mcp.json.example` в `.mcp.json`, подставьте значения локально и не коммитьте файл.

### Gemini CLI

Gemini CLI читает `GEMINI.md`.

```powershell
powershell -ExecutionPolicy Bypass -File scripts/start_agent.ps1 -Agent gemini
```

Если клиент не обнаруживает skills автоматически, явно попросите его прочитать нужный `skills/<name>/SKILL.md`.

### Другие модели

Передайте модели `AI_WORKFLOW.md`, нужный `skills/<name>/SKILL.md` и только указанные в нём rulebooks/canon. Human Gates и пути вывода менять нельзя.

## 3. NotebookLM

NotebookLM нужен для поиска и синтеза по источникам. Его ответы не заменяют первоисточники.

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install "notebooklm-py[browser]"
notebooklm profile create findrix
notebooklm -p findrix login
notebooklm -p findrix auth check --test --json
notebooklm -p findrix list --json
```

Используйте свой разрешённый Google-аккаунт. Профили и `storage_state.json` находятся вне репозитория и не должны копироваться коллегам.

Если сессия истекла:

```powershell
notebooklm -p findrix auth refresh
notebooklm -p findrix auth check --test --json
```

## 4. Ahrefs MCP — сбор ключевых слов

1. В Ahrefs откройте `Account Settings → API keys` и создайте именно **MCP key**.
2. Запишите его в локальный `.env`:

```text
AHREFS_MCP_TOKEN=
```

3. Запустите Codex через `scripts/start_agent.ps1`, чтобы переменная попала в процесс.
4. В MCP-списке клиента убедитесь, что сервер `ahrefs` подключён и доступны группы `keywords-explorer`, `serp-overview`, `content-helper`.
5. Сначала сохраните полный экспорт в `keywords/<slug>/`, затем выполните смысловую дедупликацию. В текст разрешено передавать только 5–12 ключей, максимум 15.

Проектный endpoint:

```text
https://api.ahrefs.com/mcp/mcp?tools=keywords-explorer,serp-overview,content-helper
```

Для другого MCP-клиента используйте Streamable HTTP и заголовок `Authorization: Bearer <AHREFS_MCP_TOKEN>`. Не коммитьте заполненный заголовок.

Fallback через Ahrefs API v3 использует отдельный `AHREFS_API_KEY`:

```powershell
powershell -ExecutionPolicy Bypass -File skills/findrix-article-pipeline/scripts/collect_ahrefs_keywords.ps1 `
  -SeedKeywords 'seed one','seed two' `
  -Country us `
  -OutputDirectory keywords/<slug>
```

Полная методология очистки: [`system/03-keyword-research-ahrefs.md`](system/03-keyword-research-ahrefs.md).

## 5. Notion MCP

Notion использует OAuth; токен в `.env` не нужен.

Codex:

```powershell
codex mcp login notion
```

Claude Code:

```powershell
claude mcp add --transport http notion https://mcp.notion.com/mcp
```

Затем откройте `/mcp` в Claude Code и завершите OAuth. Авторизуйте аккаунт с доступом к нужному workspace. Перед созданием страницы агент обязан проверить точный parent и отсутствие дубля.

## 6. Figma MCP

Рекомендуемый remote endpoint:

```text
https://mcp.figma.com/mcp
```

Codex:

```powershell
codex mcp add figma --url https://mcp.figma.com/mcp
codex mcp login figma
```

Claude Code:

```powershell
claude mcp add --transport http figma https://mcp.figma.com/mcp
```

Используйте ровно одно подключение Figma: официальный plugin клиента или добавленный вручную remote MCP, но не оба сразу. Затем завершите OAuth через `/mcp`. Аккаунт должен иметь edit access к Findrix UI Kit и странице `Banners`. Для записи вне Drafts обычно нужен Full seat. Вход в Figma в обычном браузере не означает, что MCP использует тот же аккаунт.

Если remote MCP недоступен, Figma desktop MCP можно включить в Dev Mode; локальный endpoint — `http://127.0.0.1:3845/mcp`. Desktop MCP не является равноценной заменой для записи на canvas.

## 7. GitHub

```powershell
gh auth login --web
gh auth status
```

Используйте private repository, пока внутренний canon, интервью, черновики и стратегия не разрешены к публичному доступу.

## 8. Финальная проверка

```powershell
powershell -ExecutionPolicy Bypass -File scripts/validate_repository.ps1
powershell -ExecutionPolicy Bypass -File scripts/handoff_smoke_test.ps1
```

Проверка должна завершиться без отсутствующих файлов, запрещённых tracked paths и невалидных skill manifests.

Официальные справки: [Ahrefs MCP](https://docs.ahrefs.com/en/mcp/docs/introduction), [Notion MCP](https://developers.notion.com/guides/mcp/get-started-with-mcp), [Figma MCP](https://help.figma.com/hc/en-us/articles/39216419318551-Get-started-with-the-Figma-MCP-server), [notebooklm-py](https://github.com/teng-lin/notebooklm-py).
