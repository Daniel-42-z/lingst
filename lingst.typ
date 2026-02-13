#import "@preview/cetz:0.4.2"

#let kiwi = rgb("8ee53f")
#let magenta = rgb("ff00ff")
#let mint = rgb("40ffbf")
#let brown = rgb("63452C")
#let cream = rgb("fffdd0")

#let Ht = (
  low: 0,
  mid: 1,
  high: 2
)

#let lingo-puzzle(unit-length: 3cm, text-size: 10pt, fonts: ("Noto Sans"), style: (
  thickness: 0.07,
  outline-thickness: 3pt,
  big-text-size: 40pt
), args) = {
  set text(size: text-size, fill: white, font: fonts)
  cetz.canvas(length: unit-length, {
    import cetz.draw: *
    for arg in args {
      arg(style)
    }
  })
}

#let color-base(panel-color) = (width, height) => cetz.draw.rect((0, 0), (width, height), fill: panel-color)

#let checkboard-base(color1, color2) = (width, height) => {
  import cetz.draw: *
  rect((0, 0), (width / 2, height / 2), fill: color1)
  rect((width / 2, height / 2), (width, height), fill: color1)
  rect((width / 2, 0), (width, height / 2), fill: color2)
  rect((0, height / 2), (width / 2, height), fill: color2)
}

#let lingo-panel(coords, panel-base, panel-text, width: 1, height: 1) = (style) => {
  let thickness = style.thickness
  import cetz.draw: *
  group({
    set-origin(coords)
    if type(panel-base) == color {
      color-base(panel-base)(width, height)
    } else {
      panel-base(width, height)
    }
    if panel-text != none {
      let text-coords = ((thickness, thickness), (width - thickness, height - thickness))
      rect(..text-coords, fill: gray.darken(75%))
      content(..text-coords, align(center+horizon, upper(panel-text)))
    }
  })
}

#let format-question(question, answer-length) = if answer-length == none { upper(question) } else {[
  #question\

  #answer-length.map(x => {
    if x <= 15 { x * "-" } else { "(" + str(x) + ")" }
  }).join(" ")
]}

#let stack-puzzle(coords, panels, answer-length) = (style) => {
  import cetz.draw: *
  group({
    set-origin(coords)
    rect((0, 0), (1, 3), stroke: black + style.outline-thickness)
    let panel-heights = panels.map(panel => panel.height)
    let panel-show-ans = if Ht.mid in panel-heights { (false, true, false) } else if Ht.high in panel-heights { (false, false, true) } else { (true, false, false) }
    for panel in panels {
      lingo-panel(
        (0, panel.height),
        panel.base,
        if panel-show-ans.at(panel.height) { format-question(panel.question, answer-length) } else { panel.question }
      )(style)
    }
  })
}

#let pipe-puzzle(coords, panels, question, answer-length) = (style) => {
  import cetz.draw: *
  group({
    set-origin(coords)

    let layout = (panels.at(0),)
    for i in range(1, panels.len()) {
      let previous-height = panels.at(i - 1).height
      let current-height = panels.at(i).height
      if previous-height != current-height {
        layout.push(if panels.at(i - 1).at("valid", default: true) { 0 } else { 1 }) // 0 represents empty column, 1 represents exclamation column
      }
      layout.push(panels.at(i))
    }
    if 0 not in layout and 1 not in layout { layout.push(0) }
    for i in range(1, layout.len()) {
      let current-panel = layout.at(i)
      if current-panel in (0, 1) {
        rect((i, 0), (i + 1, 3), stroke: black + style.outline-thickness)
        if current-panel == 1 { content((i + 0.5, 1.5), text(size: style.big-text-size, fill: black)[!!!]) }
      }
    }

    lingo-panel((0, panels.at(0).height), panels.at(0).base, format-question(question, answer-length))(style)

    for i in range(1, layout.len()) {
      let current-panel = layout.at(i)
      if current-panel not in (0, 1) {
        lingo-panel((i, current-panel.height), current-panel.base, none)(style)
        if layout.at(i - 1) not in (0, 1) and not layout.at(i - 1).at("valid", default: true) {
          content((i, current-panel.height + 0.5), text(size: style.big-text-size, stroke: 1pt + black)[!!!])
        }
      }
    }
  })
}
