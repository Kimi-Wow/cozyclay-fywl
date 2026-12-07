# cozyclay-fywl

**简体中文** · [English](#english)

本仓库是 [CozyClay](https://github.com/HaD0Yun/CozyClay)（作者 [HaD0Yun](https://github.com/HaD0Yun)）的修改版（fork），供我们团队在内部做 AI 视频预演使用。CozyClay 的全部版权归原作者及各贡献者所有。

- **上游版本：** 基于 `HaD0Yun/CozyClay` 的 commit [`2f223cd`](https://github.com/HaD0Yun/CozyClay/commit/2f223cd80bf39c47ef7d6731a59eaa6073cfd775)（v3.3.7）。
- **许可证：** 与上游相同，整体采用 GNU Affero General Public License v3.0 或更高版本（`AGPL-3.0-or-later`），全文见 [`LICENSE`](LICENSE)，许可说明见 [`LICENSING.md`](LICENSING.md)。第三方素材适用各自的许可证，见 [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md)。
- **不是官方版本：** 本仓库与 CozyClay 原作者没有关联，也未经其认可。问题请反馈到本仓库，不要反馈给上游。
- **源码提供（AGPL 第 13 条）：** Studio 页脚的「Source code (AGPL)」链接指向本仓库（见 [`.env`](.env) 中的 `VITE_SOURCE_CODE_URL`）。我们部署的每个版本都以本仓库中的某个 commit 为准。

## 相对上游的改动

上游已有的文件里，我们新增和修改的内容都列在下表，修改日期以 git 历史为准。

| 日期 | 文件 | 改动 |
|---|---|---|
| 2026-12-07 | `FORK.md` | 新增：本说明 |
| 2026-12-07 | `README.md`、`README.zh-CN.md` | 顶部加修改版声明 |
| 2026-12-07 | `.env` | 新增：把 AGPL 源码链接指向本仓库 |
| 2026-12-07 | `tools/fywl/start-studio.sh` | 新增：关闭遥测和更新检查、固定端口的启动脚本 |
| 2026-12-07 | `tools/fywl/cclay-live.sh` | 新增：命令行控制 Studio（`cozyclay live`）的包装脚本 |
| 2026-12-07 | `mcp/live-hub.mjs` | 修改：环境变量 `COZYCLAY_LIVE_ALLOWED_ORIGINS` 列出的来源（如内网工作站）也可以作为编辑器连接本地 MCP；默认行为不变 |
| 2026-12-07 | `tools/fywl/deploy/` | 新增：内网工作站静态部署（构建脚本、Python 静态服务、systemd 用户服务） |
| 2026-12-07 | `tools/fywl/mcp-workstation.sh` | 新增：给 AI 客户端用的本地 MCP 启动脚本，放行工作站上的 Studio |
| 2026-12-07 | `index.html`、`app/index.html` 等 7 个页面 | 修改：删除上游官网的 Cloudflare Web Analytics 统计脚本，内网部署不向外发访问数据 |

## 使用

```bash
tools/fywl/start-studio.sh          # 启动 Studio：http://127.0.0.1:5209/app/
tools/fywl/cclay-live.sh status     # 命令行控制 Studio
tools/fywl/deploy/deploy.sh         # 构建已提交的代码并部署到内网工作站：http://192.168.3.210:8090/app/
tools/fywl/mcp-workstation.sh       # 本地 MCP，连接工作站上的 Studio
```

内网地址不是 HTTPS，每台电脑的 Chrome 要先在 `chrome://flags/#unsafely-treat-insecure-origin-as-secure` 里加入 `http://192.168.3.210:8090` 并启用，否则 Studio 无法运行。

---

<a id="english"></a>

## English

This repository is a modified version (fork) of [CozyClay](https://github.com/HaD0Yun/CozyClay) by [HaD0Yun](https://github.com/HaD0Yun), used by our team for AI video previs. All copyright in CozyClay remains with its author and contributors.

- **Upstream:** based on `HaD0Yun/CozyClay` commit [`2f223cd`](https://github.com/HaD0Yun/CozyClay/commit/2f223cd80bf39c47ef7d6731a59eaa6073cfd775) (v3.3.7).
- **License:** same as upstream, `AGPL-3.0-or-later` for the combined work; see [`LICENSE`](LICENSE) and [`LICENSING.md`](LICENSING.md). Third-party material keeps its own terms; see [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md).
- **Unofficial:** not affiliated with or endorsed by the CozyClay author. Report issues here, not upstream.
- **Network source offer (AGPL §13):** the Studio footer link "Source code (AGPL)" points to this repository (`VITE_SOURCE_CODE_URL` in [`.env`](.env)). Every version we deploy corresponds to a commit in this repository.

The table above lists every change against upstream; dates come from the git history.
