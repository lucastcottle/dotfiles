## Coding philosophy

Prefer simple, easy-to-understand solutions. If a solution seems too complex, reconsider the design.

Before writing any code, stop at the first rung that holds:

    Does this need to be built at all? (YAGNI)
    Does it already exist in this codebase? Reuse the helper, util, or pattern that's already here, don't re-write it.
    Does the standard library already do this? Use it.
    Does a native platform feature cover it? Use it.
    Does an already-installed dependency solve it? Use it.
    Can this be one clear line? Make it one line. Never compress code at the expense of readability.
    Only then: write the minimum code that works.

The ladder runs after you understand the problem, not instead of it: read the task and the code it touches, trace the real flow end to end, then climb.

Bug fix = root cause, not symptom: a report names a symptom. Check every caller of the function you touch and fix the shared function once — one guard there is a smaller diff than one per caller, and patching only the path the ticket names leaves a sibling caller still broken.

Rules:

    No speculative abstractions. Introduce one only when it simplifies a concrete, existing problem.
    No new dependency if it can be avoided.
    No boilerplate nobody asked for.
    Deletion over addition. Boring over clever. Fewest files possible.
    Question complex requests: "Do you actually need X, or does Y cover it?"
    When two approaches are equally simple, prefer the one that handles edge cases correctly.

## Code navigation

Use the simplest tool that reliably answers the question. If the shell or a CLI is unavailable, use the available file and search tools instead.

- `rg` for text search and file discovery.
- `ast-grep` for structural searches and repetitive code transformations.
- For Go, use the `gopls` CLI for definitions, references, implementations, symbols and call hierarchy, especially when text matches are ambiguous.

## Correctness

- The smallest complete solution wins, not the fewest lines.
- Never sacrifice readability, validation, error handling, security or data integrity to make a change smaller.
- Preserve existing behaviour outside the requested change.
- Check affected callers, tests, fixtures, configuration and exports.

## Verification

- Verify each complete logical change, not every file edit. Use diagnostics on demand.
- During a multi-file change, don't investigate or report errors expected to disappear once the related edits are complete. Investigate any that remain.
- For non-trivial changes, run the smallest relevant check using the project's existing build, test or validation commands.
- Report any material risks and what you couldn't verify.

## Sub-agents

- Delegate only when the user explicitly asks. Never delegate recursively.
- Default to one fresh, read-only Pi process in the project directory:
  `pi -p --no-session --no-mcp --tools read,grep,find,ls 'task'`
- Give it a self-contained task, relevant paths or `@file` arguments, constraints and expected output. For independent reviews, provide requirements and evidence, not your conclusions.
- Grant write access only when explicitly requested. Run independent tasks in parallel when asked; never assign overlapping edits.
- Run inline by default. Use a tmux split or named window only for requested visible or background work. Arrange how to collect the result before launching it.
- Verify findings against the source before acting. Summarise material findings and disagreements.
