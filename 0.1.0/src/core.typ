#import "deps.typ": *

#let border = stroke(.5pt)

#let _font(styles, info, key) = styles.fonts.at(info.lang).at(key)

#let _text-block(
  body,
  aligner,
  font-key,
  size: none,
  height: auto,
  inset: 8pt,
  stroke: border,
  styles: default-styles,
  info: default-info.global,
) = {
  let text-body = if size == none {
    text(body, font: _font(styles, info, font-key))
  } else {
    text(body, size: size, font: _font(styles, info, font-key))
  }

  block(
    align(aligner, text-body),
    stroke: stroke,
    inset: inset,
    height: height,
    width: 100%,
  )
}

#let _grid-cell(body, rowspan: none) = {
  if rowspan == none {
    body
  } else {
    grid.cell(body, rowspan: rowspan)
  }
}

#let _content-height(body, coef: 1pt) = {
  let children = body.fields().at("children", default: none)
  let count = if children == none { 1 } else { children.len() }
  count * 10 * coef
}
