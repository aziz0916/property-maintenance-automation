# 物業維修流程自動化

以虛構物業公司為情境的模擬接案練習。專案使用虛構資料，
不代表已承接真實案件，也不提供真實客戶服務。

## 專案目標

建立「維修案件登錄 → 狀態更新 → 通知」的最小可行產品（MVP）。

## 功能

- 住戶登入後新增維修案件，並查看自己的案件與處理進度。
- 管理員查看案件、協助更正資料，以及更新狀態和處理進度。
- 新增案件時，透過 n8n 發送測試通知給管理員。
- 案件狀態變更時，透過 n8n 發送測試通知給該案件的住戶。
- 使用 Mailpit 接收測試信件。

## 技術

- NocoBase：資料表、操作介面與權限。
- PostgreSQL：儲存資料，並以觸發器協助設定案件住戶。
- n8n：通知流程。
- Mailpit：本機測試信件。
- Docker Compose：啟動獨立的專案服務。

## 本機服務

| 服務 | 網址 |
|---|---|
| NocoBase | http://localhost:13007 |
| n8n | http://localhost:5689 |
| Mailpit | http://localhost:8027 |

## 目前狀態

核心功能與主要通知情境已使用虛構資料測試。
專案仍在整理設定、測試紀錄與重建文件。

## 啟動服務

1. 複製 `.env.example` 為 `.env`：

   ```powershell
   Copy-Item .env.example .env
   ```

2. 編輯 `.env`，設定本機練習用密碼與金鑰。
3. 啟動服務：

   ```powershell
   docker compose up -d
   ```

若已使用既有資料卷，請保留原本的密碼與金鑰；直接修改 `.env`
中的值不會自動更新既有 PostgreSQL 密碼，也可能使既有資料無法正常使用。

## 重建限制

目前的 `compose.yaml` 可啟動服務，但不會自動還原 NocoBase
資料表、頁面、角色權限與工作流程。這些設定需參考
`docs/nocobase-setup.md` 手動建立。

`database/assign-resident-on-create.sql` 需在建立
`maintenance_requests` 資料表及 `resident_id` 欄位後套用。

n8n 工作流程範例位於 `n8n/workflows/`。匯入後需重新建立並
選擇 SMTP 憑證，並依環境確認 Webhook 與 NocoBase 流程設定。

本專案目前為本機模擬練習，尚未完成自動化部署及完整的
安全性與正式環境驗證。