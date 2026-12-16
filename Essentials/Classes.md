# 02 · Networking and tools

[Course index](../Course/README.md) · [Section resources](README.md) · [Next section](../Linux/Classes.md)

**Learning goal** — Trace a browser request and ask a troubleshooting question with useful evidence.

Classes 10–21 · Lessons completed · Durations rounded by Udemy

## Topics

| Class and topic | Time | Overview |
| --- | --- | --- |
| [10 · Getting oriented](#class-10-getting-oriented) | 2 min | Understand what happens between a URL and a response. |
| [11 · Learning through practice](#class-11-learning-through-practice) | 3 min | Capture the expected result before running a command. |
| [12 · Community support](#class-12-community-support) | 1 min | Give others enough context to reproduce the issue. |
| [13 · Internet and networking](#class-13-internet-and-networking) | 18 min | Separate connectivity from application behavior. |
| [14 · Application architecture](#class-14-application-architecture) | 15 min | Trace responsibilities across the stack. |
| [15 · Domains and DNS](#class-15-domains-and-dns) | 15 min | Name resolution is only one step in reaching a site. |
| [16 · VS Code](#class-16-vs-code) | 3 min | Open the project folder before editing. |
| [17 · Using ChatGPT](#class-17-using-chatgpt) | 8 min | Ask for an explanation you can verify. |
| [18 · Coding assistant access](#class-18-coding-assistant-access) | 1 min | Separate the client from the model provider. |
| [19 · Alternative model providers](#class-19-alternative-model-providers) | 5 min | Know where your prompts and code go. |
| [20 · AI-assisted troubleshooting](#class-20-ai-assisted-troubleshooting) | 29 min | Find the first point where expected data disappears. |
| [21 · Writing effective questions](#class-21-writing-effective-questions) | 2 min | Ask one reproducible question at a time. |

## Class 10 Getting oriented

*2 min* · [Back to topics](#topics)

**Overview** — Understand what happens between a URL and a response. A browser resolves an address, connects to a service and requests a resource. Each step can fail for a different reason.

**Example** — A browser reports “name not resolved.” Start with the hostname and DNS. The request has yet to reach the web server.

**Practice** — List the first observation you would make if a page stopped loading.

## Class 11 Learning through practice

*3 min* · [Back to topics](#topics)

**Overview** — Capture the expected result before running a command. A lab record is easier to repeat when it includes the starting environment, one change and the observed outcome.

**Example** — Predict the path after opening a project folder. Compare it with `pwd` in the terminal. An older terminal may still point to another folder.

**Practice** — Write a two-line note explaining what `pwd` prints and why the path matters.

## Class 12 Community support

*1 min* · [Back to topics](#topics)

**Overview** — Give others enough context to reproduce the issue. Include the lesson number, operating system and smallest failing example. Remove credentials, personal details and private URLs.

**Example** — A useful support post reads “Lesson 28, Ubuntu under WSL. Nginx responds locally, but systemctl reports that systemd is unavailable. How can I confirm which service manager is running?”

**Practice** — Draft a help request for an Nginx service that starts but serves the wrong page.

## Class 13 Internet and networking

*18 min* · [Back to topics](#topics)

**Overview** — Separate connectivity from application behavior. An IP address identifies a network destination. A port selects a service. HTTP describes requests and responses exchanged over the connection.

**Example** — A server that returns HTTP 503 accepted a connection and produced a response. Check the application and its dependencies before changing DNS.

```mermaid
flowchart TD
    A{"Name resolves?"} -->|No| B["Check hostname and DNS"]
    A -->|Yes| C{"Can the browser connect?"}
    C -->|No| D["Check route and listener"]
    C -->|Yes| E{"HTTPS handshake works?"}
    E -->|No| F["Check certificate and hostname"]
    E -->|Yes| G["Inspect HTTP status and body"]
```

**Practice** — Run `curl -I https://example.com`. A response shows that an HTTP endpoint replied.

## Class 14 Application architecture

*15 min* · [Back to topics](#topics)

**Overview** — Trace responsibilities across the stack. The frontend displays content, the application processes requests and the database stores records. One page can load even when a later operation fails.

**Example** — A book cover loads from static storage while the reviews panel fails. Follow the reviews API request and its database call separately from the image request.

| Layer | Bookstore responsibility | Evidence |
| --- | --- | --- |
| Browser | Render the book list | Network response and console |
| API | Validate requests and fetch records | Request ID and application logs |
| Database | Store and retrieve rows | Query result and elapsed time |

**Practice** — Trace a saved book review from the browser to the API and database.

## Class 15 Domains and DNS

*15 min* · [Back to topics](#topics)

**Overview** — Name resolution is only one step in reaching a site. DNS maps names to records. A cached answer can persist after a change. An HTTP 404 usually points to the requested route or content.

**Example** — If a domain still points to an older server after a move, compare the address returned by the resolver with the expected destination and check the record’s cache lifetime.

**Practice** — In Ubuntu, compare `getent hosts example.com` with a request for the same hostname.

## Class 16 VS Code

*3 min* · [Back to topics](#topics)

**Overview** — Open the project folder before editing. The Explorer shows the files in your workspace. The integrated terminal can still be in a different directory or environment.

**Example** — Two copies of the project contain a file named index.html. Compare the editor’s full file path with the working directory of the build command.

**Practice** — Compare the open folder with `pwd` and run `git status -sb` from a checkout.

## Class 17 Using ChatGPT

*8 min* · [Back to topics](#topics)

**Overview** — Ask for an explanation you can verify. A useful prompt includes the goal, environment, exact error and what you tried. Ask for the reasoning behind the first check.

**Example** — Ask what `df -h /` measures, then compare its output with the explanation. Check that the selected mount is the one containing the application.

**Practice** — Request two possible causes of a permission error and a way to distinguish them.

## Class 18 Coding assistant access

*1 min* · [Back to topics](#topics)

**Overview** — Separate the client from the model provider. An installed coding tool may depend on an account, provider and usage plan. Availability and prices can change.

**Example** — A coding extension opens correctly but rejects a request. Check which provider is selected and whether its account has access to that model.

**Practice** — Check the current provider and billing settings before assuming a model is free.

## Class 19 Alternative model providers

*5 min* · [Back to topics](#topics)

**Overview** — Know where your prompts and code go. A client configured through a provider such as OpenRouter can send content outside the local machine. Review what is shared and how usage is billed.

**Example** — Before comparing two tools, give each the same invented log line. Compare the diagnosis, proposed check and what data each tool would receive.

**Practice** — Use a short sample with no secrets. Keep API keys out of the repository and screenshots.

## Class 20 AI-assisted troubleshooting

*29 min* · [Back to topics](#topics)

**Overview** — Find the first point where expected data disappears. In a sensor pipeline, an event may reach the device log but never reach storage. Compare the same event across adjacent components to narrow the fault.

**Example** — A page displays an empty list. The API response contains three books. Inspect how the UI reads the response fields before changing the query.

**Practice** — Trace one sample event from source to API to storage before suggesting a fix.

## Class 21 Writing effective questions

*2 min* · [Back to topics](#topics)

**Overview** — Ask one reproducible question at a time. A focused report gives the expected outcome, observed result and a small amount of relevant context. Explain what evidence would resolve the uncertainty.

**Example** — “On Ubuntu, curl returns the default page after I copied my site. How can I verify which directory Nginx serves?” gives a reader one testable problem.

**Practice** — Rewrite “my site is broken” using the URL path, response code and last known working change.

## Check your understanding

A browser receives an HTTP 404. Which step would you investigate first?

<details>
<summary>Show answer</summary>

An HTTP endpoint replied. Check the hostname, path and server routing before changing DNS.

</details>

[Course index](../Course/README.md) · [Section resources](README.md) · [Next section](../Linux/Classes.md)
