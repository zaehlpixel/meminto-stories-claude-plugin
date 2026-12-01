# Release tooling

Not part of the plugin ZIP: the archive command below leaves out `release`.
Do not add `.gitattributes` export rules: the Claude directory scanner refuses
any commit that has one.

## ChatGPT plugin ZIP

OpenAI reads the listing (subtitle, long description, category, URLs, icon,
release notes) from `.codex-plugin/plugin.json`. Bump `version` there and in
`.claude-plugin/plugin.json` together, update `release_notes`, and keep other
assistants' names out of both descriptions (OpenAI flags them). Subtitle and
display name: at most 30 characters.

    git archive --format=zip --prefix=meminto-stories/ -o meminto-stories-X.Y.Z.zip HEAD \
      -- . ':(exclude)release'

Upload it at platform.openai.com/plugins → "Upload new or existing plugin".

## Short link memin.to/chatgpt

ChatGPT gives every published plugin version a new URL; we link to
`https://memin.to/chatgpt` instead. The URL file and the workflow that updates
the short link live in the website repo `meminto_website_2026` under
`ops/chatgpt-shortlink/`. They must not come back here: the Claude plugin
directory refuses this repository while any file reads a secret, and it accepts
only Markdown, text, JSON, YAML and images.
