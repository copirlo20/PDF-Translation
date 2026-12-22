# Chế độ Sách — Trang cố định, Dàn trang liền mạch theo nội dung dịch (`pdf-to-html-vi-layout`)

> Quy tắc rút ra từ việc dịch 4 chương giáo trình (Kurose & Ross, *Computer Networking*, chương 1–4) và được người dùng chốt qua nhiều vòng chỉnh sửa. **Đây là chế độ mặc định của skill `pdf-to-html-vi-layout` cho sách, giáo trình, chương sách, báo cáo văn xuôi** (thân bài một cột, có hình, bảng, hộp bên lề, bài tập). Khi quy tắc ở đây khác với [si_layout.md](./si_layout.md) thì **tệp này thắng**. Slide, brochure, tạp chí nhiều cột, poster: không dùng chế độ này, làm theo `si_layout.md` (mỗi trang gốc một khung riêng).
>
> Đọc tệp này **cùng lúc** với `si_layout.md` ở Bước 3 (hoặc ở bước chốt Global CSS của `si_long_doc.md`). Mẫu CSS dùng ngay: [book_theme_head.html](./book_theme_head.html).

---

## 1. Quy tắc cứng (người dùng đã yêu cầu, áp dụng cho mọi sách)

1. **Khổ trang cố định, mọi trang cùng một kích thước.** Rộng `816px`; cao = `round(816 × cao_gốc / rộng_gốc)` (mẫu: `1010px` cho trang gốc 187 × 232 mm). Khổ ghi ở `--page-width`, `--page-height` và ba dòng `@page size` trong `book_theme_head.html`. **Không số trang, không tiêu đề lặp (running header), không chân trang số.**
2. **Ngắt trang theo nội dung dịch, không theo bản gốc.** Chữ chảy liền mạch, hết trang thì tự sang trang mới. Chỉ ba thứ bắt đầu trang mới: trang mở chương (`class="pdf-page flow brk"`), các phần lớn (bài tập về nhà, phỏng vấn cuối chương: `brk`) và trang bìa/ảnh toàn trang (`frame`). Mỗi `<section id="pdf-page-N" class="pdf-page flow" data-page="N">` chỉ là đơn vị biên soạn (một trang gốc); khi in chúng nối liền nhau.
3. **Giữ thiết kế gốc:** vạch xanh ngọc dưới số chương và tiêu đề mục, nhãn "Hình x.y" màu đỏ, hộp nền màu, khối định nghĩa có vạch dày, phỏng vấn có vạch xanh. Màu và tên hộp lấy từ sách gốc (mở ảnh trang để lấy), nhưng **mọi chữ vẫn dùng Inter**.
4. **Hình: luôn dùng ảnh gốc cho mọi hình, kể cả máy trạng thái (FSM), lưu đồ, sơ đồ khối.** Không dựng lại bằng HTML/SVG, không dùng `[DIAGRAM-A]` (bỏ Nhóm A ở chế độ này). Chữ trong hình được dịch ở dòng **"Nhãn trên hình: EN → VI; …"** đặt ngay dưới ảnh (khối `[FIG-LABELS]`). Ảnh bị tách sai (thiếu panel, mất nhãn, dính chữ ngoài hình) thì cắt lại bằng `CropFromJson` rồi xếp các panel đúng thứ tự gốc; hình nhiều panel xếp cạnh nhau hoặc chồng lên nhau trong cùng một `<figure>`.
5. **Không để chữ mồ côi, không để một dòng lẻ tràn sang trang kế.** Đoạn, mục danh sách và ý a/b/c đều không được tách để lại đúng 1 dòng ở đầu hoặc cuối trang; từ đơn lẻ không được đứng một mình ở dòng cuối đoạn (Global CSS đã có `text-wrap: pretty/balance`, `orphans/widows`; nếu vẫn còn, viết lại câu cho ngắn hơn hoặc dài hơn một chút).
6. **Câu hỏi/bài tập: một cột, full chiều rộng** (cả "Câu hỏi ôn tập", "Bài tập", khối Wireshark, bài tập lập trình). Không dùng nhiều cột `.hw-cols`/`.ws-cols`.
   - Mỗi câu là `.problem` (`.pnum` + nội dung; ý a/b/c là `.sub`). Câu ngắn, câu có **hình đi kèm** và câu có bảng/mã đi kèm phải **nguyên vẹn trên một trang**: gắn `class="problem keep"`. Câu dài nhiều ý được phép tách giữa các ý, nhưng không để một ý lẻ hoặc chỉ một vài dòng sang trang sau.
   - Câu hỏi và hình của nó **cùng một trang**; không để câu ở cuối trang này, hình ở đầu trang sau.
