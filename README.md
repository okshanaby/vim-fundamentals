# Vim Fundamentals — Notes & Exercises

My notes and worked exercises from the **Vim Fundamentals** course by [**ThePrimeagen**](https://x.com/ThePrimeagen) (ex-Netflix engineer) on [master.dev](https://master.dev/courses/vim-fundamentals/).

It covers how to move, edit, and search text with the keyboard, how to configure Vim with a `.vimrc`, how to use plugins and macros, and how to write a small plugin of your own.

- 📚 **Course:** https://master.dev/courses/vim-fundamentals/
- 🎥 **Instructor:** [ThePrimeagen](https://x.com/ThePrimeagen)
- ✅ **Status:** course completed

---

## What's inside

Each numbered folder is one section of the course. Inside, the files follow the lesson order and come in two types:

- **`NN. Title.md`**: my notes for the lesson, with the key commands, examples, and takeaways.
- **`NN. Title - Exercise.md`**: the practice task for that lesson. Some lessons have no exercise.

| Section | Topic | Highlights |
| --- | --- | --- |
| **01. Introduction** | Why Vim | The `ed` and `ex` history, why keyboard-driven editing pays off, Vim terminology |
| **02. Vim Basics** | Core editing | Opening Vim, navigation, deleting, yanking, pasting, visual mode, insert mode |
| **03. Customization** | Making Vim yours | View settings, `.vimrc`, NetRW file browsing, remaps, marks, alternate file and jumplist |
| **04. Plugins** | Extending Vim | Plugin managers, quickfix, search and replace, macros, registers |
| **05. Text Manipulation** | Advanced editing | Advanced motions (horizontal, vertical, jump, delete, select), writing my first plugin |

### Exercises

- **`02. Vim Basics/`**: navigation, delete/yank/paste and visual mode, and insert mode.
- **`03. Customization/01. Customizing Vim View - Exercise.js`**: customizing the view settings.
- **`04. Plugins/`**: search and replace, macros, and registers.
- **`05. Text Manipulation/exercise.md`**: the text manipulation exercise.

---

## Key concepts covered

- **Modes**: normal, insert, visual, and command-line, and how to move between them.
- **Motions and operators**: combining verbs such as delete, yank, and change with motions and counts.
- **Configuration**: making settings persist with `.vimrc`, and remapping keys.
- **Navigation**: file browsing with NetRW, marks, the alternate file, and the jumplist.
- **Search and replace**, and using the quickfix list for results.
- **Macros and registers** for recording and reusing edits.
- **Plugins**: installing them, and writing a small one in `plugin/`.

---

## My setup

The `.vimrc` in this repo is my own configuration. It includes:

- Line numbers, relative line numbers, and a scroll offset of 12 lines.
- Four-space indentation with spaces instead of tabs.
- A system clipboard setting, so yanks and pastes use the system clipboard.
- Plugins managed with [vim-plug](https://github.com/junegunn/vim-plug): fzf, fzf.vim, and everforest.
- Leader key `<Space>`, with mappings for saving, quitting, file search, grep, window movement, and moving selected lines up and down.

Note that the color scheme detection calls `gsettings`, which only works on GNOME-based desktops. Remove that block on other systems.

### Plugin

`plugin/my-first-vim-plugin/plugin.vim` defines a `Scratch(cmd)` function. It opens a scratch buffer and fills it with the output of a shell command.

To load it, the `.vimrc` expects the plugin at `~/Projects/plugin/my-first-vim-plugin`. Update that path if the repo lives somewhere else.

### Practice playground

`vim-nav-playground/` is a separate git repository with a small C, TypeScript, and header-file project. Use it to practice navigation and search across files.

---

## How to read these notes

There is nothing to install for the notes. Everything is Markdown.

```sh
git clone https://github.com/okshanaby/vim-fundamentals.git
cd vim-fundamentals
```

For each lesson, read the notes first, then try the exercise in a scratch directory before checking your result.

> The notes build on each other, so read them section by section.

---

## Acknowledgements

All credit for the course material goes to **ThePrimeagen** and **master.dev**. This repository is my personal study log while taking the course.
