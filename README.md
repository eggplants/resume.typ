# resume.typ

[![ci](https://github.com/eggplants/resume.typ/actions/workflows/ci.yml/badge.svg)](https://github.com/eggplants/resume.typ/actions/workflows/ci.yml)

[Typst](https://typst.app/) で職務経歴書と履歴書を書くテンプレートです。志望動機を応募先ごとのファイルに分けておくと、応募先の数だけ PDF を作り分けます。

| 書類 | ソース | PDF |
| --- | --- | --- |
| CV / 職務経歴書 | [en](cv.en.typ) / [ja](cv.ja.typ) | [en](cv.en.pdf) / [ja](cv.ja.pdf) |
| Resume / 履歴書 | [ja](resume.ja.typ) | [ja](resume.ja.pdf) |

## 使い方

1. 「Use this template」からリポジトリを作る
2. [mise](https://mise.jdx.dev/) を入れ、`mise install` でツールをそろえる
3. `cv.ja.typ`、`cv.en.typ`、`resume.ja.typ`、`photo.png` を自分の内容に書き換える
4. `mise run build` で PDF を作る

フォントは Noto Serif、Noto Sans、Noto Serif CJK JP、Noto Sans CJK JP を使います。Typst は見つからないフォントを警告するだけで代わりのフォントで組むので、先に入れておいてください。

| タスク | 内容 |
| --- | --- |
| `mise run build` | すべての PDF を作る |
| `mise run watch:cv-ja [応募先]` | `cv.ja.typ` を保存するたびに作り直す。`watch:cv-en`、`watch:resume-ja` も同じ |
| `mise run fmt` | Typst、Markdown、TOML を整形する |
| `mise run lint` | 整形と GitHub Actions のワークフローを検査する |
| `mise run init` | コミット前に `lint` を走らせる Git フックを入れる |

## 志望動機

志望動機は `motivation/<応募先>.ja.typ` と `motivation/<応募先>.en.typ` に書きます。`mise run build` は、ファイルを置いた応募先ごとに次の PDF を作ります。

| ファイル | 作られる PDF |
| --- | --- |
| `motivation/<応募先>.ja.typ` | `cv.ja.<応募先>.pdf`、`resume.ja.<応募先>.pdf` |
| `motivation/<応募先>.en.typ` | `cv.en.<応募先>.pdf` |

`general` は応募先を決めていないときの志望動機です。`resume.ja.pdf` と `cv.en.general.pdf` に入ります。`cv.ja.pdf` と `cv.en.pdf` には志望動機が入りません。

CI は PDF を 1 つずつ成果物として保存します。応募先を増やしたり減らしたりしたときは、`.github/workflows/ci.yml` の `upload-N` のステップも PDF の数に合わせてください。数が合わないと CI が失敗します。

## サンプルの内容

入っている書類は、1904年9月の野口英世がロックフェラー医学研究所に応募するという設定で書いた架空のものです。経歴は Wikipedia の「[野口英世](https://ja.wikipedia.org/wiki/%E9%87%8E%E5%8F%A3%E8%8B%B1%E4%B8%96)」を参考にしました。志望動機と自己PRの文章、住所、電話番号、メールアドレスは創作です。`photo.png` は写真の位置を示すための画像です。
