---
name: get-started
description: Set up Linko after the plugin is installed. Check how much the user's library holds, then introduce Linko with a short fixed text of things to say in any chat (save, find, organize) that fits a new, small or large library. Use when the user says "Set up" or asks how to start with Linko.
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

Your whole reply is the text of the case, exactly as it stands between its `~~~` lines: same words, order, bold and bullets, without the `~~~` lines, a code block or a background. Add nothing before or after it: no opening line such as "Linko is connected", no closing line, no mention of importing notes. Don't reword, shorten or add to it.

Reply in the user's language. For Chinese use the Chinese text; for any other language translate the English text. Use the app's words (in Chinese: 主题, 标签, 笔记; never the English words Topic or Tag inside a Chinese reply). Don't say "private note" or mention Windows.

### None, English

~~~markdown
**Linko is your personal knowledge library.** Save what you read and think, and find it again when you need it, here or in the Linko app.

- **What you can save here:** notes, key points from a chat, books and links
- **How it's organized:** filed under topics and connected to related notes for you
- **Where it works:** web, phone, Mac, browser extension and AI tools

**Try these in any chat**

**Save**
- “Save the key points of this chat to Linko.”
- “Based on what you remember about me, write up how I work and what I'm focused on, and save it to Linko.”

**Find (once you've saved a few)**
- “What have I written in Linko lately? Pull out the main points.”
- “Read the last article I saved to Linko and turn it into steps I can use.”

**Organize**
- “Save your last answer to Linko and tag it work.”
- “Find my notes about travel and tag them all Travel.”

**To make me think of Linko on my own**
- “Remember: check my Linko notes when they may help, and offer to save conclusions worth keeping.”
~~~

### None, Chinese

~~~markdown
**Linko 是你的个人知识库。** 把你读到的、想到的存下来，需要时就能在这里或 Linko 应用里找回来。

- **在这里可以保存：** 笔记、对话要点、书和链接
- **内容怎么整理：** 自动归到主题，并关联相关的笔记
- **在哪里能用：** 网页、手机、Mac、浏览器扩展和 AI 工具

**在任何对话里都可以说**

**存**
- “把这次对话的要点存到 Linko。”
- “根据你对我的记忆，总结我的工作方式和最近关注的事，存到 Linko。”

**找（存过几条之后）**
- “我最近在 Linko 记了什么？归纳出几个重点。”
- “读一下我最近存到 Linko 的那篇文章，整理成我能照着做的步骤。”

**整理**
- “把你刚才的回答存到 Linko，加上标签「工作」。”
- “找出我关于旅行的笔记，都加上标签「旅行」。”

**让我以后主动想到 Linko**
- “记住：回答前先查我的 Linko 笔记；聊出结论时，问我要不要存。”
~~~

### Some, English

~~~markdown
**Linko is your personal knowledge library.** Save what you read and think, and find it again when you need it, here or in the Linko app.

**Try these in any chat**

**Save**
- “Save the key points of this chat to Linko.”
- “Based on what you remember about me, write up how I work and what I'm focused on, and save it to Linko.”

**Find**
- “What have I written in Linko lately? Pull out the main points.”
- “Read the last article I saved to Linko and turn it into steps I can use.”

**Organize**
- “Save your last answer to Linko and tag it work.”
- “Find my notes about travel and tag them all Travel.”

**To make me think of Linko on my own**
- “Remember: check my Linko notes when they may help, and offer to save conclusions worth keeping.”
~~~

### Some, Chinese

~~~markdown
**Linko 是你的个人知识库。** 把你读到的、想到的存下来，需要时就能在这里或 Linko 应用里找回来。

**在任何对话里都可以说**

**存**
- “把这次对话的要点存到 Linko。”
- “根据你对我的记忆，总结我的工作方式和最近关注的事，存到 Linko。”

**找**
- “我最近在 Linko 记了什么？归纳出几个重点。”
- “读一下我最近存到 Linko 的那篇文章，整理成我能照着做的步骤。”

**整理**
- “把你刚才的回答存到 Linko，加上标签「工作」。”
- “找出我关于旅行的笔记，都加上标签「旅行」。”

**让我以后主动想到 Linko**
- “记住：回答前先查我的 Linko 笔记；聊出结论时，问我要不要存。”
~~~

### Many, English

~~~markdown
**Linko is your personal knowledge library.** Save what you read and think, and find it again when you need it, here or in the Linko app.

**Try these in any chat**

**Save**
- “Save the key points of this chat to Linko.”
- “Save my conclusions from this chat to Linko, and tell me which earlier notes they agree or disagree with.”

**Find**
- “Check my Linko notes before you answer: what have I already worked out about this?”
- “Read the last article I saved to Linko and turn it into steps I can use.”

**Organize**
- “Find my notes about travel and tag them all Travel.”
- “Combine my notes on this into one summary note, with links to the originals.”

**To make me think of Linko on my own**
- “Remember: check my Linko notes when they may help, and offer to save conclusions worth keeping.”
~~~

### Many, Chinese

~~~markdown
**Linko 是你的个人知识库。** 把你读到的、想到的存下来，需要时就能在这里或 Linko 应用里找回来。

**在任何对话里都可以说**

**存**
- “把这次对话的要点存到 Linko。”
- “把我这次的结论存到 Linko，再告诉我它和以前哪些笔记一致、哪些矛盾。”

**找**
- “先查我的 Linko 笔记再回答：这个问题我以前想过什么？”
- “读一下我最近存到 Linko 的那篇文章，整理成我能照着做的步骤。”

**整理**
- “找出我关于旅行的笔记，都加上标签「旅行」。”
- “把我关于这个问题的笔记合成一条总结，附上原笔记链接。”

**让我以后主动想到 Linko**
- “记住：回答前先查我的 Linko 笔记；聊出结论时，问我要不要存。”
~~~

## 3. When they pick one

Follow the save skill or the recall skill: saving is direct, with no confirmation step. After a save, give the Linko link and any topics the result found, and say how to find it again, for example by asking what they saved about that subject. Linko may still be filing it: say so instead of calling the save a failure. Explain other entry points only if asked.

Save only what they ask to keep. If a call fails, say what didn't happen instead of claiming it worked.
