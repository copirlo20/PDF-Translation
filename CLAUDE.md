# Hướng dẫn cho Claude Code

Quy tắc chung của dự án (dùng cho mọi AI agent):

@AGENTS.md

Chi tiết riêng khi chạy trong Claude Code:

@.agents/adapters/claude-code.md

Quy tắc tiết kiệm ngữ cảnh:

- **Không đọc trọn** tệp `.agents/skills/pdf-to-html-vi-layout/si_translation.md` (tệp lớn, tốn ngữ cảnh). Dùng `Grep` để tìm mục cần, hoặc `Read` với `offset`/`limit` chỉ các dòng cần dùng. Cách đọc theo mục (Mục 1, 3, 4, 2.2; bỏ 2.1) ghi ở bảng ánh xạ của `.agents/adapters/claude-code.md`; điều này ưu tiên hơn câu "đọc trọn 1 lần" trong `SKILL.md`.
