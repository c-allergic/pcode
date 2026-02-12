#set document(title: "How to Read a Paper (and What You Should Walk Away With)")
#set page(margin: (x: 1.2in, y: 1in))
#set text(font: "New Computer Modern", size: 11pt)
#set heading(numbering: none)
#set par(justify: true, leading: 0.7em)
#show link: underline

#align(center)[
  #text(size: 22pt, weight: "bold")[How to Read a Paper]
  #v(0.2em)
  #text(size: 14pt, fill: rgb("#555"))[And What You Should Walk Away With]
  #v(0.8em)
  #text(size: 10pt, fill: rgb("#888"))[A mini survey of advice from the field's most influential researchers]
  #v(0.3em)
  #text(size: 10pt, fill: rgb("#888"))[~5 min read]
]

#v(1em)

#line(length: 100%, stroke: 0.5pt + rgb("#ccc"))

#v(0.5em)

= The Problem

You just opened a new arXiv PDF. It's 12 pages of dense math, ablation tables, and architecture diagrams. You skim the abstract, nod along, close the tab, and forget it by Thursday.

Sound familiar? You're not alone. Sebastian Raschka, who moderated the arXiv ML category from 2018--2021, notes that 100--300 new ML manuscripts land _daily_. The problem is not finding papers --- it's reading them in a way that actually sticks.

So what do the best researchers in the field actually do? And is "getting the idea" enough?

#v(0.5em)

= No, Just Understanding the Idea Is Not Enough

Let's get this out of the way early. Every researcher I surveyed agrees: passive comprehension is the _lowest_ tier of paper reading. Here's what they think you should actually be extracting:

#v(0.3em)

#let tier-box(title, desc, col) = box(
  width: 100%,
  inset: (x: 12pt, y: 10pt),
  radius: 4pt,
  fill: col,
  stroke: 0.5pt + rgb("#bbb"),
)[
  #text(weight: "bold")[#title] #h(1fr) \
  #text(size: 10pt)[#desc]
]

#tier-box(
  "Level 1 --- The Idea",
  "What did they do? What's the one-sentence contribution? (Necessary but not sufficient.)",
  rgb("#f0f0f0")
)
#v(4pt)
#tier-box(
  "Level 2 --- The Mechanism",
  "How does it work? Can you re-derive the key equations? Reimplement the core algorithm?",
  rgb("#e6eef8")
)
#v(4pt)
#tier-box(
  "Level 3 --- The Context",
  "Where does this sit in the literature? What does it improve on? What are its real limitations?",
  rgb("#dce8d4")
)
#v(4pt)
#tier-box(
  "Level 4 --- The Seed",
  "What research questions does this open? What would you do differently? What's the next paper?",
  rgb("#f5e6cc")
)

#v(0.6em)

Andrew Ng puts it concretely: after reading, you should be able to answer four questions --- _(1)_ what did the authors try to accomplish, _(2)_ what were the key elements of their approach, _(3)_ what can you personally use, and _(4)_ what references should you follow next.

Andrej Karpathy goes further in a different direction:

#block(
  inset: (left: 16pt, y: 6pt),
  stroke: (left: 2pt + rgb("#999")),
)[
  _"Personally, I do not trust paper results at all. I tend to read papers for inspiration."_
  #h(1fr) --- Andrej Karpathy
]

#v(0.3em)

This is Level 4 thinking. You're not absorbing facts; you're _mining_ the paper for ideas that could feed your own work.

#v(0.5em)

= The Multi-Pass Pipeline

Almost every researcher recommends a multi-pass strategy. You never read a paper linearly from start to finish. Here's the consensus, synthesized from Ng (Stanford CS230), Keshav's classic "How to Read a Paper," and the NVIDIA pragmatic guide:

#v(0.3em)

