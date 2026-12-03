# 《幽遊白書 特別編》— Yu Yu Hakusho: Tokubetsu Hen 中文漢化

**幽遊白書 特別編**（Yu Yu Hakusho - Tokubetsu Hen，1994，NAMCO，Super Famicom）

漫畫《幽遊白書》改編嘅 2D 格鬥遊戲。呢個 repo 提供
**繁體中文 / 简体中文 / 粵語（香港）** 三套中文漢化 IPS 補丁。

> ⚠️ **本 repo 不包含任何 ROM 資料。** 你需要自己擁有正版日版卡帶，
> 再用呢度嘅 IPS 補丁自己打 patch。

---

## 1. 漢化補丁（IPS）

| 語言 | 補丁檔 | 版本 | 大小 | SHA-256 |
|---|---|---|---|---|
| 繁體中文（台港） | `Yu_Yu_Hakusho_Tokubetsu_Hen_ZH-TW_v1.6.ips` | v1.6 | 263,857 B | `e63eca9eaee87ff7596406ffdd54dd119f2ef1d697fb88dfbd216b8d6faf7cfa` |
| 简体中文 | `Yu_Yu_Hakusho_Tokubetsu_Hen_ZH-CN_v1.6.ips` | v1.6 | 263,857 B | `9f3e6305c60073f4baa1aac5746416661083a331385d2ad7a022e65fd744a74d` |
| 粵語（香港） | `Yu_Yu_Hakusho_Tokubetsu_Hen_ZH-HK_v1.8.ips` | v1.8 | 263,856 B | `5cf153ee50498e04ba51b9f3ae716ccf8853f3527a313edabf47182f691a462b` |

三個補丁都係標準 IPS 格式（`PATCH` … `EOF`），offset 係 **絕對檔案位置**。

### ⚠️ 一定要由 2 MB 擴容到 4 MB

三隻補丁都會寫入原版 ROM 冇嘅 LoROM bank（`$20` 以上 = 中文字型 blob + 65c816 動態字型引擎），
所以唔可以直接打落原版 cartridge image：

| | |
|---|---|
| 原版 ROM | 2,097,152 B（2 MB，32 banks） |
| **漢化 ROM（輸出）** | **4,194,304 B（4 MB，64 banks）** |
| 字型 + 引擎位置 | file `0x200000–0x23FFFB`（262,140 B，LoROM bank `$20–$23`） |
| 補丁 records | 91–92（29 條 RLE），最高 offset `0x3FFFE1` |

`patches/ips_tool.py` 會自動計最高 offset 再**向上取整到 2 的冪** → 輸出正好 4 MB，唔使手動加 0。

### 打完補丁之後嘅 ROM 校驗

| 語言 | CRC32 | SHA-256 |
|---|---|---|
| TW v1.6 | `075b2767` | `5025a04a3b20adfc4908c811aa2d6b713c7ccf2d5edb6bc4ff33e462f4cff645` |
| CN v1.6 | `23f7f175` | `7c030b376a42f64a7962bafe4b90866e65df17ad26b594659f4c8e72f4df08a5` |
| HK v1.8 | `68c01fdc` | `1a779291baf4b4a15016543779e18f941cd265297a5919b17a73f2023127f963` |

---

## 2. 原版 ROM 校驗（一定要對得上先打補丁）

| | |
|---|---|
| 遊戲 | 幽遊白書 特別編（Yu Yu Hakusho - Tokubetsu Hen） |
| 大小 | 2,097,152 bytes (2.00 MB) |
| Mapping | LoROM（map mode `0x30`，含 FastROM） |
| Header | file offset `0x7FC0`（CPU `$00:$FFC0`） |
| Title | `YUUYUU TOKUBETUHEN` |
| Reset vector | file `0x7FFC` = `$8000` |
| CRC32 | `535cccac` |
| MD5 | `4442fa1537a32909dd1c6d914a12c246` |
| SHA-1 | `158cf857f54a45edd2e8360495546faae35ede05` |
| SHA-256 | `6101ee85a1b932bbd5dbae9d1169c382a49fce94ab1e59c58813b94b64ab2cd0` |

---

