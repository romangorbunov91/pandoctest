#import "@preview/drafting:0.2.2": margin-note, set-margin-note-defaults

#set par(first-line-indent: (amount: 1.25cm, all: true), spacing: 0.65em, justify: true)
#set block(spacing: 1.2em)
#set highlight(fill: rgb("#fff3a6"))
#set-margin-note-defaults(hidden: true)   // release: reviewer notes invisible
// Version stamp — CI passes it via --input; local builds show "draft"
#let version = sys.inputs.at("version", default: "draft")
#set page(footer: context [
  #set text(size: 9pt, fill: gray)
  #version #h(1fr) #counter(page).display("1 / 1", both: true)
])