// Pipeline diagram
#let pass-block(num, title, time, items) = box(
  width: 100%,
  inset: (x: 14pt, y: 10pt),
  radius: 6pt,
  fill: rgb("#f7f7fb"),
  stroke: 0.8pt + rgb("#aab"),
)[
  #grid(
    columns: (auto, 1fr, auto),
    align: (left + horizon, left + horizon, right + horizon),
    text(size: 18pt, weight: "bold", fill: rgb("#5566aa"))[#num],
    h(8pt) + text(weight: "bold", size: 12pt)[#title],
    text(size: 9pt, fill: rgb("#888"))[#time],
  )
  #text(size: 10pt)[#items]
]

#pass-block("1", "Bird's Eye", "5--10 min")[
  Title, abstract, figures only. In deep learning, figures carry more signal than text (Ng). \
  *Goal:* Decide if this paper is worth your time. Get the five Cs: _Category, Context, Correctness, Contributions, Clarity._
]
#align(center)[ #text(fill: rgb("#999"), size: 14pt)[#sym.arrow.b]]
#pass-block("2", "Structural Read", "30--60 min")[
  Introduction + conclusion + all figures + skim the rest. Skip math. Mark unknown references. \
  *Goal:* Grasp the full argument. Ng notes you can often skip Related Work on this pass.
]
#align(center)[ #text(fill: rgb("#999"), size: 14pt)[#sym.arrow.b]]
#pass-block("3", "Deep Reconstruction", "1--5 hours")[
  Re-derive the math. Challenge every assumption. Try to _virtually re-create_ the paper (Keshav). \
  *Goal:* Know the paper well enough to reconstruct it from memory and identify hidden weaknesses.
]
#align(center)[#text(fill: rgb("#999"), size: 14pt)[#sym.arrow.b]]
#pass-block("4", "Implementation", "days")[
  Reimplement the algorithm from scratch. Compare your results. \
  *Goal:* True mastery. Ng: _"Re-derive the math from scratch --- this is how you learn to derive new algorithms."_
]

#v(0.8em)

Most papers deserve only Pass 1. Some earn Pass 2. A handful per year deserve Pass 3--4.

Jeff Dean offers a complementary perspective: _"You'd be much better served to take the time to read 100 abstracts of 100 different papers... Having those 100 pieces of information is how you really start to connect the dots across fields."_

The pattern is clear --- *breadth at the top, depth where it matters.*

#v(0.5em)

= What the Field's Sharpest Minds Actually Say

Here's a curated collection of the most actionable advice:

#v(0.3em)

#let quote-card(name, role, quote) = box(
  width: 100%,
  inset: (x: 14pt, y: 10pt),
  radius: 4pt,
  fill: rgb("#fafafa"),
  stroke: 0.5pt + rgb("#ddd"),
)[
  #grid(
    columns: (auto, 1fr),
    gutter: 10pt,
    text(weight: "bold", size: 10pt)[#name] + text(size: 9pt, fill: rgb("#777"))[ #role],
    [],
  )
  #v(2pt)
  #text(size: 10pt, style: "italic")[#quote]
]

#quote-card("Ilya Sutskever", "| Co-founder, OpenAI")[
  Gave John Carmack a list of ~30 papers and said: "If you really learn all of these, you'll know 90% of what matters today." --- A carefully chosen small set beats an endless reading list.
]
#v(4pt)
#quote-card("Sasha Rush", "| Professor, Cornell")[
  "Every paper has an incentive to convince you that each thing they did is somehow new, whereas in practice there just are not that many major ideas. A good exercise is to be actively skeptical."
]
#v(4pt)
#quote-card("Jason Wei", "| Google DeepMind")[
  Decomposes research skill into four learnable parts: (1) idea selection, (2) experiment design, (3) writing, (4) maximizing impact. Paper reading is how you build "research taste" for all four.
]
#v(4pt)
#quote-card("Yoshua Bengio", "| Mila, Turing Award")[
  Describes his own formation: reading broadly across areas, then zooming into neural networks after encountering Hinton and Rumelhart's work. Breadth first, depth second.
]
#v(4pt)
#quote-card("Chris Olah", "| Anthropic")[
  "I want to understand things clearly and explain them well." His blog posts and the Distill journal prove that the best test of understanding is whether you can explain it to someone else.
]

