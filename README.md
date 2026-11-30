# 女娲补天 · nuwa-mends-the-sky

> 把一堆乱的期末资料，变成**一门课一次**的突击复习包：Markdown 笔记库 + 专题卡 + 自测闭环 + 冲刺摘要。

一个给 AI Agent 用的**半自动应试复习工作流**技能（Skill）。不是押题机，也不是"万能学习助手"——它管的是一件事：**你手里有课件、讲义、教材、作业、题库、往年题，但离考试没几天了，怎么把它们压成能直接背、直接做、直接查错的东西。**

- 仓库地址：<https://github.com/Mushen-alt/nuwa-mends-the-sky-skill>
- 支持环境：DeepSeek Harness（DSH）、Codex 等能读取 `SKILL.md` 的 Agent
- 许可证：MIT
- 版本：V0.1

---

## 一、装完它能干什么

### 1. 把一锅粥的资料按课程归档
一个文件夹里混着 5 门课的 PPT、PDF、题库、图片也能处理：按文件名 / 标题 / 目录名 / 内容做粗分组，每组标 `high / medium / low` 置信度；**文件模式下真的建文件夹**，低置信的丢进 `to-confirm/`，而不是只在回复里写一句"我猜这是高数"。

### 2. 先定节奏，再动手
开工前先问两件事：**先做哪门课**、**几号考**。然后按剩余时间切三档：

| 模式 | 适用 | 策略 |
| --- | --- | --- |
| 7 天 | 还有一周 | 全面铺开 + 间隔复习 |
| 3 天 | 还有两三天 | 压缩到高价值主题，复习多于扩展 |
| 24 小时 | 明天就考 | 极限压缩，只保留骨架 / 薄弱点 / 一轮自测 / 最后速览 |

没给日期不会瞎猜：会先问，问不到才用临时档位，并说明"日期确定后要改"。

### 3. 先搭课程骨架，再压缩内容
按 大纲 → 教材目录 → 老师划的重点 → 课件章节结构 → 权威网页 的顺序建 `课程 → 章 → 大主题 → 子主题` 层级。**骨架没立起来之前不写自由摘要。**

### 4. 证据分级（这是它最值钱的地方）
| 优先级 | 证据 |
| --- | --- |
| 1 | 老师给的课件、重点、真题 |
| 2 | 你的教材、作业、题库 |
| 3 | 同校同课的开放题库 / 往年题仓库 |
| 4 | 官方 / 出版社 / 权威课程页面 |
| 5 | 通用 GitHub 讲义（只作讲解增强，不改考试范围） |

证据弱就明说"证据不足"，并**降级**依赖它的输出，不会把"通用 GitHub 讲解"说成"必考点"。

### 5. 学校定向搜题库
你报学校名，它会去 GitHub / 公开页面搜**同校同课**的往年题、题库、作业，并记录：仓库 URL、匹配证据、年份学期、课程名/代码、材料类型（final/midterm/homework/quiz）。同校仓库和老师材料冲突时，**以老师材料为准**，仓库降为次要证据。

### 6. 产出"能直接复习"的专题卡，而不是目录
每个难点一张专题卡，必须回答四件事：**背什么 / 怎么做 / 常见错误 / 怎么自测**。常规结构：

```text
课程名/
├─ materials/          # 原始资料
├─ index.md            # 导航 + 资料清单 + 更新记录
├─ 核心骨架.md
├─ 自测与错因.md
└─ 冲刺摘要.md
```

笔记用 Cornell 式折叠问答块（问题在外、参考答案和得分点折在 `<details>` 里），天生适合闭卷先回忆再对答案。

### 7. 该画图的时候画图
重积分区域、曲线积分方向、曲面积分法向、向量场、坐标变换、离散数学的图和关系——用 ASCII 草图 / Mermaid / 表格 / 投影-法向描述来降低理解成本。只画有用的，不画装饰图。

### 8. 自测闭环 + 薄弱点定位（不假装会判分）
1. 一轮给 4–5 题 → 2. 你闭卷答 → 3. 展开参考答案和得分点 → 4. 你自评 `know / partial / dont know` → 5. 它按自评继续追问，定位卡在哪一层：

- 定义不会 / 公式记不住 / 题型认不出 / 步骤不稳

连续 3 题 `dont know` 会**熔断**：停止加题，把你送回对应专题卡重建，之后再换一批题。

### 9. 资料更新时增量改，不全量重做
新文件进来先跟已有清单比对，标 `new / replacement / possible duplicate / to confirm`，只改受影响的笔记和自测，并在 `index.md` 记一笔改了什么、结论置信度升了还是降了。

