#import "@preview/hadronic-rirekisho:0.1.1": *

#let 明朝 = "Noto Serif CJK JP"
#let ゴシック = "Noto Sans CJK JP"
#let 等幅 = font-mono

#let 小 = system-font-size
#let 本文 = 9.5pt

#let 太線 = 1.5pt
#let 細線 = 0.5pt
#let 破線 = stroke(thickness: 0.5pt, dash: "dashed")

#let 左列 = 8.4em

#let 作成日 = datetime(year: 1904, month: 9, day: 1)

#let 志望先 = sys.inputs.at("target", default: "")
#let 表題 = if 志望先 != "" {
  "職務経歴書・志望動機"
} else {
  "職務経歴書"
}

#set document(title: 表題, author: "野口 英世", date: 作成日)

#show: 履歴書設定.with(
  paper: "a4",
  margin: (x: 1.8cm, y: 1.5cm),
  font: 明朝,
  sans_font: ゴシック,
  mono_font: 等幅,
  input_size: 本文,
  base_size: 本文,
  date: 作成日,
  date_style: "西暦",
)

#set page(footer: context align(center, text(
  size: 小,
  counter(page).display("1 / 1", both: true),
)))
#set par(justify: true, leading: 0.8em, spacing: 0.8em)
#set list(marker: [・], indent: 0pt, body-indent: 0.15em)
#show list: set par(justify: false)
#show strong: set text(font: ゴシック)
#show link: set text(fill: rgb("#0b4a8f"))

#show heading.where(level: 1): it => block(
  above: 1.6em,
  below: 0.9em,
  sticky: true,
  stroke: (left: 3pt),
  inset: (left: 0.6em, y: 0.25em),
  text(font: ゴシック, size: 11pt, weight: "bold", it.body),
)

// ── 部品 ──────────────────────────────────────────────────────
#let 文章(body) = {
  set par(first-line-indent: (amount: 1em, all: true))
  body
}

#let 強調(body) = underline(strong(body))

#let 補足(..項目) = {
  let 幅 = 2.8em
  set par(justify: false, hanging-indent: 幅)
  for (見出し, 内容) in 項目.named() {
    block(above: 0.7em, below: 0.7em, {
      box(width: 幅, text(font: ゴシック, size: 小, 見出し))
      内容
    })
  }
}

#let 経歴表(..行) = table(
  columns: (左列, 1fr),
  stroke: 細線,
  inset: (x: 0.8em, y: 0.8em),
  table.vline(x: 0, stroke: 太線),
  table.vline(x: 2, stroke: 太線),
  table.hline(y: 0, stroke: 太線),
  ..行.pos().flatten(),
  table.hline(stroke: 太線),
)

#let 勤務先(名称, 区分, 期間) = table.header(
  table.cell(colspan: 2, inset: (x: 0.8em, y: 0.65em), {
    text(font: ゴシック, weight: "bold", 名称)
    h(1em)
    区分
    h(1fr)
    期間
  }),
)

#let 業務(body) = (table.cell(colspan: 2, breakable: false, body),)

#let 案件(期間, 題, body) = (
  table.cell(align: center, inset: (x: 0.4em), breakable: false, {
    set par(justify: false)
    text(size: 9pt, 期間)
  }),
  table.cell(breakable: false, {
    block(below: 0.8em, sticky: true, text(font: ゴシック, weight: "bold", 題))
    body
  }),
)

// ── 表題・氏名・写真 ──────────────────────────────────────────
#let 写真幅 = 3cm
#let 写真高 = 4cm