#v(0.8em)

= The Skills to Cultivate

Reading papers is not one skill --- it's a bundle. Here's what separates a passive reader from someone building real research capability:

#v(0.3em)

#let skill-row(skill, desc) = grid(
  columns: (auto,auto, 1fr),
  gutter: 6pt,
  align: left + horizon,
  text(weight: "bold", size: 10.5pt)[- #skill],
  text(size: 10pt)[#desc],
)

#box(
  width: 100%,
  inset: 14pt,
  radius: 6pt,
  fill: rgb("#f5f5f5"),
  stroke: 0.5pt + rgb("#ccc"),
)[
  #skill-row("Critical evaluation")[
    Can you spot weak baselines, cherry-picked results, missing ablations?
  ]
  #v(6pt)
  #skill-row("Contextualization")[
    Where does this sit relative to 5 other papers on the same topic?
  ]
  #v(6pt)
  #skill-row("Reproduction")[
    Can you reimplement from the paper alone? What details are missing?
  ]
  #v(6pt)
  #skill-row("Math fluency")[
    Can you re-derive the key result? Modify one assumption and see what changes?
  ]
  #v(6pt)
  #skill-row("Idea extraction")[
    What open questions remain? What would _you_ try next?
  ]
  #v(6pt)
  #skill-row("Communication")[
    Can you explain this paper in 2 minutes to someone outside the subfield?
  ]
]

#v(0.8em)

= A Practical Workflow

Putting it all together, here's a weekly routine drawn from the collective wisdom:

#v(0.3em)

#box(
  width: 100%,
  inset: 14pt,
  radius: 6pt,
  stroke: 1pt + rgb("#5566aa"),
)[
  #text(weight: "bold", size: 11pt, fill: rgb("#5566aa"))[The "Two Papers a Week" Protocol (after Andrew Ng)]

  #v(6pt)

  #grid(
    columns: (auto, 1fr),
    gutter: (8pt, 6pt),
    text(weight: "bold")[Mon--Tue:],
    [Scan 20--30 new titles/abstracts (Raschka's funnel). Star 2--3.],
    text(weight: "bold")[Wed:],
    [Pass 1--2 on your starred papers. Pick 1--2 to go deeper.],
    text(weight: "bold")[Thu--Fri:],
    [Pass 3 on one paper. Re-derive key math. Write a one-paragraph summary in your own words.],
    text(weight: "bold")[Weekend:],
    [(Optional) Reimplement something small. Or rest --- consistency beats intensity.],
  )

  #v(6pt)
  #text(size: 10pt, fill: rgb("#666"))[After one year: ~100 papers read, ~10 deeply understood, a personal knowledge graph that compounds.]
]

#v(0.8em)

= The Takeaway

"Understanding the idea" is where paper reading _begins_, not where it ends. The researchers who shape the field don't just read for comprehension --- they read for _ammunition_: ideas to combine, assumptions to challenge, gaps to fill.

Karpathy reads for inspiration. Dean reads for breadth. Ng reads for transferable technique. Sutskever reads for deep foundations. Rush reads with active skepticism. Olah reads to explain.

They all read differently, but none of them stop at "I get it."

#v(1.2em)
#line(length: 100%, stroke: 0.5pt + rgb("#ccc"))
#v(0.3em)

#text(size: 9pt, fill: rgb("#999"))[
  *Sources:* Andrew Ng, CS230 Lecture 8 (Stanford, 2018). S. Keshav, "How to Read a Paper" (ACM SIGCOMM, 2007). Karpathy, Twitter (2017) and Arxiv Sanity. Jeff Dean, GCP Podcast Ep. 146. Sutskever's reading list via Carmack. Jason Wei, jasonwei.net. Sasha Rush interview with Sayak Paul. Yoshua Bengio, NeurIPS 2022 New in ML talk. Chris Olah, colah.github.io. Sebastian Raschka, sebastianraschka.com. NVIDIA Technical Blog, "How to Read Research Papers" (2023).
]
