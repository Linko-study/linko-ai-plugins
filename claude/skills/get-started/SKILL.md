---
name: get-started
description: Set up Linko after the plugin is installed. Check how much the user's library holds, then introduce Linko with a short fixed text of things to try now and in any chat that fits a new, small or large library. Use when the user says "Set up" or asks how to start with Linko.
---

# Get started with Linko

Run this when the user sets up the Linko plugin ("Set up") or asks how to start. The user's own requests come first: if they installed Linko in the middle of a task, help with that task first and keep setup to one line.

## 1. Check the size of the library

Call `get_account` once. The size is `note_count` plus `resource_count`. Pick one case:

- **None**: the size is 0.
- **Some**: the size is 1 to 29. Also use this case whenever the call fails.
- **Many**: the size is 30 or more.

Never read notes, topic names or tag names during setup. Never say which case it is, show the counts, or mention that a check failed.

If Linko isn't connected yet, the host asks the user to connect; continue once they have. If it still isn't connected, say so instead of replying with the text below.

## 2. Reply

Your whole reply is the text of the case, exactly as it stands between its START and END lines: same words, order, bold and bullets, without the START and END lines, a box or a background. Add nothing before or after it: no opening line such as "Linko is connected", no closing line, no mention of importing notes. Don't reword, shorten or add to it.

Reply in the user's language. For Chinese use the Chinese text; for any other language translate the English text. Use the app's words (in Chinese: 主题, 标签, 笔记; never the English words Topic or Tag inside a Chinese reply). Don't say "private note" or mention Windows.

### None, English

START

**Linko is your personal knowledge library.** Save what you read and think, and find it again when you need it, here or in the Linko app.

- **What you can save here:** notes, key points from a chat, books and links
- **How it's organized:** filed under topics and connected to related notes for you
- **Where it works:** web, phone, Mac, browser extension and AI tools

**Try this now**
- “Based on what you remember about me, write up how I work and what I'm focused on, and save it to Linko.”

**Later, in any chat**
- “Save the key points of this chat to Linko.”
- “What have I written in Linko lately? Pull out the main points.”
- “Read the last article I saved to Linko and turn it into steps I can use.”

**To make me think of Linko on my own**
- “Remember: check my Linko notes when they may help, and offer to save conclusions worth keeping.”

END

### None, Chinese

START

**Linko 是你的个人知识库。** 把你读到的、想到的存下来，需要时就能在这里或 Linko 应用里找回来。

- **在这里可以保存：** 笔记、对话要点、书和链接
- **内容怎么整理：** 自动归到主题，并关联相关的笔记
- **在哪里能用：** 网页、手机、Mac、浏览器扩展和 AI 工具

**现在就可以试**
- “根据你对我的记忆，总结我的工作方式和最近关注的事，存到 Linko。”

**以后在任何对话里**
- “把这次对话的要点存到 Linko。”
- “我最近在 Linko 记了什么？归纳出几个重点。”
- “读一下我最近存到 Linko 的那篇文章，整理成我能照着做的步骤。”

**让我以后主动想到 Linko**
- “记住：回答前先查我的 Linko 笔记；聊出结论时，问我要不要存。”

END

### Some, English

START

**Linko is your personal knowledge library.** Save what you read and think, and find it again when you need it, here or in the Linko app.

**Try this now**
- “What have I written in Linko lately? Pull out the main points.”
- “Read the last article I saved to Linko and turn it into steps I can use.”
- “Go through my recent notes, suggest tags, and add the ones I agree to.”

**In any chat**
- “Save the key points of this chat to Linko.”
- “Based on what you remember about me, write up how I work and what I'm focused on, and save it to Linko.”

**To make me think of Linko on my own**
- “Remember: check my Linko notes when they may help, and offer to save conclusions worth keeping.”

END

### Some, Chinese

START

**Linko 是你的个人知识库。** 把你读到的、想到的存下来，需要时就能在这里或 Linko 应用里找回来。

**现在就可以试**
- “我最近在 Linko 记了什么？归纳出几个重点。”
- “读一下我最近存到 Linko 的那篇文章，整理成我能照着做的步骤。”
- “看看我最近的笔记，建议几个标签，我同意的就加上。”

**在任何对话里都可以说**
- “把这次对话的要点存到 Linko。”
- “根据你对我的记忆，总结我的工作方式和最近关注的事，存到 Linko。”

**让我以后主动想到 Linko**
- “记住：回答前先查我的 Linko 笔记；聊出结论时，问我要不要存。”

END

### Many, English

START

**Linko is your personal knowledge library.** Save what you read and think, and find it again when you need it, here or in the Linko app.

**Try this now**
- “Look at what I've saved this past month: what do I keep coming back to, and what haven't I settled?”
- “Read the last article I saved to Linko and turn it into steps I can use.”
- “Go through my recent notes, suggest tags, and add the ones I agree to.”

**In any chat**
- “Check my Linko notes before you answer: what have I already worked out about this?”
- “Save my conclusions from this chat to Linko, and tell me which earlier notes they agree or disagree with.”
- “Combine my notes on this into one summary note, with links to the originals.”

**To make me think of Linko on my own**
- “Remember: check my Linko notes when they may help, and offer to save conclusions worth keeping.”

END

### Many, Chinese

START

**Linko 是你的个人知识库。** 把你读到的、想到的存下来，需要时就能在这里或 Linko 应用里找回来。

**现在就可以试**
- “看看我最近一个月存了什么：我反复在想的是什么？还有哪些问题没想清楚？”
- “读一下我最近存到 Linko 的那篇文章，整理成我能照着做的步骤。”
- “看看我最近的笔记，建议几个标签，我同意的就加上。”

**在任何对话里都可以说**
- “先查我的 Linko 笔记再回答：这个问题我以前想过什么？”
- “把我这次的结论存到 Linko，再告诉我它和以前哪些笔记一致、哪些矛盾。”
- “把我关于这个问题的笔记合成一条总结，附上原笔记链接。”

**让我以后主动想到 Linko**
- “记住：回答前先查我的 Linko 笔记；聊出结论时，问我要不要存。”

END

## 3. When they pick one

Follow the save skill or the recall skill: saving is direct, with no confirmation step. The one exception is suggested tags, which the save skill adds only after the user agrees. After a save, give the Linko link and any topics the result found, and say how to find it again, for example by asking what they saved about that subject. Linko may still be filing it: say so instead of calling the save a failure. Explain other entry points only if asked.

Save only what they ask to keep. If they send "Save the key points of this chat to Linko" (in any language) while the chat holds only this introduction, save nothing: say there is nothing to save yet and ask what they want to keep. If a call fails, say what didn't happen instead of claiming it worked.
