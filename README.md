# Findrix Content System

Переносимая система для исследовательских статей Findrix и постов основателя в LinkedIn. Она разделяет достоверность, глубину исследования, редакционную логику, голос автора и визуальное производство, а также сохраняет два обязательных этапа человеческого контроля.

## Что умеет система

- исследовать тему через первичные источники и реальные материалы;
- использовать NotebookLM для поиска и синтеза, не подменяя им доказательства;
- собирать и очищать Ahrefs-ключи после утверждения структуры;
- готовить topic package до написания текста;
- писать статьи и LinkedIn-посты только после Human Gate 1;
- проверять факты, продуктовые утверждения и человеческий голос перед релизом;
- создавать фирменные баннеры и ограниченное число намеренно бытовых мемных визуалов;
- публиковать утверждённые материалы в Notion, сохраняя Markdown источником истины.

## Быстрый старт

1. Клонируйте репозиторий и откройте его корень в Codex, Claude Code, Gemini CLI или другом агенте.
2. Прочитайте [`SETUP.md`](SETUP.md) и подключите нужные сервисы.
3. Скопируйте `.env.example` в `.env`; реальные токены никогда не коммитьте.
4. Для статьи попросите агента использовать `findrix-article-pipeline`.
5. Для LinkedIn-постов Иосифа используйте `findrix-content-pipeline`.
6. Остановитесь на Human Gate 1 и утвердите структуру.
7. После черновика остановитесь на Human Gate 2 и утвердите финальный текст.

Главный article skill проведёт нового пользователя последовательно: research → outline → Human Gate 1 → keywords → draft → review → Human Gate 2 → visuals and publishing.

```powershell
Copy-Item .env.example .env
powershell -ExecutionPolicy Bypass -File scripts/bootstrap.ps1
```

## Главный процесс

> проблема читателя → исследовательский дизайн → реальные материалы → доказательства → неочевидные выводы → редакционный тезис → reader journey → Human Gate 1 → Ahrefs → текст → редактура → Human Gate 2 → релиз → визуалы → Notion

## Ключевые каталоги

| Путь | Назначение |
|---|---|
| `system/` | Канонические редакционные, исследовательские и производственные правила |
| `canon/` | Проверенные сведения о продукте, аудитории и TOV |
| `skills/` | Канонические переносимые skills и скрипты |
| `.agents/skills/` | Адаптеры skills для Codex и совместимых Agent Skills клиентов |
| `.claude/skills/` | Адаптеры skills для Claude Code |
| `research/` | Досье, evidence ledger и журналы NotebookLM |
| `topics/` | Утверждённые topic packages после Human Gate 1 |
| `keywords/` | Ahrefs-выгрузки и очищенные writing sets |
| `drafts/` | Рабочие тексты до Human Gate 2 |
| `final/` | Утверждённые релизные Markdown-файлы |
| `linkedin/yosif/` | Сетки, карточки, посты и визуалы Иосифа |
| `banners/` | Article banner briefs, SVG-источники и PNG-экспорты |

## Поддерживаемые агенты

| Агент | Автоматический контекст | Skills |
|---|---|---|
| Codex | `AGENTS.md`, `.codex/config.toml` | `.agents/skills/` |
| Claude Code | `CLAUDE.md` | `.claude/skills/` |
| Gemini CLI | `GEMINI.md` | Канонические `skills/` по ссылкам из контекста |
| GitHub Copilot | `.github/copilot-instructions.md`, `AGENTS.md` | Канонические `skills/` по ссылкам |
| Другие модели | `AI_WORKFLOW.md` | Передайте нужный `skills/*/SKILL.md` в контекст |

Все адаптеры ссылаются на одну каноническую методологию. Не редактируйте несколько копий правил вручную.

## Правила безопасности

- Не коммитьте `.env`, OAuth cookies, NotebookLM `storage_state.json` или MCP-токены.
- Не публикуйте материал без двух Human Gates.
- NotebookLM — инструмент синтеза, а не источник.
- Ahrefs не меняет утверждённый тезис без возврата к Human Gate 1.
- Внешние публикации, перезапись Notion/Figma и push требуют явного разрешения человека.
- Репозиторий рекомендуется держать приватным: он содержит неопубликованные материалы и внутренний канон.

## Документация

- [`SETUP.md`](SETUP.md) — установка агентов и подключение сервисов
- [`AI_WORKFLOW.md`](AI_WORKFLOW.md) — универсальный контракт для любой модели
- [`system/README.md`](system/README.md) — подробная карта производственного процесса
- [`CONTRIBUTING.md`](CONTRIBUTING.md) — правила совместной работы

## Опубликованный референс

[How Kinescope Increased Its AI Visibility By Fixing Content It Already Had](https://www.findrix.ai/blog/how-kinescope-increased-its-ai-visibility) — 4 сентября 2026 года.
