---
name: explain-visually
description: >-
  Explain an IT or computer science concept to someone with no IT background as an
  interactive visual page, keeping the industry's standard terms. Use for
  /explain-visually, or when asked to visually explain, break down or teach an IT/CS
  concept to a learner, a career changer or a non-technical client.
---

# Explain visually

The reader is new to IT, with no prior knowledge: a career changer learning the field, or a client who isn't technical. Assume nothing, not even what a server is or what "protocol" means. But don't teach a made-up vocabulary. They will read docs, pass exams or sit in meetings with engineers, so every idea is anchored to the term the industry actually uses.

The deliverable is one interactive, self-contained HTML page plus a short chat reply. If the harness can publish pages (for example as an artifact), publish it and follow its page guidance. Otherwise save the `.html` file and give its path.

## 1. Find the topic's real shape

Before drawing anything, decide what kind of thing the topic is. The visual follows from that. Don't default to a mind map.

| The topic is mostly... | Draw it as | Examples |
|---|---|---|
| Parts stacked on each other | Layer stack, click a layer | OSI / TCP/IP model, storage stack |
| Things happening in order | Step-through sequence with Next / Back, actors as columns | TCP handshake, TLS, OAuth login, DNS lookup |
| Something travelling through a system | Journey diagram, animate the item hop by hop | HTTP request to a web app, packet through a router |
| Parts that talk to each other | Component diagram, click a part or a connection | Kubernetes cluster, client/server/database |
| Something that changes state | State diagram, click a transition | Process lifecycle, TCP connection states |
| Two or more options | Side-by-side comparison with a toggle | TCP vs UDP, SQL vs NoSQL, VM vs container |
| A data structure | Draw the structure and let the reader operate on it | Stack, queue, hash table, tree |

Big topics combine these: an overview (usually a component or layer view) where clicking a part opens the right view for that part. Pick the shape per part, not once per page.

## 2. Plan the content

- **Prerequisites.** List the 2–5 ideas the reader needs first (for TCP: IP address, packet, port). Give each a one-line definition on the page. Don't send them elsewhere.
- **Parts.** 3–7 top-level parts. More than that means the topic should be split or grouped.
- **Accuracy.** Standard terms, field names, port numbers, layer numbers, status codes and step orders must be exactly right. If you're unsure of any, check a primary source (the RFC, the official docs, the exam body's objectives) before writing it. When you simplify, say so on the page: "Simplified: real TCP also..." Never round a fact to make it easier.

## 3. Every clickable part shows

1. **Term**: the standard name, acronym spelled out on first use. "Three-way handshake (SYN, SYN-ACK, ACK)", not "the greeting".
2. **What it is**: one or two plain sentences. Any other technical word used here gets its own short definition (hover or inline).
3. **Analogy**: one line from everyday life.
4. **Where the analogy breaks**: one line. Required. It stops the reader from carrying the analogy into the wrong place.
5. **Go deeper**: a ready-made prompt with a copy button, e.g. "Explain TCP congestion control visually".

## 4. Build the page

Interactivity is the point. The reader should be able to:

- click any part or connection to open its panel
- step through any process at their own pace (Next / Back, and a reset)
- see the thing move when the topic is about movement (requests, packets, state changes)
- toggle a "what breaks" view where the topic allows it: pick a failure (server down, port blocked, certificate expired) and see where the flow stops

Labels in the diagram use the standard terms. The friendly explanation goes in the panel, not in place of the label.

Below the visual:

- **Glossary**: every standard term used on the page, alphabetical, one line each.
- **Cheat sheet**: one compact comparison table of the core parts, protocols or trade-offs, the kind someone reviews before an exam or interview.
- **Check yourself**: 3 scenario questions about something going wrong ("Users can load the site by IP address but not by name. Which part failed?"). Each asks the reader to commit to a prediction before revealing the answer. The answer names the standard term that explains it.

For a client, drop the cheat sheet and Check yourself. Replace them with **What this means for your project**: the two or three consequences that matter to their decision.

## 5. Chat reply

Keep it short. The page holds the content, so don't repeat it.

- The **5-minute mental model**: one paragraph on how the parts fit together, using the standard terms with a plain gloss.
- The link or file path.
- Two or three suggested next topics, as copyable prompts.

## Before publishing

- Every diagram label is a real industry term, not an invented nickname.
- Every part has all five panel items, including where the analogy breaks.
- Every acronym is spelled out the first time it appears.
- Facts you weren't certain of were checked against a primary source.
- Simplifications are marked as simplifications.
- The visual type matches the topic's shape from step 1, and every process can be stepped through.
- It works at phone width.
