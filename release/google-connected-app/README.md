# Google Connected App (Gemini app + Google Search)

Not part of the plugin ZIP (everything under `release/` is left out).

Google's Connected Apps Platform (preview since late October 2026) lists an
MCP server as an app in the Gemini app, in Google Search, or both. There is
**no manifest file**: app details, endpoint, auth and availability are entered
in the Google Connected Console. `listing.json` holds every value to type in,
so the listing stays reviewable in git like `.codex-plugin/plugin.json`.

Docs: <https://developers.google.com/connected-apps>,
[MCP server](https://developers.google.com/connected-apps/mcp),
[OAuth 2.1](https://developers.google.com/connected-apps/mcp/oauth),
[Console](https://developers.google.com/connected-apps/gpc),
[Policy](https://developers.google.com/connected-apps/connected-apps-policy).

## What the server already meets (checked 2026-12-07)

| Google requirement | Meminto |
| --- | --- |
| Public HTTPS MCP endpoint | `https://app.meminto.com/mcp/v1/mcp.php` |
| Server instructions | `MemintoMcpTools::getServerInstructions()` |
| `readOnlyHint` / `destructiveHint` on tools | set on all tools |
| Every operation declared statically, no generic dispatcher | yes |
| OAuth metadata at `/.well-known/oauth-authorization-server` and `/.well-known/openid-configuration`, HTTP 200 | yes |
| `registration_endpoint` (Gemini requires DCR) | yes |
| PKCE S256, `response_types_supported: code` | yes |
| Revocation endpoint (unlinking) | yes |
| Refresh token **not rotated** | meminto-stories PR #713 (Google clients only) |
| Square SVG logo, circular-safe, at least 500 px | `logo-square-512.svg` |
| Privacy policy + help on deleting data | privacy policy URL + helpdesk article |

Redirect URIs Google uses (accepted by DCR, no allowlist needed on our side):
`https://oauth-redirect{,-sandbox,-test}.googleusercontent.com/r/*` and `/a/*`.

## Steps

1. Apply for the preview: <https://connected.google.com/console/help/?apply>
   (Google account of Meminto GmbH; wait for the approval mail).
2. In the Connected Console create the app with the values from `listing.json`.
   Vertical: **Content creation** (photo books and printing fit best);
   fallback Productivity.
3. Connect the MCP endpoint; auth = OAuth, discovery URL
   `https://app.meminto.com/.well-known/oauth-authorization-server`.
   Let the console discover the tools, then mark the tools in
   `toolsRequiringConfirmation` as "requires confirmation".
4. Choose availability: Gemini app and Google Search.
5. Add testers, link a Meminto test account in Gemini Developer Mode and run
   the `reviewerTestCases`.
6. Submit for review (Albert clicks submit and accepts the terms).

## German texts (if the console asks per language)

- **Kurzbeschreibung:** Plane, schreibe und ordne dein Buch und lass es mit Meminto drucken.
- **Beschreibung:** Meminto begleitet dich von der ersten Idee bis zum gedruckten
  Buch. Verbinde dein Meminto-Konto, um an deinen Büchern zu arbeiten: Kapitel und
  Geschichten lesen und durchsuchen, neue Kapitel und Fragen planen, freigegebenen
  Text speichern, Fotos hinzufügen, private Arbeitsnotizen führen und ein
  Word-, TXT/Markdown- oder digitales PDF-Manuskript über einen privaten
  Upload-Link importieren. Du siehst den Fortschritt deines Buchs und wie viel Platz
  im Paket noch für Seiten, Fotos, Audio und Video frei ist.
  Änderungen an bestehenden Inhalten werden zuerst als Vorschau gezeigt und erst
  nach deiner Zustimmung gespeichert. Gelöschtes landet im Papierkorb des Buchs und
  lässt sich wiederherstellen. Du kannst Beiträge von Familie und Freunden prüfen,
  Personen zu einem Buch einladen oder ihren Zugang entfernen. Der Zugriff folgt
  deinen Meminto-Rechten. Bestellungen, Zahlungen und das Löschen ganzer Bücher
  sind nicht möglich.
