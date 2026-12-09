# Connecting madOS

This plugin brings the madOS connector with it (`https://mcp.mados.ai`). The first time a madOS tool is used, the owner signs in:

1. They enter their workspace address: the address of the app they sign in to (an agency's own address works too).
2. They sign in there with their own madOS sign-in.
3. They choose **which business** (Sub-account) you may work in, **what you may do** (read and draft only, or full access; building needs full access) and **a spending cap**, which you can suggest keeping small, since setup itself costs nothing.

If the connector is not signed in yet: in Claude Code, `/mcp`, choose `mados` and sign in; in the Claude app, open the madOS connector in Settings and choose Connect. A self-hosted madOS uses its own address followed by `/mcp` instead.

## Check it

Run this with `execute` before anything else, naming the actions you expect to use:

```js
async () => {
  const s = await madOS.session.get({ tools: ["pipelines.create", "calendars.create", "workflows.create", "sites.files.write"] });
  return { me: s.user, business: s.subAccounts, access: s.grant?.access, may: s.may };
}
```

`business` lists the Sub-accounts you reach, `access` says full or read and draft, and `may` lists which of the named actions you may call. If it covers several businesses, ask which one, and pass `sub_account` (its id or exact name) on every `execute`. Keep `me.id`: it is the owner's User id, for Calendars and Tasks. If you can't change things, or a change answers `forbidden`, say so plainly and ask the owner to connect again with full access; don't try another way round.

## The two tools

- `search` runs your function over the catalogue of actions this connection may call. Each entry has its name, how a script calls it (`madOS.calendars.create`), what it does, whether it reads or writes, whether a person may have to approve it, and its TypeScript declaration (`types`).
- `execute` runs an async function against the `madOS` client and answers only what it returns.

On the lean address (`?tools=lean`), the common actions are tools of their own (`contacts_create`, `sites_files_write`) and `actions_search`, `actions_run_read` and `actions_run_write` reach the rest. The flow is the same; only the calls look different.