## 3. 點打補丁

### 用法 A：內置工具（只用 Python 3，冇其他 dependency）⭐ 推薦

```bash
python3 patches/ips_tool.py apply "原版.sfc" patches/Yu_Yu_Hakusho_Tokubetsu_Hen_ZH-TW_v1.6.ips out_tw.sfc
python3 patches/ips_tool.py info  patches/Yu_Yu_Hakusho_Tokubetsu_Hen_ZH-TW_v1.6.ips
python3 patches/ips_tool.py verify out_tw.sfc
```

`ips_tool.py` 會 **自動計算需要擴容到幾大**（由補丁最高 offset 決定），
唔使你手動加 0 補丁。Windows 用戶可以直接跑 `patches/打補丁.bat`。

### 用法 B：Rom Patcher JS（網頁版 —— 唔使裝任何嘢）

1. 開 <https://www.romhacking.net/patch/>
2. 撳 **「Apply Patch」**
3. **ROM 欄**揀你嘅乾淨日版 `.sfc`（2,097,152 bytes，CRC32 `535cccac`）
4. **Patch 欄**揀下載咗嘅 `.ips`
5. 撳 **「Apply patch」**，再撳輸出連結下載

> 網頁版 Rom Patcher.js 會自動擴容（輸出 ROM 大過原版係正常嘅）。
> 舊版 Rom Patcher JS 唔識擴容 → 輸出會被切走字型區，改用 `ips_tool.py` 或 Flips。

### 用法 C：Flips / Lunar IPS / 其他工具

一樣得，但**記得先擴容**再套補丁。詳見 `patches/IPS格式說明.txt`。

---

## 4. 內容

```
patches/
  Yu_Yu_Hakusho_Tokubetsu_Hen_ZH-TW_v1.6.ips   繁體中文補丁
  Yu_Yu_Hakusho_Tokubetsu_Hen_ZH-CN_v1.6.ips   简体中文補丁
  Yu_Yu_Hakusho_Tokubetsu_Hen_ZH-HK_v1.8.ips   粵語（香港）補丁
  ips_tool.py                                打補丁工具（python3，零 dependency）
  打補丁.bat                                  Windows 一鍵打補丁
  IPS格式說明.txt                              IPS 格式 + 擴容說明
tools/ips_tool.py                            同上（tools/ 副本）
translation/CREDIT.txt                       翻譯署名 + 授權
LICENSE                                      本 repo 授權
```

---

## 5. 授權 / License

- **翻譯文字、中文字型（glyph）、65c816 動態字型引擎、IPS 補丁及工具**：
  作者 **Ashley Yan**，授權 **CC BY-NC-SA 4.0**
  （<https://creativecommons.org/licenses/by-nc-sa/4.0/>）
  - CC = Creative Commons 授權；BY = 需要署名；NC = 不可商用；SA = 相同方式共享
- **本 repo 內其他檔案**：PolyForm Noncommercial License 1.0.0（見 `LICENSE`）

遊戲本體《幽遊白書 特別編》版權屬原版權方（NAMCO / Shueisha），
本翻譯與其無任何關聯，亦無任何官方認可。

## 6. Credits

- 原作：NAMCO — *幽遊白書 特別編*(1994, Super Famicom)
- 中文翻譯 / 字型 / 補丁：**Ashley Yan**
- 技術：標準 IPS 補丁格式 + 65c816 動態中文字型引擎

## 7. 相關連結

- 同系列漢化：[Battle Dodgeball 1](https://github.com/PSPNDSGBASP/battle-dodgeball-zh)、
  [Battle Dodgeball II](https://github.com/PSPNDSGBASP/battle-dodgeball-ii-zh)、
  [Motteke Oh! Dorobou](https://github.com/PSPNDSGBASP/motteke-oh-dorobou-zh)、
  [Kingyo Chuuihou](https://github.com/PSPNDSGBASP/kingyo-chuihou-zh)、
  [Ranma 1/2](https://github.com/PSPNDSGBASP/ranma-1-2-chukodan-zh)、
  [Hameln no Violin](https://github.com/PSPNDSGBASP/hameln-no-violin-zh)
