# resume.typ

| 書類 | ソース | PDF |
| --- | --- | --- |
| CV / 職務経歴書 | [en](cv.en.typ) / [ja](cv.ja.typ) | [en](cv.en.pdf) / [ja](cv.ja.pdf) |
| Resume / 履歴書 | [ja](resume.ja.typ) | [ja](resume.ja.pdf) |

---

> [!NOTE]
> 以下の記述は、テンプレートからのリポジトリ作成後適宜削除してください。

[![ci](https://github.com/eggplants/resume.typ/actions/workflows/ci.yml/badge.svg)](https://github.com/eggplants/resume.typ/actions/workflows/ci.yml)

[Typst](https://typst.app/) で職務経歴書と履歴書を書くテンプレートです。

志望動機を応募先ごとのファイルに分けておくと、応募先の数だけ PDF を作り分けます。

## 使い方

[mise](https://mise.jdx.dev/) が必要です。

フォントは Noto Serif / Noto Sans / Noto Serif CJK JP / Noto Sans CJK JP を使い、なければTypst規定のフォントにフォールバックされます。

1. [`Use this template`](https://github.com/new?template_name=resume.typ&template_owner=eggplants) からリポジトリ作成
1. `mise install && mise run init`
1. `cv.ja.typ` / `cv.en.typ` / `resume.ja.typ` / `photo.png` を自分の内容に書き換える
1. 手元で `mise run build` するかコミットして Push → Workflow Artifact で PDF を確認

## 志望動機

志望動機は `motivation/<応募先>.{ja,en}.typ` に書きます。

| ファイル | `mise run build` で生成される PDF |
| --- | --- |
| `motivation/<応募先>.ja.typ` | `{cv,resume}.ja.<応募先>.pdf` |
| `motivation/<応募先>.en.typ` | `cv.en.<応募先>.pdf` |

`motivation/general.{ja,en}.typ` は汎用の志望動機で、 `resume.ja.pdf` と `cv.en.general.pdf` に反映されます。

応募先を増減させたときは、`.github/workflows/ci.yml` の `upload-N` ステップも合わせて変更してください。

## 初期値

1904年9月の[野口英世](https://ja.wikipedia.org/wiki/%E9%87%8E%E5%8F%A3%E8%8B%B1%E4%B8%96)がロックフェラー医学研究所に応募するという設定で書いた架空の内容です。

志望動機と自己PRの文章、住所、電話番号、メールアドレスは創作です。

[`photo.png`](./photo.png) は仮置きの画像です。

## ライセンス

[Unlicense](https://unlicense.org/)
