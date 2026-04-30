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

#let with-index-tab-box2(
  index,
  tab,
  col,
  tab2,
  col2,
  index-ratio: 15%,
  col-hcoef: .95pt,
  tab-height: 24pt,
  styles: default-styles,
  info: default-info.global,
) = {
  let b-h1 = _content-height(col, coef: 1)
  let b-h2 = _content-height(col2, coef: 1)
  let b-h = calc.max(b-h1, b-h2) * col-hcoef

  block(
    align(
      horizon,
      grid(
        columns: (index-ratio, (100% - index-ratio) / 2, (100% - index-ratio) / 2),
        _index-cell(index, b-h + tab-height, rowspan: 2, styles: styles, info: info),
        _tab-cell(tab, tab-height, styles: styles, info: info),
        _tab-cell(tab2, tab-height, styles: styles, info: info),
        _body-cell(col, b-h, styles: styles, info: info),
        _body-cell(col2, b-h, styles: styles, info: info),
      ),
    ),
  )
}

#let with-index-tab-box(
  index,
  tab,
  col,
  index-ratio: 15%,
  col-hcoef: .95pt,
  tab-height: 24pt,
  styles: default-styles,
  info: default-info.global,
) = {
  let b-h = _content-height(col, coef: col-hcoef)

  block(
    align(
      horizon,
      grid(
        columns: (index-ratio, (100% - index-ratio)),
        _index-cell(index, b-h + tab-height, rowspan: 2, styles: styles, info: info),
        _tab-cell(tab, tab-height, styles: styles, info: info),
        _body-cell(col, b-h, styles: styles, info: info),
      ),
    ),
  )
}

#let with-index-box2(
  index,
  col,
  index2,
  col2,
  index-ratio: 15%,
  col-hcoef: 1.05pt,
  styles: default-styles,
  info: default-info.global,
) = {
  let b-h1 = _content-height(col, coef: 1)
  let b-h2 = _content-height(col2, coef: 1)
  let b-h = calc.max(b-h1, b-h2) * col-hcoef

  block(
    align(
      horizon,
      grid(
        columns: (index-ratio, (100% - index-ratio) / 2, index-ratio * .7, (100% - index-ratio) / 2 - index-ratio * .7),
        _index-cell(index, b-h, styles: styles, info: info),
        _body-cell(col, b-h, styles: styles, info: info),
        _index-cell(index2, b-h, styles: styles, info: info),
        _body-cell(col2, b-h, styles: styles, info: info),
      ),
    ),
  )
}

#let with-index-box(
  index,
  col,
  index-ratio: 15%,
  col-hcoef: .95pt,
  styles: default-styles,
  info: default-info.global,
) = {
  let b-h = _content-height(col, coef: col-hcoef)

  block(
    align(
      horizon,
      grid(
        columns: (index-ratio, (100% - index-ratio)),
        _index-cell(index, b-h, styles: styles, info: info),
        _body-cell(col, b-h, styles: styles, info: info),
      ),
    ),
  )
}

#let with-index-tab4-box(
  index,
  tab,
  tab2,
  tab3,
  tab4,
  index-ratio: 15%,
  tab-height: 24pt,
  styles: default-styles,
  info: default-info.global,
) = {
  block(
    align(
      center,
      grid(
        columns: (
          index-ratio,
          (100% - index-ratio) / 2,
          index-ratio * .7,
          ((100% - index-ratio) / 2 - index-ratio * .7) * .4,
          ((100% - index-ratio) / 2 - index-ratio * .7) * .6,
        ),
        _index-cell([*#index*], tab-height, styles: styles, info: info),
        _body-cell([*#tab*], tab-height, styles: styles, info: info),
        _index-cell([*#tab2*], tab-height, styles: styles, info: info),
        _body-cell([*#tab3*], tab-height, styles: styles, info: info),
        _body-cell([*#tab4*], tab-height, styles: styles, info: info),
      ),
    ),
  )
}

#let with-index-mat32-box(
  index,
  body,
  index21,
  index31,
  col21,
  index22,
  index32,
  col22,
  index-ratio: 15%,
  col-hcoefs: (0.8pt, .75pt),
  styles: default-styles,
  info: default-info.global,
) = {
  let b-h1 = _content-height(body, coef: 1)
  let b-h21 = _content-height(col21, coef: 1)
  let b-h22 = _content-height(col22, coef: 1)

  let (col-hcoef, col-hcoef2) = col-hcoefs
  let b-h = calc.max(b-h1 * col-hcoef, (b-h21 + b-h22) * col-hcoef2)

  block(
    grid(
      columns: (
        index-ratio,
        (100% - index-ratio) / 2,
        index-ratio * .7,
        ((100% - index-ratio) / 2 - index-ratio * .7) * .4,
        ((100% - index-ratio) / 2 - index-ratio * .7) * .6,
      ),
      _index-cell(index, b-h, rowspan: 2, styles: styles, info: info),
      _body-cell(body, b-h, rowspan: 2, styles: styles, info: info),
      _index-cell(index21, b-h / 2, styles: styles, info: info),
      _index-cell(index31, b-h / 2, styles: styles, info: info),
      _body-cell(col21, b-h / 2, styles: styles, info: info),
      _index-cell(index22, b-h / 2, styles: styles, info: info),
      _index-cell(index32, b-h / 2, styles: styles, info: info),
      _body-cell(col22, b-h / 2, styles: styles, info: info),
    ),
  )
}

#let with-mat31-box(
  body,
  index,
  row,
  index2,
  row2,
  index3,
  row3,
  index-ratio: 50%,
  col-hcoefs: (0.35pt, 1.05pt),
  styles: default-styles,
  info: default-info.global,
) = {
  let b-h1 = row.at("text").len()
  let b-h2 = row2.at("text").len()
  let b-h3 = row3.at("text").len()

  let (col-hcoef, col-hcoef2) = col-hcoefs
  let b-h = calc.max(b-h1 * col-hcoef, (b-h1 + b-h2 + b-h3) * col-hcoef2)

  block(
    align(
      horizon,
      grid(
        columns: (index-ratio, (100% - index-ratio) / 3, (100% - index-ratio) / 3 * 2),
        _body-cell(body, b-h, rowspan: 3, styles: styles, info: info),
        _index-cell(index, b-h / 2, styles: styles, info: info),
        _body-cell(row, b-h / 2, styles: styles, info: info),
        _index-cell(index2, b-h / 4, styles: styles, info: info),
        _body-cell(row2, b-h / 4, styles: styles, info: info),
        _index-cell(index3, b-h / 4, styles: styles, info: info),
        _body-cell(row3, b-h / 4, styles: styles, info: info),
      ),
    ),
  )
}
