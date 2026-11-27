# AGENTS.md

本项目用于构建 devcontainer 镜像。

## 包管理器

- Python → **uv**（非 pip/poetry）

## 任务运行

```bash
mise t ls          # 查看全部任务
mise r task-name   # 执行任务
```

## tmux 约定

`tmux <session>:<window>.<pane>` — 例如 `tmux foo:2.3` 指 `foo` session 的第 2 窗口第 3 面板

## Shell 配置

安装脚本向 shell 配置文件追加配置块时，为每个块使用唯一且固定的独立注释行作为标记，例如 `# DuckDB`。追加前用 `grep -Fxq "# DuckDB" "$config_file"` 精确匹配整行。仅在目标文件缺少该标记时追加整个配置块，确保重复运行不会重复写入。

## 编码原则

- **Think Before Coding** — 阻止错误的假设和遗漏的权衡
- **Simplicity First** — 阻止过度设计和臃肿的抽象
- **Surgical Changes** — 阻止触碰未经要求的代码
- **Goal-Driven Execution** — 测试先行，验证成功标准
