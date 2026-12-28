# blood-web-md

Markdown rendering for [Blood-web](https://github.com/anomalyco/blood-web), written in [Blood](https://github.com/anomalyco/blood).

> [!WARNING]
> Experimental, pre-1.0 software. This is an independent project, not maintained by Anomaly.

Uses Blood's official Markdown and syntax packages to render articles as HTML, with footnotes and highlighted code blocks. It came out of the Blood-web rewrite of [raquezha.net](https://raquezha.net/).

## Features

- Footnotes, repeated references, backlinks, and continuation paragraphs.
- Native fenced-code highlighting with a GitHub Light palette and configurable CSS class.
- No Node, npm, browser runtime, or host capabilities required by the renderer.
- Optional compatibility mode for the original site's Markdown markup.

The package returns article HTML; Blood-web handles the page, layout, routing, and publication.

## Usage

The current package namespace is `content_render`.

```blood
let source = "A note[^1].\n\n[^1]: More detail."
let html = content_render.render(source)
```

For Markdown rendering and highlighting separately:

```blood
let html = content_render.render_footnotes(source, md.Options.plain(), false)
let highlighted = content_render.highlight_html(html, "blood-code github-light")
```

Raw HTML is disabled by default. This is not a complete HTML sanitizer, CommonMark/GFM extension suite, or TextMate grammar implementation. Do not use it with untrusted input without a reviewed sanitizer. The explicit site-compatibility flag preserves the original site's heading markers, task-list markup, and unnamed fences. Typography and heading normalization remain in the site.

## Measured parity

Blood 0.0.25, Clang 19.1.7, Linux x86-64, December 28, 2026. Blood-web revision `0cad9e775519704e4b986a0b8c9a15ffa6078bd4`.

| Check | Result |
| --- | ---: |
| Standalone package tests | 5/5 passed |
| Workspace tests (includes package tests) | 353/353 passed |
| Existing site output files | 69/69 byte-identical |
| Future-content checks | 95 fixtures, 162/162 files byte-identical |
| Invalid metadata cases | 11/11 rejected by both builds |

The site builds were compiled independently before and after extraction. The standalone manifest was tested using a local mirror of the exact pinned upstream package sources; that mirror's lockfile is not distributed. The browser tests were not rerun: the refactored build produced identical browser inputs. These results cover the tested corpus, not arbitrary future content.

See [parity-result.json](parity-result.json) for the future-content and negative-case results.

## Layout

- `api.blood`: article rendering entry point
- `footnotes.blood`: Markdown extension
- `code_blocks.blood`: HTML code-block rendering
- `highlight.blood`: supplementary native tokenizers
- `render_tests.blood`: package unit tests

## Build & test

Requires Blood 0.0.25 and Clang 16 or later.

```sh
blood pkg lock
blood check
blood test
bash scripts/test-consumer.sh
```

Use a local dependency while developing. The site-specific integration patch is kept separately from this package; the module-consuming build was verified, but its optional shell wrapper has not yet been run end-to-end.

## Status

Blood packages are distributed through Git tags. For the first published release, install with `blood pkg add github:raquezha/blood-web-md@v0.1.0 --name content_render`. This tag will only be available after its release approval. See the [package guide](https://github.com/anomalyco/blood/blob/v0.0.25/docs/guide/packages.md).

Footnotes are currently outside the official [md package's supported extensions](https://github.com/anomalyco/blood/blob/dev/pkg/md/README.md). The project reuses its renderer and syntax lexer; the local additions are intentionally bounded. Review remaining gaps with upstream before publishing. MIT licensed. The API may change before 1.0. See [CONTRIBUTING.md](CONTRIBUTING.md) for the contribution and release workflow.
