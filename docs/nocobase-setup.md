# NocoBase 設定紀錄

本文件記錄模擬案件的主要設定，供後續整理與重建時參考。
所有帳號與案件資料皆為測試用途。

## 資料表

### 維修案件

- Collection name：`maintenance_requests`
- 預設欄位：ID、Created at、Created by、Last updated at、Last updated by。

| 顯示名稱 | 欄位名稱 | 類型／用途 |
|---|---|---|
| 維修標題 | `title` | 單行文字 |
| 問題描述 | `description` | 長文字 |
| 維修地點 | `location` | 單行文字 |
| 聯絡方式 | `contact_info` | 單行文字 |
| 處理進度說明 | `progress_note` | 長文字 |
| 案件狀態 | `status` | 單選，預設 `pending` |
| 住戶 | `resident` | Many to one，關聯 Users |
| 住戶 ID | `resident_id` | 住戶關聯的外鍵 |

狀態選項：

| 值 | 顯示名稱 |
|---|---|
| `pending` | 待處理 |
| `in_progress` | 處理中 |
| `completed` | 已完成 |
| `cancelled` | 已取消 |

## 角色與帳號

- 管理員：管理案件、指定住戶及更新狀態。
- 住戶：新增案件，並只能查看屬於自己的案件。
- 測試帳號：住戶 A、住戶 B；Email 使用 `example.test` 網域。

住戶角色的案件查看範圍條件：

```text
resident_id = Current user / ID
```

住戶新增權限只開放維修標題、問題描述、維修地點及聯絡方式。
住戶沒有案件編輯或刪除權限。

## 頁面

- **維修案件管理**：供管理員新增及編輯案件。
- **我的維修案件**：供住戶新增及查看自己的案件。

## 工作流程

### 新增案件通知管理員

- 觸發器：Post-action event。
- Global mode，選擇 Create record action。
- 透過 HTTP request 將案件 ID 與標題送至 n8n。

### 狀態變更通知住戶

- 觸發器：Collection event。
- Trigger on：After record updated。
- Changed fields：案件狀態。
- Preload associations：住戶。
- 透過 HTTP request 將案件資料與住戶 Email 送至 n8n。

## 待補充

- 詳細畫面設定與重建步驟。
- 工作流程匯出或重建方式。
- 權限測試與通知測試紀錄。