7. **Hình + chú thích + dòng nhãn nằm trọn trên một trang**, không tách (`figure.book-fig` đã `break-inside: avoid`). Hình quá cao thì thu nhỏ bằng `style="max-width:NN%"` trên `<img>` (không xuống dưới khoảng `54%` nếu chữ trong hình còn đọc được).
8. **Phỏng vấn cuối chương:** luôn bắt đầu trang mới (`brk`); thanh xanh dương ngang ở trên cùng và thanh dọc bên trái chạy suốt các trang; ảnh chân dung nổi bên phải (`.iv-photo`); tên người và "PHỎNG VẤN..." theo kiểu `.iv-kicker`/`.iv-name`.
9. **Số liệu nguyên văn:** giữ đúng số của sách gốc, kể cả khi có vẻ in sai (vd sách in "65.634" thay vì 65.534). Chỉ sửa khi người dùng yêu cầu; có thể nhắc một dòng trong câu trả lời cuối.
10. **Thuật ngữ:** lần đầu viết tiếng Việt kèm tiếng Anh trong ngoặc (`chuyển tiếp (forwarding)`), các lần sau chỉ tiếng Việt; tên giao thức, viết tắt và đoạn mã giữ nguyên.

## 2. Khuôn HTML chuẩn (xem thêm [book_theme_head.html](./book_theme_head.html))

| Thành phần | Mã |
| :--- | :--- |
| Trang mở chương | `<section … class="pdf-page flow brk">` chứa `<div class="chapter-number">4</div><h1 class="chapter-title">…</h1>` |
| Tiêu đề mục | `<h2 class="sec">4.1 …</h2>`, `<h3 class="subsec">`, `<h4 class="minor">`, `<h5 class="caps">` |
| Đoạn | `<p>` (thụt dòng tự động từ đoạn thứ hai); `p.noindent` ngay sau tiêu đề/hình/hộp; `p.indent` khi bản gốc thụt; `p.al` cho đoạn có URL dài (căn trái) |
| Hình | `<figure class="book-fig"><figcaption><span class="fig-num">Hình&nbsp;4.1</span> …</figcaption><img src="assets/…" alt="…" style="max-width:NN%"><span class="fig-labels">Nhãn trên hình: …</span></figure>`; hình không có chú thích gốc thì bỏ `figcaption`; hình nhiều panel dùng `<div style="display:flex">` chứa nhiều `<img>` |
| Hộp | `.focus-box` (Tập trung vào An ninh), `.practice-box` (Nguyên lý trong thực tiễn), `.case-box` (Lịch sử tình huống); các hộp **được phép tách qua trang** |
| Khối định nghĩa | `<div class="def-block">…</div>` |
| Mã, thông điệp giao thức | `<pre class="code-block">` hoặc `<pre class="code-box">` (khi bản gốc có khung nền) |
| Danh sách bị ngắt giữa hai trang gốc | `<ul class="ltail">` ở đầu trang sau (nối liền, không thêm khoảng cách) |
| Bài tập | `<h2 class="hw-banner">`, `<div class="rq-title">`, `<div class="rq-sec">`, rồi `<div class="problem [keep]"><span class="pnum">P1.</span><div><p>…</p><div class="sub"><b>a.</b><div>…</div></div></div></div>` |
| Phỏng vấn | `<div class="interview"><div class="iv-photo">…</div><div class="iv-kicker">…</div><div class="iv-name">…</div><p class="bio">…</p><h3 class="q">…</h3><p>…</p></div>` |
| Bảng | `<table>` thật (không dùng ảnh trừ khi `[TBL-IMG]`); bảng không được tách giữa hàng; bảng nhỏ cần nguyên vẹn thì thêm `style="break-inside:avoid"` |

Không dùng `.page-wide`, `.page-landscape`, `.col-grid`/`.multi-column-flow` trong thân sách (khối cột chỉ cho trường hợp bản gốc có cột thật và người dùng yêu cầu giữ).

## 3. Vòng kiểm tra dàn trang (bắt buộc trước khi giao, kể cả tài liệu dài)

Máy chỉ kiểm lỗi cơ học (Auto-QA). Lỗi ngắt trang chỉ thấy khi **nhìn trang đã dựng**, nên phải làm vòng sau, không giao bản chưa xem.

