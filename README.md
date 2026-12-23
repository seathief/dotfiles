# 設定檔位置

- zsh
  - 主設定檔：`~/.zshrc`
  - 輔助腳本：`~/.zsh/helper.sh`
  - Pi profiles：`~/.zsh/pi-profiles.sh`
  - `picoding` 使用 coding profile，`pisurvey` 使用 survey profile，`piuse` 使用 computer-use profile
  - 皆以 `PI_CODING_AGENT_SESSION_DIR` 指定共用工作階段目錄 `~/.pi/sessions`

- fish
  - 主設定檔：`~/.config/fish/config.fish`
  - Pi profiles：`~/.config/fish/functions/{picoding,pisurvey,piuse}.fish`
  - zoxide 選取：`~/.config/fish/functions/zoxide_fzf.fish`
  - 1Password：`~/.config/fish/functions/oprun.fish`，`oprun <指令>` 以 `op run` 解析 `~/.env` 的 `op://` 引用後再執行
  - Hugging Face：`~/.config/fish/functions/hfrun.fish`
    - `hfrun <指令> [參數...]` 從 `pass` 的 `huggingface/token` 讀取第一行，只把 `HF_TOKEN` 傳給指定指令及其子程序。例如：`hfrun hf auth whoami`。
    - 目前 `hfrun.fish` 由 chezmoi 管理，Hugging Face token 存在 `pass` 裡。
  - 不含備份檔、歷史紀錄、`fish_variables` 與自動產生的 completions。

- git
  - 全域設定檔：`~/.gitconfig`
  - 全域忽略設定：`~/.gitignore_global`
  - 不設 `core.hooksPath`：全域 hook 會吃掉各 repo 自己的 hook
  - 新 worktree 要帶 `.env` 時手動跑 `~/bin/worktree-sync-env.sh`

- mise
  - 設定檔：`~/.config/mise/config.toml`，設定工具版本與安裝冷卻期，不自動載入 `~/.env`
  - 全域 npm 工具寫成 `"npm:<套件>" = "latest"`，不用 `npm install -g`；`mise upgrade` 升級，只裝發佈滿 3 天的版本
  - `~/.tool-versions`：go 與 yarn 的版本；兩個檔案都有的工具（如 node）以 `config.toml` 為準
  - 套用後執行 `mise install` 安裝工具
  - `~/.env` 中的 1Password 憑證使用 `op://` 引用，不放明文

- herdr
  - 設定檔：`~/.config/herdr/config.toml`，主題為 `tokyo-night`

- tmux
  - 設定檔：`~/.tmux.conf`

- gpg-agent
  - 設定檔：`~/.gnupg/gpg-agent.conf`

- claude code
  - 設定檔：`~/.claude/CLAUDE.md`

- gemini cli
  - 設定檔：`~/.gemini/GEMINI.md`
