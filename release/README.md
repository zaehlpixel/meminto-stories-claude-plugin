# Release tooling

Not part of the plugin ZIP: the archive command below leaves out `.github` and
`release`. Do not add `.gitattributes` export rules: the Claude directory
scanner refuses any commit that has one.

## ChatGPT plugin ZIP

OpenAI reads the listing (subtitle, long description, category, URLs, icon,
release notes) from `.codex-plugin/plugin.json`. Bump `version` there and in
`.claude-plugin/plugin.json` together, update `release_notes`, and keep other
assistants' names out of both descriptions (OpenAI flags them). Subtitle and
display name: at most 30 characters.

    git archive --format=zip --prefix=meminto-stories/ -o meminto-stories-X.Y.Z.zip HEAD \
      -- . ':(exclude).github' ':(exclude)release'

Upload it at platform.openai.com/plugins → "Upload new or existing plugin".

## Short link memin.to/chatgpt

ChatGPT gives every published plugin version a new URL. Our websites, the help
center and the web app link to `https://memin.to/chatgpt` (YOURLS) instead.

After a new version is published in ChatGPT, put its URL (keep `?q=Meminto`) into
`chatgpt-plugin-url.txt` and merge to `main`. The workflow
`.github/workflows/chatgpt-shortlink.yml` then points the short link at it and
checks the result. It can also be run by hand (Actions → ChatGPT short link).

One-time setup:

- YOURLS: install and activate the plugin "API Edit URL"
  (https://github.com/timcrockford/yourls-api-edit-url); standard YOURLS
  cannot change a link over the API.
- GitHub repo secret `YOURLS_SIGNATURE`: the signature token from YOURLS →
  Tools. Never put it in the repo or a chat.
- Optional repo variable `YOURLS_API` if the endpoint is not
  `https://memin.to/yourls-api.php`.