### 10. 下次接着用
再开会话说"接着复习高数"，它优先读 `index.md`：重出更短的冲刺表、新的一轮自测、只打薄弱点、把长笔记改成考前速看提示、把抽象解释换成更好记的解题模板。

---

## 二、它明确不做的事

- 不押题，不保证"必考"
- 不假装自动判分（证明对不对、推导细错、文科给分，都只给参考，最终你自评）
- 证据不足时不用权威口吻包装猜测
- 一次只处理一门课，不会先把 5 门课的复习包全生成出来
- 不把一门课拆成几十个难导航的小文件，也不把所有东西塞进一个超长文件（除非 24 小时模式）
- 不把"战略性放弃"当建议——除非有真题分布 / 老师说法 / 你本人明确决定这类证据

---

## 三、安装

技能目录（按你的 Agent 二选一）：

| Agent | 技能目录 |
| --- | --- |
| DeepSeek Harness (DSH) | `%USERPROFILE%\.agents\skills\`（macOS/Linux：`~/.agents/skills/`） |
| Codex | `%USERPROFILE%\.codex\skills\`（`~/.codex/skills/`） |

### 方式 A：一键脚本（推荐）

Windows：

```powershell
git clone https://github.com/Mushen-alt/nuwa-mends-the-sky-skill.git
cd nuwa-mends-the-sky-skill
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1              # 装到 DSH
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1 -Codex       # 同时装到 Codex
```

macOS / Linux：

```bash
git clone https://github.com/Mushen-alt/nuwa-mends-the-sky-skill.git
cd nuwa-mends-the-sky-skill
sh ./scripts/install.sh                 # 装到 ~/.agents/skills
sh ./scripts/install.sh ~/.codex/skills # 装到指定目录
```

### 方式 B：手动复制

把本仓库里的 `nuwa-mends-the-sky/` 整个文件夹复制到上面的技能目录，目录名保持 `nuwa-mends-the-sky`。

### 验证

重启 Agent / 新开会话，让它"列出可用技能"，能看到 `nuwa-mends-the-sky` 即成功；也可以直接说：

```text
使用 $nuwa-mends-the-sky 帮我准备期末复习
```

### 卸载

删掉技能目录下的 `nuwa-mends-the-sky` 文件夹即可。

---

## 四、怎么用：一段话起手

```text
使用 $nuwa-mends-the-sky。
我把高数、思政、离散数学的资料都放在 D:\...\复习 里了，一个文件夹混着放。
学校是 XX 大学。高数 7 月 1 日考，思政 7 月 3 日，离散 7 月 5 日。
先只处理高等数学 A。
```

它接下来的正常动作是：确认文件模式/纯对话模式 → 确认考试时间 → 只处理高数 → 建课程文件夹归档资料 → 建证据化课程骨架 → 必要时搜同校题库 → 出专题卡 + 自测 + 冲刺摘要。

**常用触发词**：期末复习、突击、复习资料整理、课件整理、自测、往年题、错题、考前速看。

**后续追加任务**（都不需要重做全部）：
- "把高数笔记压成一页速看"
- "再出一轮自测，只考曲线积分"
- "我只错在步骤不稳，给我解题模板"
- "新加了一份老师习题，更新一下"

---

## 五、仓库结构

```text
nuwa-mends-the-sky-skill/
├─ README.md                              # 本文件
├─ LICENSE                                # MIT
├─ .gitignore
├─ scripts/
│  ├─ install.ps1                         # Windows 安装脚本
│  └─ install.sh                          # macOS / Linux 安装脚本
└─ nuwa-mends-the-sky/                    # ← 复制这个文件夹就是技能本体
   ├─ SKILL.md                            # 技能主逻辑（工作流、规则、边界）
   ├─ agents/
   │  └─ openai.yaml                      # 展示名 / 简短描述 / 默认提示
   └─ references/
      └─ output-conventions.md            # 文件命名、布局、时间模式压缩、块格式
```

---

## 六、来源与许可

- 技能原始内容来自 GitHub 仓库 `cxs885187-create/--skill`（nuwa-mends-the-sky，MIT）。
- 本仓库只做**分发封装**：保留技能内容一致，补充中英文安装脚本、离线可读的说明与目录约定，方便 clone 即装。
- 许可证：MIT，见 [LICENSE](./LICENSE)。

如果原仓库更新了技能内容，同步方式：

```bash
# 在原仓库根目录
cp -r nuwa-mends-the-sky/SKILL.md nuwa-mends-the-sky/references nuwa-mends-the-sky/agents <本仓库>/nuwa-mends-the-sky/
```
