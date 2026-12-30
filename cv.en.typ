#import "@preview/hadronic-rirekisho:0.1.1": *

#let 明朝 = ("Noto Serif", "Noto Serif CJK JP")
#let ゴシック = ("Noto Sans", "Noto Sans CJK JP")
#let 等幅 = font-mono

#let 小 = system-font-size
#let 本文 = 9.5pt

#let 太線 = 1.5pt
#let 細線 = 0.5pt
#let 破線 = stroke(thickness: 0.5pt, dash: "dashed")

#let 左列 = 9em

#let 作成日 = datetime(year: 1904, month: 9, day: 1)

#let 志望先 = sys.inputs.at("target", default: "")
#let 表題 = if 志望先 != "" {
  "Resume & Statement of Motivation"
} else {
  "Resume"
}

#set document(title: 表題, author: "Hideyo Noguchi", date: 作成日)

#show: 履歴書設定.with(
  lang: "en",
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
#set par(justify: true, leading: 0.6em, spacing: 0.6em)
#set list(marker: [•], indent: 0pt, body-indent: 0.5em)
#show list: set par(justify: false)
#show table: set par(justify: false)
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
#let 日付(d) = d.display("[month repr:long] [day padding:none], [year]")

#let 文章(body) = {
  set par(spacing: 1.05em)
  body
}

#let 志望動機(body) = block(width: 100%, stroke: 太線, inset: 0.8em, 文章(body))

#let 補足(..項目) = {
  let 幅 = 2.8em
  set par(justify: false, hanging-indent: 幅)
  for (見出し, 内容) in 項目.named() {
    block(above: 0.6em, below: 0.6em, {
      box(width: 幅, text(font: ゴシック, size: 小, 見出し))
      内容
    })
  }
}

#let 経歴表(..行) = table(
  columns: (左列, 1fr),
  stroke: 細線,
  inset: (x: 0.8em, y: 0.7em),
  table.vline(x: 0, stroke: 太線),
  table.vline(x: 2, stroke: 太線),
  table.hline(y: 0, stroke: 太線),
  ..行.pos().flatten(),
  table.hline(stroke: 太線),
)

