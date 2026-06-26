# LaTeX 論文寫作起手包(VS Code 本機版)

給同學的 **LaTeX + VS Code 論文寫作教學包**。clone 下來照著做,10 分鐘內就能在本機編譯出第一份 PDF 論文。

---

## 0. 這個包裡有什麼

```
paper/
├── main.tex            # 論文主檔(已含標題、摘要、章節、公式、表格、引用範例)
├── references.bib      # 參考文獻資料庫(BibTeX)
├── .latexmkrc          # latexmk 編譯設定(自動跑 pdflatex + bibtex)
├── .vscode/
│   └── settings.json   # VS Code 一鍵編譯設定(存檔自動 build)
├── .gitignore          # 忽略 build/ 等產物
└── README.md           # 你正在看的教學
```

編譯產物(PDF、aux 檔)會放在 `build/`,不會弄亂原始檔。

---

## 1. 安裝三樣東西

| 工具 | 用途 | 下載 |
|---|---|---|
| **MiKTeX** | LaTeX 發行版(真正的編譯器) | <https://miktex.org/download> |
| **VS Code** | 編輯器 | <https://code.visualstudio.com/> |
| **LaTeX Workshop** | VS Code 的 LaTeX 擴充 | VS Code 擴充市集搜 `LaTeX Workshop`,或執行 `code --install-extension James-Yu.latex-workshop` |

> 安裝 MiKTeX 時選 **"Install missing packages on the fly = Yes"**,第一次編譯它會自動補缺套件。

驗證安裝(在終端機輸入):
```bash
pdflatex --version
latexmk --version
```
有版本號就 OK。

---

## 2. 開始寫

1. 用 VS Code 開啟這個資料夾:`File → Open Folder → 選 paper/`
2. 打開 `main.tex`
3. **存檔(Ctrl+S)會自動編譯**,或按 **Ctrl+Alt+B** 手動編譯
4. 按 **Ctrl+Alt+V** 在分頁開啟 PDF 預覽
5. 在 PDF 上 **Ctrl+左鍵** 可跳回原始碼對應位置(SyncTeX 正向/反向定位)

---

## 3. 常用語法速查

| 想做的事 | 寫法 |
|---|---|
| 章節 | `\section{}` `\subsection{}` |
| 粗體 / 斜體 | `\textbf{}` / `\textit{}` |
| 行內公式 | `$E=mc^2$` |
| 獨立公式 | `\begin{equation} ... \end{equation}` |
| 插圖 | `\includegraphics[width=\linewidth]{fig.png}`(需 `figure` 環境) |
| 引用文獻 | `\citep{key}`(key 來自 `references.bib`) |
| 交叉引用 | 標 `\label{sec:x}`,引用 `\ref{sec:x}` |

---

## 4. 加參考文獻

1. 在 Google Scholar 找到文獻 → 點「"」引用 → 選 **BibTeX** → 複製
2. 貼進 `references.bib`
3. 在文中用 `\citep{該筆的 key}`
4. 存檔重新編譯,文獻表會自動生成

---

## 5. 常見問題

- **編譯沒反應 / 找不到 latexmk**:確認 MiKTeX 已加入 PATH,重開 VS Code。
- **第一次編譯很久**:MiKTeX 在背景下載套件,正常,等它跑完。
- **引用顯示成 `[?]`**:存檔再編譯一次(BibTeX 需要兩趟)。latexmk 會自動處理。
- **要清掉產物**:刪掉 `build/` 資料夾即可。

---

## 6. 進階(選用)

- 換期刊模板:把 `main.tex` 換成 IEEE(`IEEEtran`)、Elsevier(`elsarticle`)等模板,其餘流程不變。
- 中文論文:改用 `xelatex` 引擎 + `ctex` 套件。
- 雲端協作:可同時用 [Overleaf](https://overleaf.com),把這個資料夾上傳即可。

---

授權:MIT(見 `LICENSE`)。歡迎自由取用、修改、分享給同學。
