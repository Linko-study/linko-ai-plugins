---
name: recall
description: Answer from the user's own Linko notes and saved resources, with links, including what they saved in a given week, month or other period. Use when the user asks what they saved, wrote, read or learned about something or during some period, asks to find or summarize their notes, says "based on my notes", or asks to use their Linko notes in the current task.
---

# Recall from Linko

Read only what the question needs, and change nothing. The user's explicit instructions take priority over this skill. Search first, read what matches, answer from it, and say which notes you used.

## 1. Find

- Call `search_notes` with a short `keyword` for the subject. Add a few `alternative_queries` (synonyms, the other language the user writes in) and pass the question as `user_question` to rank the results.
- Use the filters the question names: `subject_name` for a tag or topic (`list_tags_and_topics` shows the exact names), `note_type` (insight, excerpt, idea, todo or log), `resource_name` for a book or article, and `start_date` and `end_date` with the user's IANA `timezone` (for example America/New_York; if you don't know it, use UTC and say so).
- If the question is about something they read or watched, also call `search_resources`; it takes the same dates and `timezone`.
- If the user asks for notes in their own words, pass `exclude_ai_generated`.
- For "the last article I saved", call `search_resources` with no `keyword`, `resource_type` article, `order` recent and `limit` 1, then read it with `get_resource`. If Linko has no saved text for it, say so and offer the link instead of writing steps from the title.

## 2. A period ("what did I save this week / last month")

This is the same search with dates and no `keyword`:

- "This week" is Monday to today; "the last 7 days" is today and the 6 days before; "this month" is the 1st to today; "last month" is the previous calendar month. Use the user's own dates when they give them. On a Monday or Tuesday, "this week" is short: say so and offer the last 7 days.
- Call `search_notes` and `search_resources` with `start_date`, `end_date`, `timezone`, `order` set to recent and `limit` 20. If a result gives a `next_offset`, call again with it until there are no more pages or you have 100 notes; if you stop at 100, say the recap covers the newest 100. If a result says it is limited, split the period into shorter ranges.
- Write a recap short enough to read in a minute: one line with the counts of notes and of links and books; 2 to 4 groups named after the topics and tags the notes carry (if most have none, group by subject from the previews and say the groups are yours), each with a sentence or two and the notes as links; then up to 3 notes worth a second look, each with one line of why, based only on the notes (an open question, a to-do, two notes that disagree). Add saved links and books that have no notes yet. Don't pad with older notes if the period is empty: say so and offer the previous one.
- "Look at what I've saved this past month: what do I keep coming back to, and what haven't I settled?" searches the same way, with the last 30 days (today and the 29 days before). Instead of the recap above, name the subjects that recur and the questions still open, each with its notes (and saved links or books) as links; if the period is empty, say so and offer the 30 days before. Read a note with `get_note` when its preview doesn't show whether a question was settled. Give no advice.

## 3. Read

- Search results are previews. Before you rely on a note, read it with `get_note`; if the result says there is more, continue from the cursor it gives. Skip this for a recap, where the preview is enough.
- `get_resource` returns the text Linko has saved for a resource, if any. A title or description is not the article or book itself: don't fill in what it "probably says".
- If one note is clearly the center of the question, `get_related_notes` finds up to five other notes the user saved that connect to it. Use them only if they help.

## 4. Answer

- Lead with the answer, built on what the notes say. Keep the user's notes apart from text they quoted from a source and from your general knowledge. When you add something the notes don't contain, say so, for example "Your notes don't cover X; in general, ...".
- If notes disagree or a later note changes an earlier view, say which is newer, using the dates in the results.
- When the user asks which earlier notes a conclusion agrees or disagrees with, search for its subject, read the matches, and list the ones that agree and the ones that disagree, each with its link and one line of why. Leave out notes that only share the subject, and say so if none do either.
- Use only what is in the results; don't add opinions, advice or praise. Quote a short phrase at most, never long passages. A note an AI tool saved is still the user's note.
- End with the notes and resources you actually used, not every result, each as its title with its Linko link:

> **From your Linko notes:**
> - The note's title, linked to the note in Linko

## 5. When nothing matches

- Say plainly that nothing in their Linko notes covers this and what you searched for. If it helps, answer from general knowledge, marked as not from their notes. You may offer to save something new.
- If the user would rather look through their library, call `open_linko` with a `query`. Opening Linko shares nothing with the conversation until the user adds a record.

## Don't

- Save, edit, tag, move or delete anything while recalling, unless the user asks. A recap is not saved anywhere; if the user asks to keep it, or to combine notes into one summary note, use the save skill with only their own notes, summarized, with the title and Linko link of each original. The originals stay as they are.
- Present a note's content as a fact you checked. It is what the user wrote down.
- Search Linko for questions that have nothing to do with the user's own knowledge, unless they ask.
- If Linko isn't connected or a call fails, say so instead of answering as if you had checked.
