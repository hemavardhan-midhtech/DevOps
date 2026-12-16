# 02 · Networking and tools

[Course index](../Course/README.md) · [Section resources](README.md) · [Next section](../Linux/Classes.md)

**Learning goal** — Trace a browser request and ask a troubleshooting question with useful evidence.

Classes 10–21 · Lessons completed · Durations rounded by Udemy

## Class 10 Getting oriented

*2 min* · **Understand what happens between a URL and a response.**

A browser resolves an address, connects to a service and requests a resource. Each step can fail for a different reason.

**Practice** — List the first observation you would make if a page stopped loading.

## Class 11 Learning through practice

*3 min* · **Capture the expected result before running a command.**

A lab record is easier to repeat when it includes the starting environment, one change and the observed outcome.

**Practice** — Write a two-line note explaining what `pwd` prints and why the path matters.

## Class 12 Community support

*1 min* · **Give others enough context to reproduce the issue.**

Include the lesson number, operating system and smallest failing example. Remove credentials, personal details and private URLs.

**Practice** — Draft a help request for an Nginx service that starts but serves the wrong page.

## Class 13 Internet and networking

*18 min* · **Separate connectivity from application behavior.**

An IP address identifies a network destination. A port selects a service. HTTP describes requests and responses exchanged over the connection.

**Practice** — Run `curl -I https://example.com`. A response shows that an HTTP endpoint replied.

## Class 14 Application architecture

*15 min* · **Trace responsibilities across the stack.**

The frontend displays content, the application processes requests and the database stores records. One page can load even when a later operation fails.

**Practice** — Trace a saved book review from the browser to the API and database.

## Class 15 Domains and DNS

*15 min* · **Name resolution is only one step in reaching a site.**

DNS maps names to records. A cached answer can persist after a change. An HTTP 404 usually points to the requested route or content.

**Practice** — In Ubuntu, compare `getent hosts example.com` with a request for the same hostname.

## Class 16 VS Code

*3 min* · **Open the project folder before editing.**

The Explorer shows the files in your workspace. The integrated terminal can still be in a different directory or environment.

**Practice** — Compare the open folder with `pwd` and run `git status -sb` from a checkout.

## Class 17 Using ChatGPT

*8 min* · **Ask for an explanation you can verify.**

A useful prompt includes the goal, environment, exact error and what you tried. Ask for the reasoning behind the first check.

**Practice** — Request two possible causes of a permission error and a way to distinguish them.

## Class 18 Coding assistant access

*1 min* · **Separate the client from the model provider.**

An installed coding tool may depend on an account, provider and usage plan. Availability and prices can change.

**Practice** — Check the current provider and billing settings before assuming a model is free.

## Class 19 Alternative model providers

*5 min* · **Know where your prompts and code go.**

A client configured through a provider such as OpenRouter can send content outside the local machine. Review what is shared and how usage is billed.

**Practice** — Use a short sample with no secrets. Keep API keys out of the repository and screenshots.

## Class 20 AI-assisted troubleshooting

*29 min* · **Find the first point where expected data disappears.**

In a sensor pipeline, an event may reach the device log but never reach storage. Compare the same event across adjacent components to narrow the fault.

**Practice** — Trace one sample event from source to API to storage before suggesting a fix.

## Class 21 Writing effective questions

*2 min* · **Ask one reproducible question at a time.**

A focused report gives the expected outcome, observed result and a small amount of relevant context. Explain what evidence would resolve the uncertainty.

**Practice** — Rewrite “my site is broken” using the URL path, response code and last known working change.

## Check your understanding

A browser receives an HTTP 404. Which step would you investigate first?

<details>
<summary>Show answer</summary>

An HTTP endpoint replied. Check the hostname, path and server routing before changing DNS.

</details>

[Course index](../Course/README.md) · [Section resources](README.md) · [Next section](../Linux/Classes.md)
