# 06. Prompt 寫法 + 開新視窗 / 角色切換(避免記憶污染)

> 適用場景：用 Claude / ChatGPT 等 LLM 輔助論文寫作時，怎麼問才精準？
> 什麼時候要開新視窗？角色要怎麼切換？

---

## 一、為什麼要避免「記憶污染」？

LLM 在同一個對話視窗裡會把你之前說過的話全部當成背景。這會帶來問題：

| 狀況 | 影響 |
|---|---|
| 你先討論 A 論文的論點，再問 B 論文的寫法 | 模型可能把 A 的假設帶進 B 的建議裡 |
| 你在同一視窗反覆修稿，前幾版草稿的措辭被「記住」 | 模型傾向還原舊措辭，難以真正改風格 |
| 你用中文討論完思路，切換想要英文潤稿 | 模型仍用中文邏輯組織英文句子 |
| 對話太長（超過模型的 context window） | 模型靜默地截掉最早的內容，行為變得不可預期 |

**解法：給角色 / 任務設定邊界，並在對的時機開新視窗。**

---

## 二、核心公式：一個好 Prompt 的結構

```
[角色] + [任務] + [材料] + [格式/限制]
```

### 範例：修改 Introduction

```
你是一位 NLP 領域的英文學術論文審稿人（ACL 審稿標準）。
請幫我修改以下的 Introduction，讓它：
  1. 前兩句就點出研究缺口
  2. 用 present tense 敘述
  3. 不超過 200 字
  4. 不要改動數字與引用

原文：
---
[貼上你的 Introduction]
---
```

### 為什麼這樣寫有效？

| 元素 | 作用 |
|---|---|
| `NLP 領域的英文學術論文審稿人` | 鎖定領域語境，不給通用建議 |
| `ACL 審稿標準` | 模型知道品質基準在哪 |
| 明確的條件 1–4 | 壓縮模型的「解釋空間」，輸出更精準 |
| `---` 分隔線 | 清楚告訴模型哪裡是指令、哪裡是材料 |

---

## 三、論文寫作常用 Prompt 模板

### 3.1 寫 Abstract

```
You are an academic editor for a computer science journal.
Write a concise abstract (max 150 words) for the following paper summary.
Use past tense for methods and results.
Return only the abstract, no preamble.

Paper summary:
---
[你的摘要草稿或研究重點條列]
---
```

### 3.2 潤稿（English polishing）

```
Polish the following paragraph for submission to [target journal/conference].
- Fix grammar and word choice only; do NOT change the meaning or structure.
- Prefer active voice.
- Return the revised paragraph, followed by a brief bullet list of changes made.

Original:
---
[貼段落]
---
```

### 3.3 找邏輯漏洞

```
Act as a skeptical reviewer. List up to 5 logical weaknesses or missing justifications
in the following Methods section. Be specific and cite the problematic sentence.

Methods:
---
[貼 Methods]
---
```

### 3.4 產出 Related Work 段落架構

```
I am writing the Related Work section for a paper on [你的主題].
The following are the key papers I plan to cite:
[列出論文標題或 bibtex key 與一句話摘要]

Draft a paragraph structure (not the full text) showing:
- Which papers to group together and why
- The logical flow from oldest to newest
- How my work differs from each group
```

### 3.5 生成 BibTeX 條目（驗證用）

```
Generate a BibTeX entry for:
Author: [作者]
Title: [論文標題]
Year: [年份]
Venue: [期刊/會議名]

If you are not certain of any field, mark it as [TODO] instead of guessing.
```

> ⚠️ LLM 產的 BibTeX 可能有幻覺（假 DOI、假卷期號）。一定要回 Google Scholar 或 DOI 官網驗證。

---

## 四、何時要開新視窗？

### 需要開新視窗的三個時機

```
1. 切換任務性質
   改 Abstract → 改 Methods → 改 Discussion
   不同段落各開一個視窗，避免前段的語氣/假設汙染後段。

2. 重置角色
   你在同一窗口改了 5 遍草稿，模型開始「記住」你的舊寫法。
   → 開新視窗，從乾淨的角色定義重新開始。

3. 對話超過 ~20 輪
   大多數 LLM 的有效記憶約 4,000–32,000 tokens。
   對話太長後模型會靜默丟掉早期的 context。
   → 開新視窗並把精華（確定的修改版本）貼進去作為「記憶外掛」。
```

### 不需要開新視窗

- 同一段落的連續小修（「再短一點」「把第三句移到最前面」）
- 同一節（Section）內的討論

---

## 五、角色切換的標準流程

每次開新視窗，用同一個「角色宣告」起手，然後貼入你要處理的材料：

```
System context（每個新視窗的第一則訊息）：
---
You are an expert academic writing assistant for English-language computer science papers.
In this session, your task is: [THIS SESSION's ONE TASK].
Do not make assumptions from previous sessions; base all suggestions only on what I provide here.
---
```

然後貼材料、下指令。

---

## 六、一張「何時開新視窗」決策圖

```
開始一個新的論文寫作工作
        |
        v
是否已有進行中的對話？
   |           |
  No          Yes
   |           |
直接用      任務性質是否改變？（換段落、換角色、換語言）
   |           |            |
   |          No           Yes
   |           |            |
   |        繼續用        對話超過 20 輪嗎？
   |                      |          |
   |                     No         Yes
   |                      |          |
   |                   繼續用    開新視窗
   |                              + 貼精華版材料
   v
確認新視窗第一句是「角色宣告」
```

---

## 七、防污染小技巧

1. **把「確認版」儲存到 `.tex` 檔**，不要依賴 LLM 記住你確認過的版本。
2. **在 prompt 裡明確說「這是最終版的 Introduction」**，讓模型知道這段不該被改。
3. **不要在同一視窗裡又寫論文、又問 LLM 無關的事**（例如問天氣、寫 email），角色會漂移。
4. **需要長記憶時，用筆記（Obsidian / Notion）存「決策日誌」**，每次開新視窗把決策日誌貼進去作為背景。

---

> 下一步：[05. 連結 NotebookLM 作為文獻問答來源](05-notebooklm.md)（待補）
