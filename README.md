# 《天阙Ⅱ》（大闹天宫）· UE 5.9 实机游戏

基于 Unreal Engine 5.9 制作的 3D 动作实机游戏，包含三章完整战斗体验：
- **十万天兵 · 五阵同构**：地面阵战与主选章入口
- **南天门 · 大战杨戬**：南天门单挑与御道传承剧情衔接
- **雷殿 · 四王压境**：空中大战与近战防遮挡、棍法方向、精英盔甲细节及音效升级

---

## 🎮 立即下载并游玩（macOS Apple Silicon 独立版，无需安装 UE）

> **系统要求**：macOS 14+，Apple Silicon（M1 / M2 / M3 / M4），建议 16GB+ 内存。  
> **安装包体积**：约 **6.30 GB**（分 4 个分卷上传于 GitHub Releases，保持原版画质无降级）。

### 方式一：终端一行命令自动下载、校验并解压（推荐）

打开 macOS「终端」，粘贴执行：

```bash
curl -fsSL https://raw.githubusercontent.com/huangbai-AI/tianque-ii/main/install_macos.sh | bash
```

完成后会自动打开 `~/Desktop/Tianque-II/Tianque-II-macOS`，双击其中的 **`开始游戏-天阙Ⅱ.command`** 即可直接游玩。

### 方式二：浏览器手动下载 Release 分卷

1. 前往 [**Releases · v1.0.0**](https://github.com/huangbai-AI/tianque-ii/releases/tag/v1.0.0)，将所有 `Tianque-II-macOS-v1.0.0.tar.gz.part_*`、`SHA256SUMS.txt` 和 `合并解压-天阙Ⅱ.command` 下载到**同一个文件夹**。
2. 双击 **`合并解压-天阙Ⅱ.command`**（若系统提示安全限制，可在终端运行 `xattr -dr com.apple.quarantine . && ./合并解压-天阙Ⅱ.command`）。
3. 解压完成后，进入 `Tianque-II-macOS`，双击 **`开始游戏-天阙Ⅱ.command`** 即可启动！

### 命令行启动选项

```bash
# 全屏启动
python3 launch_tianque.py --fullscreen

# 自定义分辨率
python3 launch_tianque.py --res 1920x1080

# 直接跳章进入（ground / nantian / air）
python3 launch_tianque.py --chapter nantian
```

---

## 🕹️ 基础操作

- `WASD`：移动
- `鼠标移动`：视角 / 朝向
- `鼠标左键`：轻击连段
- `鼠标右键`：重击 / 蓄力
- `空格`：跳跃 / 翻滚闪避
- `ESC`：暂停 / 返回选章界面

---

## 📦 最终版源码与工程资产

本仓库将同步补充最终版 UE 5.9 C++ 源码、配置与工程资产（不含过程历史与缓存目录）。
