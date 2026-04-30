#import "core.typ": *

#let title-box(
  body,
  size: 20pt,
  inset: 12pt,
  styles: default-styles,
  info: default-info.global,
) = _text-block(
  body,
  center + horizon,
  "title",
  size: size,
  inset: inset,
  stroke: none,
  styles: styles,
  info: info,
)

#let tab-box(
  body,
  height: auto,
  inset: 8pt,
  styles: default-styles,
  info: default-info.global,
) = _text-block(
  body,
  center + horizon,
  "tab",
  height: height,
  inset: inset,
  styles: styles,
  info: info,
)

#let body-box(
  body,
  height: auto,
  inset: 8pt,
  styles: default-styles,
  info: default-info.global,
) = _text-block(
  body,
  horizon,
  "tab",
  height: height,
  inset: inset,
  styles: styles,
  info: info,
)

#let index-box(
  body,
  height: auto,
  inset: 8pt,
  styles: default-styles,
  info: default-info.global,
) = _text-block(
  body,
  center + horizon,
  "tab",
  height: height,
  inset: inset,
  styles: styles,
  info: info,
)

#let _index-cell(body, height, rowspan: none, styles: default-styles, info: default-info.global) = (
  _grid-cell(
    index-box(height: height, styles: styles, info: info)[#body],
    rowspan: rowspan,
  )
)

#let _tab-cell(body, height, rowspan: none, styles: default-styles, info: default-info.global) = (
  _grid-cell(
    tab-box(height: height, styles: styles, info: info)[#body],
    rowspan: rowspan,
  )
)

#let _body-cell(body, height, rowspan: none, styles: default-styles, info: default-info.global) = (
  _grid-cell(
    body-box(height: height, styles: styles, info: info)[#body],
    rowspan: rowspan,
  )
)
