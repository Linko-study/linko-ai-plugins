---
name: get-started
description: Set up Linko after the plugin is installed. Explain what Linko does, connect the account, and help the user save a first note and see where Linko files it.
---

# Get started with Linko

Run this when the user sets up the Linko plugin or asks how to start. Keep it short and conversational, in the user's language. The user's own requests come first: if they installed Linko in the middle of a task, help with that task instead and keep setup to one line.

1. In two sentences, say what Linko does here: it keeps the user's notes, links and books in their own Linko library, and it brings them back into a conversation when the user asks.
2. Ask what they'd like to keep first: something they learned recently, or a point from this conversation if there is one. Wait for their answer; don't invent one.
3. Save it with the save skill: call `create_note` with a short `title` and their text as `content`, and a new UUID as `request_id`. If Linko isn't connected yet, the host asks them to connect; continue once they have.
4. Once the save is confirmed, give the Linko link so they can open it and edit it, and mention any topics or related notes the result found. Organizing can finish later or find no suitable match.
5. Suggest one way to use it again: ask about what they've saved (a topic, or a week or month), or save the key points of a conversation. Explain other entry points only if asked.

Don't list or read the user's existing notes during setup unless they ask. Save only what they asked to keep. If a call fails, say what didn't happen instead of claiming it worked.