1. **Dựng thử, chưa dọn `work\`.** Chạy lệnh Bước 4 nhưng đổi `-OutHtmlPath` thành `'work\t\test.html'` và **bỏ `-CleanDir`**. (Với tài liệu dài, lệnh `-HeadPath`/`-PlanPath` này cũng tạo sẵn `work\draft.html`; các vòng sau chỉnh trực tiếp tệp đó và chạy lại bằng `-HtmlPath 'work\draft.html'`.)
2. **Đếm trang và dựng ảnh trang:**
   ```powershell
   powershell.exe -NoProfile -ExecutionPolicy Bypass -File 'tools\page_qa.ps1' -Action PdfPageCount -PdfPath 'work\t\test.pdf'
   ```
   ```powershell
   powershell.exe -NoProfile -ExecutionPolicy Bypass -File 'tools\pdf_fallback_tools.ps1' -Action RenderPages -PdfPath 'work\t\test.pdf' -OutDir 'work\tp' -Pages '1-<N>'
   ```
3. **Tìm trang thưa:**
   ```powershell
   powershell.exe -NoProfile -ExecutionPolicy Bypass -File 'tools\page_qa.ps1' -Action Fill -PagesDir 'work\tp'
   ```
   In danh sách `trang:phần_trăm` của trang có nội dung kết thúc dưới `86%` chiều cao. Bình thường: trang cuối trước một phần bắt buộc sang trang mới (`brk`), trang cuối sách. Cần xử lý: trang thưa do hình không vừa nên bị đẩy xuống trang sau.
4. **Xem ảnh ghép** các cụm trang cần soi (trang thưa và 1 trang kề trước/sau, trang có hình, bài tập, bảng):
   ```powershell
   powershell.exe -NoProfile -ExecutionPolicy Bypass -File 'tools\page_qa.ps1' -Action Montage -PagesDir 'work\tp' -PagesCsv '52,53,54,55' -OutPng 'work\m1.png'
   ```
   Rồi mở `work\m1.png` bằng công cụ xem ảnh. Phát hiện bằng mắt: hình/chú thích/nhãn bị tách; câu hỏi bị tách khỏi hình; tiêu đề nằm cuối trang; dòng lẻ tràn sang trang; chữ mồ côi; trang thưa. (`Fill` chỉ bắt trang thưa, không bắt một dòng lẻ tràn trang — phải xem ảnh.)
5. **Sửa theo thang này, từ nhẹ đến mạnh:**
   - dời hình xuống sau đoạn dẫn nhắc tới nó (hoặc đưa một đoạn ngắn lên trước hình để lấp chỗ trống);
   - thu nhỏ hình (`max-width:NN%`, từng bước `86% → 76% → 66% → 60% → 54%`);
   - gắn `class="problem keep"`, `style="break-inside:avoid"` (bảng), `style="break-before:page"` (câu/mục cần sang trang mới theo yêu cầu người dùng);
   - viết lại câu để hết chữ mồ côi.
6. **Sửa xong dựng lại ngay (bước 1–4):** mỗi thay đổi làm xô lệch mọi trang sau (hiệu ứng dây chuyền). Nếu bản mới có thêm trang thưa hoặc thêm chỗ tách, **hoàn tác** thay đổi đó và thử cách khác. Dừng khi không còn trang thưa nằm ngoài danh sách bình thường, hoặc khi chỗ còn lại chỉ có thể sửa bằng cách thu nhỏ hình dưới `54%`; khi đó chấp nhận và ghi vào câu trả lời cuối (vd "trang 5 còn trống ~30% vì Hình 4.3 quá cao").
7. **Giao bản:** chạy lệnh Bước 4 chuẩn (có `-CleanDir 'work'`, tên `output\<tên>_layout_vi.html`) với `-HtmlPath 'work\draft.html'`.

### Sửa tiếp sau khi đã giao (người dùng nhờ chỉnh một vài chỗ)

`work\` đã bị dọn, chỉ còn `output\…_layout_vi.html` (ảnh nằm Base64 ngay trong tệp). Dựng lại bản nháp từ chính tệp đó, **gỡ hai thứ do công cụ tiêm vào** rồi chỉnh và đóng gói lại (công cụ tự đánh số `_2`, `_3`…, không ghi đè bản cũ):

```powershell
$h = [System.IO.File]::ReadAllText('output\<tên>_layout_vi.html', [System.Text.Encoding]::UTF8)
$h = [regex]::Replace($h, '<meta http-equiv="Content-Security-Policy"[^>]*>', '')
$h = [regex]::Replace($h, '<script data-pdf-translation-mathjax-guard="1">[\s\S]*?</script>', '')
New-Item -ItemType Directory -Force 'work' | Out-Null
[System.IO.File]::WriteAllText('work\draft.html', $h, (New-Object System.Text.UTF8Encoding($false)))
```

Chỉnh `work\draft.html` bằng thay thế chuỗi duy nhất theo đoạn văn/`id` (tệp lớn vì có ảnh Base64: dùng `[string].Replace` trong PowerShell, mỗi lần một chuỗi neo chỉ xuất hiện đúng một lần, rồi kiểm tra kết quả bằng lệnh `-Action Fill`/`Montage` như trên). Việc dựng lại bản nháp và chỉnh dàn trang là phần của quy trình dịch nên Agent tự làm, không nhờ người dùng chạy lệnh.

## 4. Những lỗi dàn trang hay gặp (đã gặp ở chương 1–4)

- **Hình quá cao đẩy sang trang sau, để lại khoảng trống lớn:** thu nhỏ hình hoặc dời hình sau đoạn dẫn; trang trống vài chục phần trăm là chấp nhận được **chỉ khi** không còn cách nào khác.
- **Chú thích hình tách khỏi ảnh khi ảnh gần đáy trang:** xảy ra khi `figure` không có `break-inside: avoid` hoặc hình chứa nhiều khối con; giữ nguyên `figure.book-fig` làm khối bao.
- **Câu hỏi nằm cuối trang, hình ở đầu trang sau:** hình nằm trong `.problem`; thêm `keep`.
- **Hai hình liền nhau không vừa một trang:** thu nhỏ cả hai cùng mức (vd `76%`) trước khi tách.
- **Bài tập/câu hỏi bị chừa chỗ rồi nhảy trang** (trang thưa trước câu dài): câu dài mà chỉ hơi tràn → thêm `keep` để cả câu sang trang sau gọn gàng thay vì để lại 1–2 dòng; nếu khoảng trống quá lớn thì bỏ `keep` và dùng `orphans/widows`.
- **Bảng nhỏ bị cắt giữa hai trang:** `style="break-inside:avoid"` trên `<table>`.
- **Danh sách bị ngắt ở ranh giới trang gốc:** `ul.ltail`, và nối câu vắt trang thành một câu liền.
- **Thanh dọc của phỏng vấn đứt giữa các trang:** dùng `.interview` (viền trái) bao toàn bộ phần phỏng vấn, không tách thành nhiều khối.
- **Chữ tràn ngang làm trình in thu nhỏ toàn trang:** hình nhiều ảnh dùng `flex` (đã có luật co đều trong theme); URL dài dùng `p.al` hoặc để `overflow-wrap:anywhere`.

- **Dấu câu rớt xuống đầu dòng sau công thức nội dòng** (vd "… từ \( x \) đến \( y \)" rồi dấu `,` nằm một mình ở đầu dòng kế): công thức MathJax là khối nội dòng nên trình duyệt được phép ngắt dòng giữa công thức và dấu. Bọc công thức cùng dấu câu đứng ngay sau nó thành một khối không ngắt: `<span style="white-space:nowrap">\( y \),</span>`. Làm cho **mọi** chỗ `\( … \)` được theo sau bởi `, . ; : ) ? !` trước khi dựng thử (rà bằng tìm chuỗi `\),` `\).` `\);`…). Các agent Layout nên viết sẵn như vậy.
- **Hình đặt sai chỗ so với bản gốc khi dời để lấp trang trống:** chỉ dời hình qua vài đoạn khi vẫn nằm cùng mục và đoạn dẫn nhắc tới nó; **không dời hình ra sau các đoạn mà bản gốc đặt sau hình** nếu người dùng đã dặn giữ đúng vị trí. Cách ưu tiên: giữ nguyên vị trí gốc và thu nhỏ hình (`max-width`) cho vừa chỗ trống; dời hình chỉ là cách thứ hai.

## 5. Giao việc cho subagent khúc (tài liệu `> 35` trang)

Agent chính **sao chép `book_theme_head.html` thành `work\theme_head.html`** và chỉnh theo đầu tệp mẫu (tiêu đề, khổ trang, màu), không viết CSS từ đầu. Mỗi subagent Layout nhận thêm chỉ thị: đọc tệp này, dùng đúng class ở Mục 2, hình luôn là ảnh gốc, ghi `class="pdf-page flow"` (thêm `brk` cho trang mở chương/phần lớn), **không tự thêm khối `<style>` toàn cục** (chỉ CSS theo `#pdf-page-N`). Vòng kiểm tra Mục 3 do **Agent chính** làm sau khi lắp ghép, vì nó cần nhìn cả tài liệu liền mạch.
