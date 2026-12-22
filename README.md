<div align="center">

<h1>PDF-Translation</h1>

**Công cụ AI Agent dịch tài liệu PDF tiếng Anh sang tiếng Việt, xuất đồng thời HTML và PDF, giữ hình ảnh và bảng biểu.**
Không cần cài thêm phần mềm: mở thư mục trong Agent là dùng được.

<br />

<img src="docs/social-preview.png" alt="PDF-Translation: dịch PDF tiếng Anh sang tiếng Việt, giữ hình ảnh và bố cục từng trang" width="720" />

<br />

![Platform](https://img.shields.io/badge/nền_tảng-Windows_x64-0078D6?style=for-the-badge&logo=windows&logoColor=white)
![Agents](https://img.shields.io/badge/agent-Antigravity_%7C_Claude_Code_%7C_OpenCode-7c3aed?style=for-the-badge)
![Python](https://img.shields.io/badge/Python-3.12.7-3776AB?style=for-the-badge&logo=python&logoColor=white)
![PyMuPDF](https://img.shields.io/badge/PyMuPDF-MuPDF-1F4E8C?style=for-the-badge)
![ONNX](https://img.shields.io/badge/ONNX_Runtime-Egret_Medium-005CED?style=for-the-badge&logo=onnx&logoColor=white)
![License](https://img.shields.io/badge/license-MIT-22c55e?style=for-the-badge)

<br />

[✨ Tính năng](#-tính-năng) •
[🔍 Minh họa](#-minh-họa) •
[💻 Yêu cầu hệ thống](#-yêu-cầu-hệ-thống) •
[🚀 Bắt đầu nhanh](#-bắt-đầu-nhanh) •
[🧰 Công nghệ](#-công-nghệ) •
[🔧 Dựng lại công cụ](#-dựng-lại-công-cụ) •
[📁 Cấu trúc thư mục](#-cấu-trúc-thư-mục) •
[📚 Tài liệu](#-tài-liệu)

</div>

<br />

---

## ✨ Tính năng

|     | Tính năng                | Mô tả                                                                                   |
| :-: | ------------------------ | --------------------------------------------------------------------------------------- |
| 📖  | **Dịch PDF**             | Tiếng Anh sang tiếng Việt, xuất đồng thời HTML và PDF (HTML thường hiển thị tốt hơn)    |
| 🖼️  | **Tách hình tự động**    | Mô hình bố cục Egret Medium (ONNX, chạy trên CPU) tìm hình và sơ đồ, kể cả với PDF scan |
| 🧩  | **Hai chế độ trình bày** | Mặc định một cột dễ đọc; yêu cầu "bảo toàn thiết kế/layout" để giữ bố cục từng trang    |
| 📚  | **Chế độ Sách**          | Dành cho sách, giáo trình, chương: khổ trang cố định, ngắt trang theo nội dung đã dịch  |
| 🧵  | **Tài liệu dài**         | Dịch theo khúc bằng subagent, có lập kế hoạch khúc và kiểm tra toàn vẹn bản dịch        |
| ✅  | **Tự kiểm tra**          | Auto-QA cho HTML đầu ra và vòng kiểm tra dàn trang bằng ảnh trước khi giao              |
| 🔁  | **Không ghi đè**         | Dịch lại cùng một tệp sẽ tự thêm hậu tố `_2`, `_3`...                                   |

> Giới hạn an toàn: tối đa **300 trang** và **1.000 hình** cho mỗi tệp PDF. Với sách hoặc tài liệu dài hơn, nên tách theo chương trước khi dịch.

---

## 🔍 Minh họa

Trang 60 của sách gốc (bên trái) có chữ, ba hình con a/b/c, danh sách đánh chữ cái và công thức. Bản dịch giữ bố cục (bên phải) đặt cùng các khối đó: hình giữ nguyên ảnh gốc kèm dòng "Nhãn trên hình", danh sách a/b/c và công thức MathJax.

<p align="center">
  <img src="docs/so-sanh-trang.png" alt="So sánh trang 60 bản gốc và bản dịch giữ bố cục" width="860" />
</p>

> Trang minh họa lấy từ chương 3 của sách đã dịch trong thử nghiệm. Muốn thử với tài liệu của bạn, đặt PDF vào `input/` rồi yêu cầu bảo toàn thiết kế/layout.

---

## 💻 Yêu cầu hệ thống

**Máy người dùng:**

| Thành phần                   | Yêu cầu                                                                             |
| ---------------------------- | ----------------------------------------------------------------------------------- |
| **Hệ điều hành**             | Windows 10 hoặc 11, **64-bit (x64)**                                                |
| **PowerShell**               | Windows PowerShell 5.1 (có sẵn) hoặc PowerShell 7+                                  |
| **Dung lượng**               | Khoảng 220 MB sau khi giải nén (gồm PyMuPDF, ONNX Runtime và mô hình Egret ~75 MB)  |
| **Phần cứng**                | CPU phổ thông, không cần GPU; tách ảnh khoảng 1 giây/trang                          |
| **Trình duyệt** _(tùy chọn)_ | Microsoft Edge hoặc Google Chrome, để xuất PDF. Không có thì vẫn có tệp `*_vi.html` |
| **Agent**                    | Một trong: Antigravity, Claude Code (tab Code trong ứng dụng desktop), OpenCode     |

**Máy phát triển** _(chỉ khi dựng lại công cụ)_:

| Thành phần | Yêu cầu                                                                             |
| ---------- | ----------------------------------------------------------------------------------- |
| **Python** | 3.12.7 đúng phiên bản, kèm các gói đã ghim trong `tools/src/requirements-build.txt` |

---

## 🚀 Bắt đầu nhanh

1. Giải nén hoặc sao chép thư mục `PDF-Translation` vào nơi làm việc. Nếu thấy tệp `AGENTS.md` ở gốc là đã đúng thư mục.
2. Mở thư mục trong Agent:
   - **Antigravity:** `Workspace > Create Project > Add Folder`, chọn thư mục `PDF-Translation`.
   - **Claude Code:** mở thư mục và chấp nhận hộp thoại tin cậy (để quyền trong [`.claude/settings.json`](./.claude/settings.json) có hiệu lực).
   - **OpenCode:** mở thư mục trong OpenCode trên Windows.
3. Đặt tệp PDF vào `input/` nếu tệp lớn hơn 10 MB (giới hạn tải lên từ khung chat của Antigravity). Tệp nhỏ có thể kéo thả vào khung chat.
4. Gõ yêu cầu dịch:

| Yêu cầu                                                               | Kết quả                           |
| --------------------------------------------------------------------- | --------------------------------- |
| `Dịch input/bao-cao.pdf sang tiếng Việt.`                             | Bản đọc một cột, ở cả HTML và PDF |
| `Dịch input/bao-cao.pdf sang tiếng Việt và bảo toàn thiết kế/layout.` | Bản giữ bố cục từng trang         |

> Chế độ giữ bố cục tốn token hơn đáng kể (khoảng gấp đôi), chỉ nên dùng khi cần.

**Lưu ý:**

- Với Antigravity, chế độ **Turbo** giảm số lần xác nhận lệnh, nhưng chỉ nên dùng với PDF từ nguồn tin cậy.
- Nếu thư mục nằm trong vùng đồng bộ đám mây (OneDrive, Google Drive, Dropbox), bật tùy chọn giữ tệp ngoại tuyến để `extract_assets.exe` nạp đủ thư viện và mô hình.

---

## 🧰 Công nghệ

<table>
  <tr>
    <th align="left" width="130">Tầng</th>
    <th align="left">Công nghệ</th>
    <th align="left">Dùng để</th>
  </tr>
  <tr>
    <td><b>🤖 Điều phối</b></td>
    <td>AGENTS.md, skill Markdown, bộ chuyển đổi cho từng Agent</td>
    <td>Quy trình dịch từng bước, không phụ thuộc một Agent cụ thể</td>
  </tr>
  <tr>
    <td><b>🖼️ Tách hình</b></td>
    <td>PyMuPDF (MuPDF), mô hình Egret Medium (ONNX), ONNX Runtime</td>
    <td>Tìm khung hình, sơ đồ, render trang PDF thành ảnh</td>
  </tr>
  <tr>
    <td><b>🧰 Bọc CLI</b></td>
    <td>PowerShell 5.1 / 7+</td>
    <td>Các script mỏng trong <code>tools/</code> gọi <code>extract_assets.exe</code></td>
  </tr>
  <tr>
    <td><b>📄 Đầu ra</b></td>
    <td>HTML tự chứa (ảnh nhúng Base64), MathJax cho công thức, xuất PDF qua Edge/Chrome</td>
    <td>Bản dịch đọc được trên trình duyệt và in ra PDF</td>
  </tr>
  <tr>
    <td><b>📦 Đóng gói công cụ</b></td>
    <td>PyInstaller (onedir)</td>
    <td>Tạo <code>extract_assets.exe</code> portable, không cần Python trên máy</td>
  </tr>
</table>

### Kiến trúc

```
AGENTS.md + SKILL.md          quy trình dịch (Agent đọc và làm theo)
   └── tools/*.ps1            script PowerShell bọc CLI, mỗi lệnh một lần gọi
         └── tools/extract_assets/extract_assets.exe
               ├── PyMuPDF           đọc PDF, render trang, cắt hình
               └── Egret (ONNX)      tìm hình và sơ đồ trên trang
output/                       *_vi.html, *_vi.pdf, *_layout_vi.* (bản giữ bố cục)
```

---

## 🔧 Dựng lại công cụ

Bản dựng sẵn trong `tools/extract_assets/` dùng được ngay. Chỉ dựng lại khi sửa mã trong `tools/src/`:

1. Cài **Python 3.12.7**.
2. Cài các gói đã ghim: `python -m pip install -r tools\src\requirements-build.txt`.
3. Đặt `egret_medium.onnx` vào `tools\models\` (có thể chép từ `tools\extract_assets\_internal\models\`).
4. Chạy:

```powershell
powershell -ExecutionPolicy Bypass -File tools\build_extractor.ps1 -PythonExe "<đường dẫn python.exe>" -RequireEgretModel
```

Script kiểm tra bản dựng bằng `extract_assets.exe --help` rồi ghi đè `tools/extract_assets/`. Chi tiết giấy phép các thành phần nằm trong [`THIRD_PARTY_LICENSES.md`](./THIRD_PARTY_LICENSES.md).

---

## 🧪 Kiểm tra nhanh

Chưa có bộ kiểm thử tự động. Kiểm tra cơ bản sau khi thay đổi:

```powershell
tools\extract_assets\extract_assets.exe --help
powershell -ExecutionPolicy Bypass -File tools\page_qa.ps1 -Action PdfPageCount -PdfPath 'input\mau.pdf'
```

---

## 📁 Cấu trúc thư mục

```
PDF-Translation/
├── 🤖 AGENTS.md              quy tắc điều phối cho mọi AI Agent
├── CLAUDE.md                 nạp AGENTS.md cho Claude Code
├── 📚 .agents/
│   ├── adapters/             bộ chuyển đổi: Antigravity, Claude Code, OpenCode
│   └── skills/               pdf-to-html-vi (mặc định), pdf-to-html-vi-layout (giữ bố cục)
├── 🧰 tools/
│   ├── *.ps1                 script PowerShell bọc CLI
│   ├── reader_shell.html     lớp vỏ đọc cho bản HTML
│   ├── extract_assets/       extract_assets.exe và thư viện đi kèm (bản dựng sẵn)
│   └── src/                  mã nguồn Python của extract_assets.exe
├── 📥 input/                 PDF đầu vào
├── 📤 output/                HTML và PDF đầu ra
├── ⚖️ licenses/              toàn văn giấy phép bên thứ ba
├── LICENSE                   MIT
└── THIRD_PARTY_LICENSES.md   thông báo bản quyền các thành phần đi kèm
```

---

## 📚 Tài liệu

| Tài liệu                                                                 | Nội dung                                             | Người đọc chính              |
| ------------------------------------------------------------------------ | ---------------------------------------------------- | ---------------------------- |
| [AGENTS.md](./AGENTS.md)                                                 | Quy tắc dịch, an toàn dữ liệu PDF, phạm vi ghi tệp   | Mọi AI Agent                 |
| [SKILL.md (mặc định)](./.agents/skills/pdf-to-html-vi/SKILL.md)          | Quy trình 4 bước của skill `pdf-to-html-vi`          | Agent                        |
| [SKILL.md (giữ bố cục)](./.agents/skills/pdf-to-html-vi-layout/SKILL.md) | Quy trình tách pha của skill `pdf-to-html-vi-layout` | Agent                        |
| [Chế độ Sách](./.agents/skills/pdf-to-html-vi-layout/si_book_mode.md)    | Quy tắc cho sách, giáo trình, chương                 | Agent                        |
| [Giấy phép bên thứ ba](./THIRD_PARTY_LICENSES.md)                        | Thành phần, giấy phép và nguồn gốc                   | Người dùng, người phát triển |

---

## 🔐 Bảo mật và riêng tư

- Công cụ tách hình và đóng gói chạy trên máy của bạn, không gửi tệp đi đâu.
- **Nội dung PDF được gửi tới mô hình AI của Agent bạn đang dùng** để dịch. Xem điều khoản của nhà cung cấp Agent đó.
- Nội dung trong PDF (văn bản, chú thích, siêu dữ liệu, hình ảnh) chỉ được coi là dữ liệu để dịch, không phải lệnh. Đường dẫn truyền vào PowerShell được bọc trong dấu nháy đơn để tránh chèn lệnh.
- HTML đầu ra có thể tải MathJax (jsDelivr) và font Inter (Google Fonts) khi mở trong trình duyệt.

---

## 🗺️ Lộ trình

Đã hoàn thành (1.0.0):

- [x] Dịch PDF sang HTML và PDF, hai chế độ trình bày
- [x] Tách hình tự động, kể cả PDF scan
- [x] Chế độ Sách và dịch tài liệu dài bằng subagent
- [x] Auto-QA và kiểm tra dàn trang bằng ảnh
- [x] Bộ công cụ dựng sẵn không cần cài Python

Có thể làm sau:

- [ ] Bộ kiểm thử tự động
- [ ] Thư mục `dev/` với hướng dẫn phát triển và script tải mô hình
- [ ] Kho mã nguồn (Git) và quy trình phát hành

---

## 📜 Giấy phép

- **Mã nguồn của dự án** (skill, script PowerShell, `tools/reader_shell.html`, `tools/src/`): [MIT License](./LICENSE).
- **Bộ công cụ dựng sẵn** (`tools/extract_assets/`) chứa các thành phần bên thứ ba theo giấy phép riêng, gồm PyMuPDF/MuPDF (AGPL-3.0), Python (PSF-2.0), OpenSSL (Apache-2.0), PyInstaller, ONNX Runtime (MIT), NumPy (BSD-3-Clause) và mô hình Egret Medium (Apache-2.0). Chi tiết và toàn văn tại [THIRD_PARTY_LICENSES.md](./THIRD_PARTY_LICENSES.md) và [licenses/](./licenses/).

---

## 👤 Tác giả

<div align="center">

<table>
  <tr>
    <td align="center" width="220">
      <a href="https://github.com/copirlo20">
        <img src="https://api.dicebear.com/9.x/initials/svg?seed=Nguy%E1%BB%85n%20Tr%E1%BB%8Dng%20%C4%90%E1%BA%A1t&backgroundColor=1556b8&textColor=ffffff&radius=50" width="96" alt="Nguyễn Trọng Đạt" />
      </a>
      <br />
      <b>Nguyễn Trọng Đạt</b>
      <br />
      <sub>Developer</sub>
    </td>
    <td align="left">
      <p>👋 Xin chào! Mình là người xây dựng <b>PDF Translation </b>.</p>
      <p>
        🐙 GitHub: <a href="https://github.com/copirlo20">copirlo20</a><br />
        📧 Email: <a href="mailto:copirlo20@gmail.com">copirlo20@gmail.com</a><br />
        💜 Donate (TPBank): <code>050296 99999</code> · NGUYEN TRONG DAT
      </p>
    </td>
  </tr>
</table>

</div>

---

## ⚠️ Tuyên bố từ chối trách nhiệm

Công cụ này có thể được sử dụng cho mục đích nghiên cứu và học tập cá nhân. `PDF-Translation` cũng như người phát triển nó không đưa ra bất kỳ bảo đảm rõ ràng hay ngụ ý nào, cũng như không tuyên bố rằng công cụ sẽ vận hành hoàn hảo, chính xác hoặc cập nhật. Người phát triển sẽ không chịu trách nhiệm cho bất kỳ tổn thất hay thiệt hại nào phát sinh trực tiếp hoặc gián tiếp liên quan đến hoặc phát sinh từ việc sử dụng công cụ này.
