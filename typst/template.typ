#let resume(
  name: "",
  contacts: (),
  font: ("New Computer Modern", "Apple SD Gothic Neo"),
  body,
) = {
  set page(
    paper: "us-letter",
    margin: (x: 0.5in, y: 0.5in),
  )
  set text(
    font: font,
    size: 10.5pt,
    fill: rgb("#000000"),
  )
  set par(justify: false, leading: 0.8em, spacing: 0.85em)
  set list(
    indent: 0.25in,
    body-indent: 0.45em,
    spacing: 0.75em,
  )

  show link: underline
  show list: set text(size: 9.5pt)

  show heading.where(level: 1): it => {
    block(above: 16pt, below: 8pt, sticky: true)[
      #stack(
        dir: ttb,
        spacing: 3pt,
        text(size: 12pt, weight: "regular")[#smallcaps(it.body)],
        line(length: 100%, stroke: 0.4pt + black),
      )
    ]
  }

  align(center)[
    #stack(
      dir: ttb,
      spacing: 6pt,
      text(size: 22pt, weight: "bold")[#smallcaps(name)],
      text(size: 9.5pt)[
        #contacts.join([ #h(3pt) | #h(3pt) ])
      ],
    )
  ]
  v(6pt, weak: true)

  body
}

#let resume-subheading(title, location, subtitle, period) = {
  block(breakable: false, above: 11pt, below: 6pt)[
    #pad(left: 0.12in)[
      #grid(
        columns: (1fr, auto),
        align: (left, right),
        column-gutter: 8pt,
        row-gutter: 4.5pt,
        [*#title*], [#location],
        [_#text(size: 9.5pt)[#subtitle]_], [_#text(size: 9.5pt)[#period]_],
      )
    ]
  ]
}

#let resume-sub-subheading(subtitle, period) = {
  block(breakable: false, above: 4pt, below: 6pt)[
    #pad(left: 0.12in)[
      #grid(
        columns: (1fr, auto),
        align: (left, right),
        column-gutter: 8pt,
        [_#text(size: 9.5pt)[#subtitle]_], [_#text(size: 9.5pt)[#period]_],
      )
    ]
  ]
}

#let project-heading(title, period) = {
  block(breakable: false, above: 11pt, below: 6pt)[
    #pad(left: 0.12in)[
      #grid(
        columns: (1fr, auto),
        align: (left, right),
        column-gutter: 8pt,
        [#text(size: 9.5pt)[#title]], [#text(size: 9.5pt)[#period]],
      )
    ]
  ]
}

#let resume-skills(body) = {
  pad(left: 0.12in)[
    #text(size: 9.5pt)[#body]
  ]
}