#let 勤務先(名称, 区分, 期間) = table.header(
  table.cell(colspan: 2, inset: (x: 0.8em, y: 0.6em), {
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
    block(below: 0.7em, sticky: true, text(font: ゴシック, weight: "bold", 題))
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
      columns: (6em, 1fr),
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
        text(font: ゴシック, size: 14pt, weight: "bold", 表題),
        grid.cell(align: bottom + right)[As of #日付(作成日)],
      )),
      table.cell(
        stroke: (top: 太線, left: 太線, right: 細線, bottom: 破線),
        align: center + horizon,
      )[Japanese],
      table.cell(
        stroke: (top: 太線, right: 太線, bottom: 破線),
        align: center + horizon,
        text(
          lang: "ja",
        )[野口#h(1em)英世],
      ),
      table.cell(
        stroke: (left: 太線, right: 細線, bottom: 細線),
        align: center + horizon,
      )[Name],
      table.cell(
        stroke: (right: 太線, bottom: 細線),
        align: center + horizon,
        text(
          size: name-font-size,
        )[Hideyo Noguchi],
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
= Summary

#文章[
  I passed Japan's medical licensing examinations in 1897 and worked on plague quarantine and treatment at the port of Yokohama and in Niuzhuang, China. Since December 1900 I have been an assistant to Professor Simon Flexner at the University of Pennsylvania School of Medicine, where I studied the hemolytic action of snake venom and published the results jointly with him in 1902. Since October 1903, at his direction, I have been studying serology under Dr. Thorvald Madsen at the State Serum Institute in Copenhagen.
]

= Strengths

#文章[
  My strength is seeing an unfamiliar subject through to a published paper by running many experiments.

  At the University of Pennsylvania, I was assigned to snake venom research without ever having handled a venomous snake. I worked through the venom's hemolytic action, its anti-bacteriolytic action, and its toxicity experiment by experiment, and published the findings jointly with Professor Flexner in 1902.

  I have been learning while working since I was sixteen. At Kaiyo Clinic in Aizuwakamatsu, I lived in as a student and learned the foundations of medicine in about three and a half years. After moving to Tokyo, I kept studying while cleaning and running errands as a live-in student at Takayama Dental School, and passed both stages of the medical licensing examination.

  I have also put my languages to work. At the Institute for Infectious Diseases, I abstracted foreign papers and interpreted for visiting researchers as the librarian for foreign literature. In 1899 I guided Professor Flexner during his visit to Japan, and through that connection I crossed to the United States the following year and became his assistant.

  My left hand was burned in infancy and remains impaired, but after two operations it hinders neither clinical examination nor laboratory work. Having seen plague patients at the quarantine station and with the international plague-control team, I aim to turn research results into diagnosis and prevention.
]

= Work Experience

#経歴表(
  勤務先[Kaiyo Clinic][Live-in student][Mar 1893 – Sep 1896],
  業務[
    - Lived and worked at the clinic of Dr. Kanae Watanabe in Aizuwakamatsu, learning the foundations of medicine over about three and a half years
    - First came across bacteriology during this period
  ],
  勤務先[Takayama Dental School][Live-in student, then lecturer][Sep 1896 – Dec 1900],
  業務[
    - Taken into the dormitory through the good offices of Dr. Morinosuke Chiwaki; cleaned and ran errands as a live-in student while sitting the medical licensing examinations
    - Lectured from 1897, and returned as a lecturer after coming back from China in July 1900, by which time the school had been renamed Tokyo Dental School
  ],
  勤務先[Juntendo Hospital][Assistant][1897 – Oct 1898],
  業務[
    - Edited the hospital's journal, _Juntendo Iji Kenkyukai Zasshi_
  ],
  勤務先[Institute for Infectious Diseases][Librarian for foreign literature][Oct 1898 – May 1899],
  業務[
    - Under the director, Dr. Shibasaburo Kitasato, abstracted foreign papers, interpreted for visiting researchers, and handled dealings with people outside the institute
    - In April 1899, guided Dr. Simon Flexner, who was visiting Japan to observe Dr. Kiyoshi Shiga's research on dysentery
  ],
  勤務先[Yokohama Port Quarantine Station][Assistant quarantine officer][May 1899 – Oct 1899],
  業務[
    - In June 1899, found and diagnosed a plague patient aboard the _America Maru_ after it entered the port of Yokohama
    #補足(Field: [Quarantine, plague diagnosis])
  ],
  勤務先[International plague-control team (Niuzhuang, China)][Physician][Oct 1899 – Jul 1900],
  業務[
    - Selected for the international team that the Home Ministry asked the Institute for Infectious Diseases to send against the plague in China; treated patients mainly in Niuzhuang
    - Stayed on after the six-month term at the request of the International Sanitary Board and the Russian sanitary corps
    #補足(Field: [Epidemic control, general practice])
  ],
  勤務先[University of Pennsylvania School of Medicine][Assistant][Dec 1900 – Present],
  案件[Dec 1900 –\ Sep 1903][Serological research on snake venom][
    - Under Professor Simon Flexner, studied the hemolytic action, anti-bacteriolytic action, and toxicity of snake venom
    - In 1902, published the results jointly with Professor Flexner in _Saikingaku Zasshi_ and _Juntendo Igaku_
    - Was also guided by Dr. Silas Weir Mitchell, a trustee of the university and a long-time snake venom researcher, who thought well of the work
    #補足(
      Field: [Serology, snake venom],
      Link: link(
        "https://doi.org/10.14828/jsb1895.1902.193",
      )[Paper in Saikingaku Zasshi (in Japanese)],
    )
  ],
  案件[Oct 1903 –\ Present][Study at the State Serum Institute, Copenhagen][
    - Sent to Denmark by Professor Flexner to study serology under Dr. Thorvald Madsen
    - Co-wrote several papers with Dr. Madsen
    #補足(Field: [Serology])
  ],
)

= Publications

#block(sticky: true)[
  My work on snake venom and serology has been written up in papers co-authored with Professor Flexner and Dr. Madsen (as of September 1904).
]

- *#link("https://doi.org/10.14828/jsb1895.1902.193")[On the hemolytic and anti-bacteriolytic actions and the toxicity of snake venom] (1902):* With Simon Flexner. _Saikingaku Zasshi_, no. 76, pp. 193–222. In Japanese
- *#link("https://doi.org/10.14789/pjmj.M35.259")[The same paper, as an original article] (1902):* _Juntendo Igaku_, no. 352, pp. 259–290. In Japanese
- *Papers on serology (1903 onward):* Several, co-written with Dr. Thorvald Madsen

= Skills, Languages, and Education

#table(
  columns: (左列, 1fr),
  stroke: 細線,
  inset: (x: 0.8em, y: 0.6em),
  align: (center + horizon, left),
  table.vline(x: 0, stroke: 太線),
  table.vline(x: 2, stroke: 太線),
  table.hline(y: 0, stroke: 太線),
  [Research],
  [Bacteriology and serology. Experiments on the hemolytic action, anti-bacteriolytic action, and toxicity of snake venom],

  [Clinical work], [Quarantine, plague diagnosis, general practice],
  [Editing], [Editing a medical journal, abstracting foreign papers],
  [English],
  [Used daily in research and everyday life. Abstracted foreign papers and interpreted for visiting researchers at the Institute for Infectious Diseases],

  [Japanese], [Native],
  [License],
  [Physician (medical licensing examination: first stage Sep 1896, second stage Oct 1897)],

  [Education],
  [Inawashiro Higher Elementary School (Apr 1889 – Mar 1893), first in every subject but gymnastics. Saisei Gakusha, a preparatory school for the licensing examination],

  table.hline(stroke: 太線),
)

#if 志望先 != "" [
  = Motivation for Applying

  #志望動機(include "motivation/" + 志望先 + ".en.typ")
]
