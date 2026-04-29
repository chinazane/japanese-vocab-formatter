# Category System

This document explains how the Japanese Vocabulary Formatter categorizes words.

## Category List

### 🏢 场所·设施 (Places & Facilities)

**Keywords**: places where services are provided

**Examples**:
- デパート (department store)
- ぎんこう (bank)
- ゆうびんきょく (post office)
- びょういん (hospital)
- ホテル (hotel)
- レストラン (restaurant)
- きっさてん (coffee shop)

---

### 🏗️ 建筑物·位置 (Buildings & Locations)

**Keywords**: buildings, architectural features, locations within buildings

**Examples**:
- ビル (building)
- たてもの (building)
- いりぐち (entrance)
- トイレ (toilet)
- うりば (counter, sales floor)

---

### 👔 物品 (Items)

**Keywords**: physical objects, goods, possessions

**Examples**:
- ふく (clothes)
- コート (coat)
- ほん (book)
- えんぴつ (pencil)
- カメラ (camera)
- デジカメ (digital camera)

---

### 🍽️ 食物 (Food)

**Keywords**: food and drinks

**Examples**:
- サラダ (salad)
- サンドイッチ (sandwich)
- コーヒー (coffee)

---

### 🌍 国家·地图 (Countries & Maps)

**Keywords**: countries, geographic locations, maps

**Examples**:
- くに (country)
- にほん (Japan)
- ちゅうごく (China)
- ちず (map)

---

### 📍 方位 (Directions)

**Keywords**: directional words, relative positions

**Examples**:
- となり (next to)
- しゅうへん (vicinity)
- ちか (underground)
- うえ (above)
- した (below)

---

### 📅 时间 (Time)

**Keywords**: time expressions, days, periods

**Examples**:
- きょう (today)
- あした (tomorrow)
- すいようび (Wednesday)
- けさ (this morning)
- ごご (afternoon)

---

### 🔁 代词 (Pronouns)

**Annotation**: `[代]`

**Examples**:
- ここ (here)
- そこ (there)
- あそこ (over there)
- こちら (this way)
- それ (that)

---

### ❓ 疑问词 (Interrogatives)

**Annotation**: `[疑]`

**Examples**:
- どこ (where)
- なに (what)
- だれ (who)
- どちら (which)
- いくら (how much)

---

### 💬 感叹词 (Interjections)

**Annotation**: `[叹]`

**Examples**:
- あのう (um, excuse me)
- わあ (wow)
- えっ (huh)

---

### 🌏 专有名词 (Proper Nouns)

**Annotation**: `[专]`

**Examples**:
- とうきょう (Tokyo)
- シャンハイ (Shanghai)
- ながしま (Nagashima)

---

### 🔢 数字·量词 (Numbers & Counters)

**Keywords**: numbers, counters, classifiers

**Examples**:
- ひゃく (hundred)
- せん (thousand)
- まん (ten thousand)
- ～えん (yen)
- ～かい (floor counter)

---

### 🔤 接头词·量词 (Prefixes & Counters)

**Examples**:
- お～ (honorific prefix)
- ～さん (Mr./Ms. suffix)
- ～階 (floor counter)
- ～曜日 (day of week)

---

## Categorization Logic

### Priority Order

1. **Annotation-based** - If word has `[代]`, `[疑]`, `[叹]`, `[专]`, categorize by annotation
2. **Semantic-based** - Analyze meaning and assign to appropriate category
3. **Default** - If unclear, place in most general applicable category

### Multi-category Words

Some words could fit multiple categories. Use primary meaning:

- レストラン: 🏢 场所·设施 (not 🍽️ 食物)
  - It's a place, not food itself

- きょうしつ: 🏗️ 建筑物·位置 (or 🏫 学习场所)
  - Could be learning place or building location

### Context Matters

Category assignment considers:
1. **Part of speech** from annotation
2. **Semantic field** from Chinese translation
3. **Common usage** in Japanese language learning

---

## Adding New Categories

To add a new category:

1. Choose appropriate emoji icon
2. Create bilingual header (Chinese/English)
3. Define keyword patterns
4. Add to categorization logic
5. Create examples
6. Update documentation
7. Add tests

---

## Examples by Category

See [`examples/`](../examples/) directory for complete formatted examples showing all categories in action.
