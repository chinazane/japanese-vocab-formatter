# 📘 Japanese Vocabulary Formatter

A Claude Code skill that automatically formats Japanese vocabulary lists into clean, categorized markdown documents with romaji pronunciation.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Claude Code](https://img.shields.io/badge/Claude-Code-blue.svg)](https://claude.ai/claude-code)

## ✨ Features

- 📝 **Auto-categorization** - Intelligently groups words by semantic meaning (places, time, items, etc.)
- 🔤 **Romaji generation** - Adds pronunciation guides with dot separators (e.g., `ga·kkou`)
- 🎯 **Format preservation** - Keeps exact word order and annotations `[名]`, `[代]`, `[疑]`
- 💪 **Bold formatting** - Makes Japanese terms stand out with bold markdown
- 📊 **Clean structure** - Organized sections with emoji icons and bilingual headers
- 🖼️ **Image support** - Works with text input or screenshots of vocabulary

## 🚀 Quick Start

### Installation

1. Copy the skill file to your Claude Code skills directory:
```bash
cp format-japanese-vocab.skill ~/.claude/skills/
```

2. The skill is now available in Claude Code!

### Usage

Simply provide vocabulary data to Claude Code:

**Text input:**
```
デパート　[名]　百货商店
ぎんこう（銀行）　[名]　银行
ここ　[代]　这里，这儿
```

**Or share an image** with vocabulary and ask Claude to format it.

### Output

```markdown
## 🏢 场所·设施（Places & Facilities）

**デパート [名]** — 百货商店
de·paa·to

**ぎんこう（銀行） [名]** — 银行
gin·kou

## 🔁 代词（Pronouns）

**ここ [代]** — 这里，这儿
ko·ko
```

## 📚 Examples

### Example 1: Basic Nouns

**Input:**
```
がっこう（学校）　[名]　学校
せんせい（先生）　[名]　老师
ほん（本）　[名]　书
```

**Output:** See [`examples/example1-nouns.md`](examples/example1-nouns.md)

### Example 2: Mixed Categories

**Input:**
```
レストラン　[名]　餐馆
きょう（今日）　[名]　今天
ここ　[代]　这里
なに（何）　[疑]　什么
```

**Output:** See [`examples/example2-mixed.md`](examples/example2-mixed.md)

### Example 3: Complete Lesson

Full Lesson 3 vocabulary with all categories.  
**Output:** See [`examples/example3-lesson3.md`](examples/example3-lesson3.md)

## 🎯 Categories

The skill automatically categorizes vocabulary into:

| Icon | Category | Description |
|------|----------|-------------|
| 🏢 | 场所·设施 | Places & Facilities (デパート, 銀行, etc.) |
| 🏗️ | 建筑物·位置 | Buildings & Locations (ビル, 入り口, etc.) |
| 👔 | 物品 | Items (服, カメラ, etc.) |
| 🍽️ | 食物 | Food (サラダ, サンドイッチ, etc.) |
| 🌍 | 国家·地図 | Countries & Maps |
| 📍 | 方位 | Directions (となり, 周辺, etc.) |
| 📅 | 时间 | Time (今日, 水曜日, etc.) |
| 🔁 | 代词 | Pronouns (ここ, そこ, あそこ, etc.) |
| ❓ | 疑问词 | Interrogatives (どこ, 何, 誰, etc.) |
| 💬 | 感叹词 | Interjections (あのう, etc.) |
| 🌏 | 专有名词 | Proper Nouns (上海, 東京, etc.) |
| 🔢 | 数字·量词 | Numbers & Counters |

## 🔧 How It Works

1. **Parse input** - Extracts Japanese word, annotation `[名]/[代]`, Chinese meaning
2. **Generate romaji** - Converts hiragana/katakana to romanization with dots
3. **Categorize** - Groups by semantic meaning (places, time, pronouns, etc.)
4. **Format** - Creates clean markdown with bold terms and proper spacing
5. **Output** - Saves to structured lesson file

## ✅ Testing

Run the test suite:

```bash
cd tests
./run-tests.sh
```

The tests verify:
- ✓ Romaji generation accuracy
- ✓ Category assignment logic
- ✓ Format preservation
- ✓ Word order maintenance
- ✓ Annotation handling

See [`tests/`](tests/) directory for test cases.

## 📖 Use Cases

### For Students
- Quickly format vocabulary from textbooks
- Create study flashcards with romaji
- Organize vocabulary by topic
- Build personal vocabulary notebooks

### For Teachers
- Prepare clean vocabulary lists for students
- Standardize formatting across lessons
- Generate study materials quickly
- Create categorized review sheets

### For Self-Learners
- Process vocabulary from various sources
- Maintain organized study notes
- Track progress through lessons
- Create custom study materials

## 🎓 Supported Input Formats

### Format 1: Standard
```
word　[type]　meaning
```

Example:
```
デパート　[名]　百货商店
```

### Format 2: With Kanji
```
hiragana（kanji）　[type]　meaning
```

Example:
```
ぎんこう（銀行）　[名]　银行
```

### Format 3: From Images
- Screenshots of textbooks
- Photos of vocabulary lists
- Digital textbook pages

## 📝 Development

### Project Structure
```
japanese-vocab-formatter/
├── format-japanese-vocab.skill   # Main skill file
├── README.md                      # This file
├── LICENSE                        # MIT License
├── examples/                      # Example outputs
│   ├── example1-nouns.md
│   ├── example2-mixed.md
│   └── example3-lesson3.md
├── tests/                         # Test suite
│   ├── run-tests.sh
│   ├── test-data.txt
│   └── expected-output.md
└── docs/                          # Additional documentation
    ├── ROMAJI_RULES.md
    └── CATEGORIES.md
```

### Contributing

Contributions welcome! Please:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Test your changes
4. Commit with clear messages
5. Push and create a Pull Request

### Adding New Categories

Edit the skill file and add your category mapping in the categorization logic. Update documentation and tests accordingly.

## 📄 License

MIT License - see [LICENSE](LICENSE) file for details

## 🙏 Acknowledgments

- Built for [Claude Code](https://claude.ai/claude-code)
- Inspired by 标准日本语 (Standard Japanese) textbook format
- Romaji follows Hepburn romanization system

## 📬 Contact

- **Issues**: [GitHub Issues](https://github.com/chinazane/japanese-vocab-formatter/issues)
- **Discussions**: [GitHub Discussions](https://github.com/chinazane/japanese-vocab-formatter/discussions)

## 🌟 Star History

If you find this useful, please star the repository!

---

**Made with ❤️ for Japanese learners everywhere**

がんばってください！🌸
