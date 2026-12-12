---
name: explain-visually
description: >-
  Explain an IT or computer science concept to someone with no IT background as an
  interactive, animated visual page, keeping the industry's standard terms one hover
  away. Use for /explain-visually, or when asked to visually explain, break down or
  teach an IT/CS concept to a learner, a career changer or a non-technical client.
---

# Explain visually

The reader is new to IT, with no prior knowledge: a career changer learning the field, or a client who isn't technical. They learn by watching the thing happen, not by reading about it. So the page is mostly picture and motion, with very few words.

The standard terms still matter, because the reader will meet them in docs, exams and meetings. They live one hover or tap away from the plain words, never in front of them.

Deliver one interactive page, in whatever way the platform normally delivers one.

## 1. Find the topic's real shape

Decide what kind of thing the topic is. The visual follows from that. Don't default to a mind map.

| The topic is mostly... | Draw it as | Examples |
|---|---|---|
| Parts stacked on each other | Layer stack, click a layer | OSI / TCP/IP model, storage stack |
| Things happening in order | Animated sequence, actors as columns, items travelling between them | TCP handshake, TLS, OAuth login, DNS lookup |
| Something travelling through a system | Journey: the item moves hop by hop across a map of the system | HTTP request to a web app, packet through a router |
| Parts that talk to each other | Component diagram, click a part or a connection | Kubernetes cluster, client/server/database |
| Something that changes state | State diagram, the current state lights up as it moves | Process lifecycle, TCP connection states |
| Two or more options | Side by side, both running at once so the difference shows | TCP vs UDP, SQL vs NoSQL, VM vs container |
| A data structure | Draw the structure and let the reader operate on it | Stack, queue, hash table, tree |

Big topics combine these: an overview where clicking a part opens the right view for that part.

The clickable parts are the things drawn on the diagram. In a sequence or journey, that means the actors and the items that travel between them, not the steps.

## 2. Show, don't tell

- **Picture first.** The page opens on the diagram, with one plain sentence above it saying what the reader is about to watch. That sentence may be the page heading. Nothing else goes before the diagram: no definitions, no notes, no prerequisites, no source list.
- **Phone width is its own layout.** Don't just shrink the desktop diagram: moving items must stay big enough to see (about 40px or more). At phone width, show only the actors in the current step, or stack the actors vertically and let items travel down and up.
- **Animate.** Every process plays as motion. Items visibly travel between actors. When something changes into something else, show the change (a secret turning into a fingerprint, a code being swapped for a token). Failures are animated too: the request bounces back, the lock stays shut, the line turns red. Give the reader Play / Pause, Next / Back and Reset, and respect reduced-motion settings by showing each end state without the motion.
- **Draw the ideas.** Actors and items get simple icons or drawings (a person, a server, a key, a ticket, a padlock), not initials or text labels in boxes. The same thing keeps the same icon and colour everywhere on the page.
- **Prerequisites appear when needed.** If the reader needs an idea first (what a server is, what a port is), introduce it at the moment it first appears in the diagram, as a hover term or a short inline picture. Not as a section up front.

## 3. Words

- **Plain words on screen.** Labels and captions use everyday language: "sends you to Google to sign in", not "authorization request". Every place a standard term belongs, the plain words get a dotted underline. Hover or tap shows the standard term and a one-line definition: **Authorization request**: the app asking Google for permission on your behalf. Tap must work, because phones have no hover.
- **Word budgets.** Everything visible on first load, before any click, is about 120 words at most. A step caption is 20 words at most, with at most 2 dotted terms. A clicked part's panel is about 50 words at most. If something needs more, it belongs in a deeper page, not this one.
- **Detail behind toggles, closed by default.** The real message or code ("Show the real message"), the analogies ("Compare it to..."), and the go-deeper prompts.
- **Analogies.** One or two per page, for the key ideas only, not one per step or per part. Each comes with one line on where it breaks, so the reader doesn't carry it into the wrong place.
- **Where terms may show openly.** Outside hovers, standard terms appear only in the glossary, the cheat sheet, the sources, and a Check yourself answer after the reader has committed to a guess.

## 4. Accuracy

Standard terms, field names, port numbers, layer numbers, status codes and step orders must be exactly right, including the ones hidden behind hovers and toggles. If you're unsure of any, check a primary source (the RFC, the official docs, the exam body's objectives) before writing it. When the picture simplifies, say so in a hover or toggle ("Simplified: ..."). Never change a fact to make it easier. Put sources in a short footer.

## 5. Below the diagram

Keep these short and visual:

- **Check yourself**: 3 "what went wrong" scenarios played on the diagram. The page shows a symptom ("you land back on the app with an error"), the reader picks the step where it broke from step buttons placed right beside the question, then the animation replays the failure and names the term behind it.
- **Glossary**: every standard term on the page, one line each, collapsed by default.
- **Cheat sheet**: one compact table for exam or interview review, collapsed by default.

For a client, drop Check yourself and the cheat sheet. Replace them with **What this means for your project**: two or three consequences that matter to their decision, one line each.

## 6. Chat reply

Three to five plain sentences on how the parts fit together, the page, and two or three suggested next topics. Don't repeat the page.

## Before delivering

- The first thing on the page is the diagram, and it moves.
- No standard term appears on screen without the reader hovering or tapping for it, except in the places listed under "Where terms may show openly".
- The first load shows about 120 words or fewer. Captions are 20 words or fewer with at most 2 dotted terms, panels about 50 or fewer.
- Every process plays as animation, including at least one failure.
- Actors and items are drawn, not boxes with initials.
- Every fact, including those in hovers and toggles, is exact. Simplifications are marked.
- At phone width it uses its own layout, moving items stay about 40px or bigger, and tapping works everywhere hovering does.
