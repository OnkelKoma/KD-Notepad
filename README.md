<div align="center">

# 📝 KD-Notepad

**Write a note, tear it off and hand it over. Real paper items for ox_inventory.**

Your character takes out a notepad and pencil and writes. The page becomes its own `note` item that can be given, dropped, stored in a stash or found on a body later.

![FiveM](https://img.shields.io/badge/FiveM-cerulean-f40552?style=flat-square)
![Lua](https://img.shields.io/badge/Lua-5.4-2C2D72?style=flat-square&logo=lua)
![ox_inventory](https://img.shields.io/badge/ox__inventory-required-1e1e1e?style=flat-square)
![QBox](https://img.shields.io/badge/QBox-works-6c5ce7?style=flat-square)
![QBCore](https://img.shields.io/badge/QBCore-works-d63031?style=flat-square)
![ESX](https://img.shields.io/badge/ESX-works-0984e3?style=flat-square)
![License](https://img.shields.io/badge/license-MIT-green?style=flat-square)

<img src="docs/images/preview.png" alt="A spiral notepad with a handwritten note, a signature and the tear off button" width="720">

</div>

---

## ✨ Features

- **Handwritten notes on lined paper.** A heading, up to 800 characters and an optional signature with your character's name.
- **Every page is a real item.** The text is stored in the item's metadata, and the inventory tooltip shows the first line. Give it, plant it, lose it.
- **Pads run out.** A new pad has 20 pages, and the item shows how many are left (set `Config.Pages = 0` for endless pads).
- **Animation and props.** You hold a pad and pencil while writing, and a sheet of paper while reading.
- **Server-checked.** The server checks the slot, the length, pages left, room in the inventory and a cooldown.
- **Works with any framework** that uses ox_inventory (ESX, QBCore, Qbox). Signatures use the character name.
- **Danish and English** included. **0.00 ms idle.**

---

## 🚀 Installation

1. Download the [latest release](../../releases/latest), extract it and rename the folder to `kd_notepad`.
2. Add `ensure kd_notepad` to your `server.cfg` after `ox_inventory`.
3. Add the items to `ox_inventory/data/items.lua`:
   ```lua
   ['notepad'] = {
       label = 'Notesblok',
       weight = 100,
       stack = false,
       client = { export = 'kd_notepad.useNotepad' },
   },
   ['note'] = {
       label = 'Seddel',
       weight = 5,
       stack = false,
       client = { export = 'kd_notepad.readNote' },
   },
   ```
4. Put `notepad` in a shop, and you're done.

---

## ⚙️ Configuration

```lua
Config.Locale    = 'da'    -- 'da' or 'en'
Config.Pages     = 20      -- pages in a new pad (0 = endless)
Config.MaxTitle  = 40
Config.MaxText   = 800
Config.AllowSign = true    -- sign with the character name
Config.Cooldown  = 3       -- seconds between pages
```

Animations and props are in `Config.Anim`.

---

## ❓ FAQ

<details>
<summary><b>Can players fake someone else's signature?</b></summary>

No. The signature is added by the server from the writer's own character name. They can of course still write any name in the text, just like in real life.
</details>

<details>
<summary><b>Where is the text stored?</b></summary>

In the `note` item's metadata in ox_inventory, so it follows the item everywhere and needs no extra database table.
</details>

---

## 📝 License

[MIT](LICENSE). Use it, change it, ship it. Credit is appreciated but not required.

<div align="center">

If you like it, a ⭐ on GitHub is much appreciated!

<sub>Made by <a href="https://komadev.dk">Koma Development</a> · <a href="https://discord.gg/komadev">discord.gg/komadev</a></sub>

</div>

## What's new in 1.0.1

- Built-in update check: the server console and admins are told when a new version is out
