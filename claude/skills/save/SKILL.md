---
name: save
description: Save what the user wants to keep to their Linko library as a note, a web link or a book, at once, and give them the link. Use when the user asks to save, keep, note down or remember something in Linko, including the key points of this conversation, or to add a link or a book to Linko.
---

# Save to Linko

Save only what the user asks to keep, once per request, and save it straight away. When the user asks, that is the approval: don't show the text first and wait for a yes. Never save on your own initiative or keep saving in later turns. The user's explicit instructions (length, what to leave out, which tag) take priority over this skill.

## Choose what to save

- **A web link** (article, video, podcast, post): call `add_resource` with `link`. A book's page is a book, not a link.
- **A book**: call `add_book` with its `title`, plus `author` or `isbn` when the user gave them.
- **Anything else** is a note.

## Notes

- If the user gave the exact text, call `create_note` with it unchanged.
- If the user asks you to write the note, for example "save the key points of this chat", write it from this conversation and call `create_note` at once. Pick what the user would want to find again in a month: what they asked, what they concluded or decided, facts they confirmed, steps they plan to take. Keep to what was said and agreed here; don't add your own opinions, advice or new facts, and leave out suggestions the user didn't take up. Say where a point came from when the conversation names a source; never invent sources, page numbers or links. Write in the user's language, with a short title (under 80 characters) and 3 to 7 short points, longer only when the user asks for detail. If the conversation has nothing worth keeping yet, say so and ask what to save instead of writing filler.
- Pass a new UUID as `request_id`, and reuse it only to retry that same save after an error, so a retry can't make a second copy.
- Linko looks for suitable topics in the background, so pass `subject_names` only when the user names a tag or topic. A name that matches no existing tag or topic becomes a new tag, so check the spelling with `list_tags_and_topics` first. If a name is ambiguous, the tool returns candidates: ask which one, and pass its ID in `subject_ids` next time.
- If the conversation was about one resource already in the user's library and the user wants the note linked to it, find it with `search_resources` and pass its `resource_id`.
- Use `edit_note` only when the user asks to change a specific note, which is also how to apply changes they ask for after a save. `title`, `content` and `subject_names` replace what the note has and keep the rest. To add to a note, `append_content` puts text after its whole body; to tag it, `add_subject_names` and `remove_subject_names` change only the tags and topics they name.

## Books

- If `add_book` returns several candidates, list them (title, author, year) and ask which one. Then call `add_book` again with the chosen `title` and `book_id`.
- If nothing matches, say so and ask for the author or ISBN. Don't save a web page in place of the book.

## After saving

- Report a save only after the tool confirms it. Right away tell the user what was saved and give the Linko link from the result, so they can open it and edit it if they want. If the host shows a card for the save, point to it instead of repeating it.
- If the result lists `tags_not_created`, say the note was saved without those tags.
- Linko may still be finding topics and related notes. If organizing isn't finished, say Linko will finish filing it shortly; that doesn't mean the save failed.
- If a call fails, say plainly that nothing was saved and why, if the error says. If Linko needs to be reconnected, ask the user to reconnect it, then offer to try again.
- When a conversation reaches a clear conclusion, you may offer once to save it; if the user doesn't take it up, drop it.
