# Findrix Content System

Переносимая система для статей Findrix и LinkedIn-постов Иосифа. Работает в Codex, Claude Code, Gemini CLI и других AI-агентах, которые умеют читать локальные инструкции и вызывать MCP.

## Быстрый запуск

1. Откройте клонированную папку проекта как корень workspace.
2. Скопируйте `.env.example` в `.env` и добавьте только нужные локальные ключи.
3. Подключите сервисы по [`SETUP.md`](SETUP.md).
   Для автоматизированного onboarding попросите агента: `Используй findrix-system-setup`.
4. Запустите проверку:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/bootstrap.ps1
powershell -ExecutionPolicy Bypass -File scripts/validate_repository.ps1
powershell -ExecutionPolicy Bypass -File scripts/handoff_smoke_test.ps1
```

5. Запустите AI-агента из корня проекта:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/start_agent.ps1 -Agent codex
```

При первом запуске Codex подтвердите доверие к клонированному репозиторию: только trusted project загружает `.codex/config.toml` и проектные MCP. Для Claude Code замените `codex` на `claude`, для Gemini CLI — на `gemini`.

## Как написать статью

Передайте агенту тему и команду: `Используй findrix-article-pipeline`.

1. Система формулирует проблему читателя и исследовательский вопрос.
2. Собирает первичные источники, реальные материалы и evidence ledger.
3. Находит неочевидные выводы, тезис и reader journey.
4. Создаёт topic package в `topics/<slug>.md`.
5. Останавливается на **Human Gate 1** — человек утверждает структуру.
6. Собирает Ahrefs-ключи, удаляет смысловые дубли и оставляет 5–12 рабочих фраз, максимум 15.
7. Пишет черновик в `drafts/<slug>.md` только по утверждённой структуре.
8. Проверяет факты, продуктовые утверждения, логику и человеческий голос.
9. Останавливается на **Human Gate 2** — человек утверждает текст.
10. Готовит финал, три визуала и при явном разрешении публикует материалы в Notion/Figma.

Главный skill: [`skills/findrix-article-pipeline/SKILL.md`](skills/findrix-article-pipeline/SKILL.md).

## Как написать LinkedIn-посты

Передайте агенту период, частоту публикаций и команду: `Используй findrix-content-pipeline`.

Skill использует актуальный industry radar, TOV Иосифа, проверку повторов, контент-сетку и визуальный баланс. Результаты сохраняются в `linkedin/yosif/`.

## Сервисы

| Сервис | Для чего | Обязателен |
|---|---|---|
| NotebookLM | Поиск и синтез по загруженным источникам | Для полного research stage |
| Ahrefs MCP | Сбор поисковых ключей и SERP-данных | Для article keyword stage |
| Notion MCP | Публикация topic package и draft | Только для публикации |
| Figma MCP | Создание редактируемых баннеров | Только для Figma-производства |
| GitHub CLI | Публикация и совместная работа с репозиторием | Только для GitHub |

Точные команды подключения: [`SETUP.md`](SETUP.md).

## Папки проекта

| Путь | Назначение |
|---|---|
| `system/` | Правила research, editorial, writing, release и visuals |
| `canon/` | Проверенные продуктовые факты, аудитория и TOV |
| `skills/` | Канонические skills и скрипты |
| `.agents/skills/` | Адаптеры для Codex и Agent Skills-клиентов |
| `.claude/skills/` | Адаптеры для Claude Code |
| `strategy-sources/` | Внутренние источники тем |
| `research/` | Research dossier, evidence ledger и NotebookLM-логи |
| `topics/` | Утверждённые структуры после Human Gate 1 |
| `keywords/` | Сырые Ahrefs-данные и очищенный writing set |
| `drafts/` | Черновики до Human Gate 2 |
| `final/` | Утверждённые Markdown-файлы |
| `banners/` | Brief, SVG и preview баннеров, включая примеры |
| `linkedin/yosif/` | Контент-сетки, посты и визуалы Иосифа |
| `reels/` | Сохранённый пример сценария короткого видео |
| `scripts/` | Запуск, bootstrap и валидация проекта |

Скрытые папки `.codex/`, `.github/`, `.agents/` и `.claude/` нужны для переносимости между агентами. Локальные `.tools/`, `models/`, `.tmp-*` и `.env` не входят в Git.

## Правила

- NotebookLM помогает искать материал, но не считается источником.
- Ahrefs не меняет утверждённый тезис без возврата к Human Gate 1.
- Черновик использует только очищенный `keywords-writing-set.csv`, а не весь экспорт Ahrefs.
- Markdown-файлы в репозитории — источник истины; Notion и Figma — рабочие поверхности.
- Не коммитьте токены, cookies, OAuth state, локальные модели и клиентские данные.
- Репозиторий должен оставаться приватным, пока внутренние материалы не разрешены к публикации.

Подробный модель-независимый контракт: [`AI_WORKFLOW.md`](AI_WORKFLOW.md).
