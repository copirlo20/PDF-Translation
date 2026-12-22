# Changelog

Tất cả những thay đổi đáng chú ý của dự án **PDF-Translation** sẽ được ghi lại trong file này.

## [1.0.0] - 2026-12-22

Phát hành đầu tiên.

### Added
- Quy trình dịch PDF tiếng Anh sang tiếng Việt thành HTML và PDF bằng AI Agent (Antigravity, Claude Code, OpenCode).
- Skill mặc định `pdf-to-html-vi` (giao diện một cột) và skill `pdf-to-html-vi-layout` (bảo toàn thiết kế từng trang), kèm Chế độ Sách cho sách, giáo trình và chương.
- Tách hình và sơ đồ bằng mô hình bố cục Egret Medium (ONNX, chạy CPU), kể cả với PDF scan.
- Dịch tài liệu dài (`> 35` trang) theo khúc bằng subagent, có lập kế hoạch khúc và kiểm tra toàn vẹn.
- Auto-QA cho HTML đầu ra, xuất PDF qua Microsoft Edge hoặc Google Chrome, và kiểm tra dàn trang bằng ảnh (`tools/page_qa.ps1`).
- Bộ công cụ thực thi dựng sẵn `tools/extract_assets/` (không cần cài Python) và script dựng lại `tools/build_extractor.ps1`.

### Notes
- Mã nguồn `tools/src/` đi kèm để dựng lại công cụ; khi dịch thuật, công cụ không gọi Python hệ thống.