#grid(
  columns: (1fr, 写真幅),
  column-gutter: 0.5cm,
  {
    set text(size: 小)
    table(
      columns: (5em, 1fr),
      rows: (
        10mm,
        2em,
        3 * name-font-size,
        写真高 - 10mm - 2em - 3 * name-font-size,
      ),
      stroke: none,
      inset: (x: 4pt, y: 3pt),
      table.cell(colspan: 2, inset: (x: 0pt, y: 3pt), grid(
        columns: (1fr, auto),
        text(
          font: ゴシック,
          tracking: 0.5em,
          size: 14pt,
          weight: "bold",
        )[#表題],
        grid.cell(align: bottom + right)[#日付(作成日)現在],
      )),
      table.cell(
        stroke: (top: 太線, left: 太線, right: 細線, bottom: 破線),
        align: center + horizon,
      )[ふりがな],
      table.cell(
        stroke: (top: 太線, right: 太線, bottom: 破線),
        align: center + horizon,
      )[のぐち#h(1em)ひでよ],
      table.cell(
        stroke: (left: 太線, right: 細線, bottom: 細線),
        align: center + horizon,
        kintou(4em, "氏名"),
      ),
      table.cell(
        stroke: (right: 太線, bottom: 細線),
        align: center + horizon,
        text(
          size: name-font-size,
        )[野口#h(1em)英世],
      ),
      table.cell(
        stroke: (left: 太線, right: 細線, bottom: 太線),
        align: center + horizon,
      )[E-mail],
      table.cell(
        stroke: (right: 太線, bottom: 太線),
        align: center + horizon,
        text(
          size: 本文,
          email(
            "noguchi@example.com",
          ),
        ),
      ),
    )
  },
  box(stroke: 破線, width: 写真幅, height: 写真高, clip: true, image(
    "photo.png",
    width: 写真幅,
    height: 写真高,
    fit: "cover",
  )),
)

// ── 本文 ──────────────────────────────────────────────────────
= 職務要約

#文章[
  1897年に医術開業試験に合格し、検疫と防疫の現場を経て、1900年12月からペンシルベニア大学医学部でサイモン・フレクスナー教授の助手を務めています。大学では#強調[蛇毒の血球溶解作用]を研究し、1902年に教授と連名で論文を発表しました。1903年10月からは教授の指示で#強調[コペンハーゲンの国立血清研究所]に留学し、トーバル・マッセン博士のもとで血清学を研究しています。渡米する前は、横浜港の検疫所と清国の牛荘で#強調[ペストの検疫と診療]にあたりました。
]

= 自己PR

#文章[
  私の強みは、経験のない主題でも実験を数多く重ね、結果を論文にまとめるところまでやり遂げることです。

  ペンシルベニア大学では、毒蛇を扱った経験がないまま蛇毒の研究を任されました。血球溶解作用、抗細菌溶解作用、毒性を順に実験で確かめ、1902年に#強調[フレクスナー教授と連名で論文を発表]しました。

  働きながら学ぶことを16歳から続けてきました。会津若松の会陽医院では書生として住み込みで働き、約3年半で医学の基礎を学びました。上京後は高山歯科医学院の学僕として掃除や雑用をしながら勉強し、#強調[医術開業試験の前期と後期に合格]しました。

  語学も仕事に生かしてきました。伝染病研究所では外国図書係として、海外論文の抄録と外国人研究者の通訳を担当しました。1899年に来日したフレクスナー教授を案内し、その縁で翌年に渡米して教授の助手になりました。

  幼いころの火傷で左手が不自由ですが、二度の手術を受け、診察にも実験にも支障はありません。検疫所と国際防疫班でペストの患者を診た経験から、研究の成果を診断と予防に役立てることを目標にしています。
]

= 職務経歴

#経歴表(
  勤務先[会陽医院][書生][1893年3月〜1896年9月],
  業務[
    - 会津若松の医師・渡部鼎先生のもとで、住み込みで働きながら#強調[約3年半]にわたり医学の基礎を学習
    - 細菌学を知ったのもこの時期
  ],
  勤務先[高山歯科医学院][学僕、講師][1896年9月〜1900年12月],
  業務[
    - 血脇守之助先生の計らいで寄宿舎に入り、学僕として掃除や雑用をしながら医術開業試験を受験
    - 1897年から講師を担当。清国から帰国した1900年7月以降も、東京歯科医学院と改称した同院で講師に復帰
  ],
  勤務先[順天堂医院][助手][1897年〜1898年10月],
  業務[
    - 「順天堂医事研究会雑誌」の編集を担当
  ],
  勤務先[伝染病研究所][外国図書係][1898年10月〜1899年5月],
  業務[
    - 北里柴三郎所長のもとで、海外論文の抄録、外国人研究者の通訳、所外との交渉を担当
    - 1899年4月、志賀潔博士の赤痢研究を視察するために来日した#強調[サイモン・フレクスナー博士を案内]
  ],
  勤務先[横浜港 検疫所][検疫官補][1899年5月〜1899年10月],
  業務[
    - 1899年6月、横浜港に入港した亜米利加丸の船内で#強調[ペスト患者を発見・診断]
    #補足(分野: [検疫、ペストの診断])
  ],
  勤務先[国際防疫班（清国・牛荘）][医師][1899年10月〜1900年7月],
  業務[
    - 清国のペスト対策として内務省が伝染病研究所に派遣を要請した国際防疫班に選ばれ、牛荘を中心に診療
    - 半年の任期を終えたあとも、#強調[国際衛生局とロシア衛生隊の要請で残留]
    #補足(分野: [防疫、一般診療])
  ],
  勤務先[ペンシルベニア大学 医学部][助手][1900年12月〜現在],
  案件[1900年12月〜\ 1903年9月][蛇毒の血清学的研究][
    - サイモン・フレクスナー教授のもとで、蛇毒の血球溶解作用、抗細菌溶解作用、毒性を研究
    - 1902年、成果を教授と連名で#強調[「細菌學雜誌」と「順天堂医学」に発表]
    - 蛇毒を長年研究してきた同大学理事サイラス・ミッチェル博士の指導を受け、研究への評価を得る
    #補足(
      分野: [血清学、蛇毒],
      参考: link(
        "https://doi.org/10.14828/jsb1895.1902.193",
      )[蛇毒ノ血球溶解作用抗細菌溶解作用及毒性ニ就キテ],
    )
  ],
  案件[1903年10月〜\ 現在][コペンハーゲン 国立血清研究所への留学][
    - フレクスナー教授の指示でデンマークに留学し、トーバル・マッセン博士のもとで血清学を研究
    - マッセン博士と#強調[連名で複数の論文を執筆]
    #補足(分野: [血清学])
  ],
)

