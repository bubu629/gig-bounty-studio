# GigBounty Studio

> **支持中英双语的 Telegram 任务悬赏、Stars 托管支付与 TON 结算 Mini App**

GigBounty Studio 是一套面向任务发布者、接单用户与 Telegram 社群生态的任务悬赏工具。通过独立中英双语 Mini App 交互界面结合 Bot 与频道联动，打通**任务发布 — Stars 托管 — 审核发放 — TON 结算**闭环，提升悬赏协作效率与资金流转透明度。

* **Bot 入口**：[https://t.me/GigBountybot](https://t.me/GigBountybot)
* **Mini App 直连**：[https://t.me/GigBountybot/app](https://t.me/GigBountybot/app)
* **Mini App 域名入口（`t.me.app` 格式）**：`https://t.me.app/GigBountybot/app`
* **Web App 部署地址**：[https://gig-bounty-studio.pages.dev/](https://gig-bounty-studio.pages.dev/)

---

## 核心亮点

* **中英双语独立交互**：提供清晰的中英文切换与浏览体验，适配全球化 Telegram 社群与多语言用户群。
* **Bot + 频道联动分发**：与 `@GigBountybot` 及关联任务频道协同运作，让悬赏信息触达与状态流转更顺畅。
* **Stars 托管与 TON 结算**：集成 Telegram Stars 托管支付机制与 TON 区块链打款/结算流程，兼顾轻量体验与链上支付灵活性。
* **边缘计算轻量部署**：基于 Cloudflare Pages 与边缘节点构建，前端响应快、维护成本低，适合持续迭代。

---

## 适用场景

* **悬赏任务发布方与推广团队**：需要快速发布任务、统一管理接单与结算流程的场景。
* **Telegram 活跃用户与任务参与方**：希望在熟悉的应用内浏览悬赏、完成任务并获得奖励的群体。
* **独立开发者与 Web3 工具构建者**：希望参考 Telegram Mini App + Stars 支付 + TON 结算落地方案进行二次开发。

---

## 快速开始

1. 克隆仓库并安装依赖：
   ```bash
   git clone [https://github.com/bubu629/gig-bounty-studio.git](https://github.com/bubu629/gig-bounty-studio.git)
   cd gig-bounty-studio
   npm install
