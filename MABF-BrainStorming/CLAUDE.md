# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Typst document repository containing a research paper on **Memory-Augmented Bootstrap Finetuning (MABF)**, a novel technique for fine-tuning large language models with high sample efficiency. The paper is written in Chinese with technical content including mathematical formulas, diagrams, and detailed methodology descriptions.

## Key Commands

### Compile Document
```bash
typst compile MABF.typ
```

This compiles the Typst source file to PDF. The output will be `MABF.pdf`.

### Watch Mode (Auto-compile on Save)
```bash
typst watch MABF.typ
```

Automatically recompiles the document whenever the source file is modified.

### Open PDF
```bash
open MABF.pdf
```

Opens the compiled PDF in the default viewer.

## Document Architecture

### Technical Content Structure

The paper follows an academic structure with the following major sections:

1. **Background Knowledge** (背景知识)
   - LLM fine-tuning overview
   - Few-shot learning (元学习、原型网络、度量学习)
   - Weak supervision and bootstrapping
   - Memory-augmented neural networks

2. **MABF Method** (记忆增强自举微调法)
   - Core concept: Combines prototype memory bank, confidence-guided pseudo-labeling, and joint optimization
   - Three-stage architecture:
     - Stage 1: Prototype memory construction (multi-granularity: token-level, sequence-level, task-level)
     - Stage 2: Confidence-guided pseudo-label generation
     - Stage 3: Joint optimization with memory regularization
   - Parameter-efficient implementation with LoRA integration

3. **Analysis**
   - Advantages vs. disadvantages
   - Comparison with other fine-tuning methods
   - Theoretical analysis (sample complexity, generalization bounds)

4. **Related Work** - Citations to MAML, Prototypical Networks, LoRA, etc.

5. **Implementation Considerations** - Hyperparameters, technical stack, evaluation metrics

6. **Future Directions** - Adaptive memory architecture, multimodal extensions, federated learning, etc.

### Visual Elements

The document contains multiple custom figures using Typst's layout capabilities:
- System architecture diagrams (using `grid`, `rect` layouts)
- Multi-granularity memory hierarchy diagrams
- Confidence-guided filtering mechanism flowcharts
- Iterative training flow diagrams
- LoRA integration architecture
- Sample efficiency comparison curves (simulated using `line` and `place` positioning)
- Comparison tables

These are implemented using Typst's native drawing primitives rather than external images.

### Mathematical Notation

The document uses extensive mathematical formulas:
- Prototype network equations (原型表示)
- Attention mechanisms
- Loss functions (supervised, pseudo-label, memory regularization)
- Confidence scoring formulas
- Theoretical bounds (sample complexity, PAC bounds)

## Typst-Specific Patterns

### Document Setup
- Font: Songti SC (宋体) for Chinese text
- Math equation numbering: `(1)` format
- Section numbering: `1.1` hierarchical style
- Custom paragraph styling with first-line indentation (2em)

### Custom Components
- Colored boxes with `rect()` for abstracts and figures
- Multi-column `grid()` layouts for architectural diagrams
- `table()` for comparison matrices
- Manual curve plotting using `place()` and `line()` primitives

### Color Scheme
The document uses a consistent color palette:
- Blue shades (`#E3F2FD`, `#2196F3`) for stages/processes
- Green shades (`#C8E6C9`, `#4CAF50`) for positive/accepted elements
- Red shades (`#FFCDD2`, `#F44336`) for negative/rejected elements
- Orange (`#FF9800`, `#FFE0B2`) for highlights and LoRA modules
- Gray for neutral elements

## Content Editing Guidelines

When editing MABF.typ:

1. **Mathematical formulas** use `$...$` for inline and `$ ... $` on separate lines for display mode
2. **Chinese punctuation** is used throughout (。、，：；etc.)
3. **Section headers** use `=` for level 1, `==` for level 2, `===` for level 3
4. **Lists** use `+` for numbered lists and `-` for bulleted lists
5. **Code blocks** use triple backticks with language identifier
6. **Figures** are wrapped in `#figure(caption: [...], ...)` blocks

## Development Workflow

Typical workflow when working on the document:

1. Edit MABF.typ to modify content
2. Compile with `typst compile MABF.typ` to generate PDF
3. Review PDF output with `open MABF.pdf`
4. Iterate as needed

For active editing sessions, use watch mode to automatically see changes:
```bash
typst watch MABF.typ
```