= 論文

#block(sticky: true)[
  蛇毒と血清学の研究を、フレクスナー教授、マッセン博士と連名の論文にまとめています（1904年9月時点）。
]

- *#link("https://doi.org/10.14828/jsb1895.1902.193")[蛇毒ノ血球溶解作用抗細菌溶解作用及毒性ニ就キテ]（1902年）：*サイモン・フレクスナー教授と共著。細菌學雜誌 76号 193〜222頁
- *#link("https://doi.org/10.14789/pjmj.M35.259")[同上（原著）]（1902年）：*順天堂医学 352号 259〜290頁
- *血清学の論文（1903年〜）：*トーバル・マッセン博士と連名で複数を執筆

= スキル・語学

#table(
  columns: (左列, 1fr),
  stroke: 細線,
  inset: (x: 0.8em, y: 0.7em),
  align: (center + horizon, left),
  table.vline(x: 0, stroke: 太線),
  table.vline(x: 2, stroke: 太線),
  table.hline(y: 0, stroke: 太線),
  [研究], [細菌学、血清学。蛇毒の血球溶解作用、抗細菌溶解作用、毒性の実験],
  [臨床], [検疫、ペストの診断、一般診療],
  [編集・文献], [医学雑誌の編集、海外論文の抄録],
  [英語],
  [研究と生活で日常的に使用。伝染病研究所では海外論文の抄録と外国人研究者の通訳を担当。],

  [日本語], [母語],

  table.hline(stroke: 太線),
)

= 学歴・資格

#table(
  columns: (auto, 1fr),
  stroke: 細線,
  inset: (x: 0.8em, y: 0.7em),
  align: (center + horizon, left),
  table.vline(x: 0, stroke: 太線),
  table.vline(x: 2, stroke: 太線),
  table.hline(y: 0, stroke: 太線),
  [1889年4月〜1893年3月],
  [猪苗代高等小学校 卒業 \ 教頭の小林栄先生の援助で進学。体操を除き首席。],

  [1896年9月], [医術開業前期試験 合格],
  [1897年10月],
  [医術開業後期試験 合格、医師免許 取得 \ 済生学舎に通って後期試験に備える。],

  table.hline(stroke: 太線),
)

#if 志望先 != "" [
  = 志望動機

  #志望動機(height: auto, 文章(include "motivation/" + 志望先 + ".ja.typ"))
]
