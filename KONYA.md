# AI 試玩員：使用說明

這個 repo 只放「試玩員」的設定，不放遊戲原始碼、也不放任何金鑰。
每次試玩時，GitHub 的機器會暫時下載私人的遊戲 repo、在 iOS 模擬器上打包開發版，
讓 3 位 AI 試玩員各拿一支模擬 iPhone 玩，最後寫繁中報告。

- 公開 repo：GitHub 的 Mac 機器免費。公開的執行紀錄只看得到數量和狀態；
  報告、截圖、打包紀錄都先用你的公鑰加密才上傳，只有你電腦上的私鑰解得開。
- 費用：AI 用量算在你的 Claude 訂閱裡（一支手機大約 4–8 分鐘）。
- 已知限制：它只能「快速滑一下」，倒酒這種要按住的拖曳可能倒不滿。
  所以它主要抓：卡住、沒反應、字被切掉、頁面空白、離開再回來壞掉。
  手勢本身由 konya-app 裡的 qa/pw/monkey.js 測。

## 試玩員
| 代號 | 手機 | 做什麼 |
|---|---|---|
| xiaomei | iPhone 16、深色、大字 | 新玩家，從頭玩序章 |
| ahming | iPhone SE、淺色、特大字 | 用開發者選單跳到第 15 晚，打開每一頁 |
| tingyu | iPhone 16 Pro Max、深色 | 跳到週年後，玩到一半離開 App 再回來 |

## 第一次設定（你自己做，只要一次）

### 1. 加密金鑰和 Claude 權杖
在終端機：
```bash
cd ~/Developer/personal/repos/app-agent-testers
./setup.sh
```
- 它會在你電腦的 `~/.mobile-agent-testers/` 建一把私鑰（不會上傳），並把公鑰推到這個 repo。
- 問你「Choose 1 or 2」時選 **1**（Claude 訂閱）。
- 另開一個終端機視窗，執行 `claude setup-token`，照畫面登入，把拿到的權杖（sk-ant-oat 開頭）
  貼回 setup.sh 的視窗（貼上時看不到字是正常的）。

### 2. 讓它讀得到私人的遊戲 repo
1. 打開 GitHub → 右上頭像 → Settings → Developer settings → Personal access tokens →
   **Fine-grained tokens** → Generate new token。
2. Token name 隨意（例如 agent-testers-read）；Expiration 選 90 天。
3. Repository access 選 **Only select repositories** → 只勾 `konya-app`。
4. Permissions → Repository permissions → **Contents：Read-only**（其他都不用開）。
5. 產生後複製，在終端機：
   ```bash
   cd ~/Developer/personal/repos/app-agent-testers
   gh secret set SOURCE_REPO_TOKEN
   ```
   貼上後按 Enter。

做完跟 Claude 說「試玩員設定好了」，之後跑試玩、解密報告、整理重點都由 Claude 做。

## 跑一次試玩（Claude 會幫你跑）
```bash
bash run-konya.sh            # 測 main
bash run-konya.sh 某個分支    # 測還沒合併的分支
gh run watch                 # 看進度，約 30–40 分鐘
bash scripts/collect.sh <run id>   # 解密報告 → runs/<id>/SUMMARY.md
```
