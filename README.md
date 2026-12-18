# Mua bảo hiểm hàng hóa quốc tế (ICC A/B/C) và xử lý bồi thường tổn thất

> **Nhóm chuyên môn:** Xuất Nhập Khẩu, Hải quan & Logistics | **Kho độc lập:** `vbc-official/xnk-cargo-marine-insurance-claim` | **Giấy phép:** MIT

Tư vấn lựa chọn điều kiện bảo hiểm hàng hóa quốc tế (Institute Cargo Clauses A, B, C), tính phí bảo hiểm chuẩn 110% trị giá CIF và hướng dẫn quy trình giám định, khiếu nại đòi bồi thường khi hàng bị hư hỏng, mất mát.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Mua bảo hiểm hàng hóa quốc tế (ICC A/B/C) và xử lý bồi thường tổn thất** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Khi nhập khẩu theo điều kiện FOB/EXW/FCA hoặc xuất khẩu theo điều kiện CIF/CIP cần mua bảo hiểm hàng hóa.
- Khi hàng hóa đến cảng hoặc về kho bị phát hiện ướt, móp méo, vỡ, thiếu hụt hoặc tổn thất chung (General Average).
- Khi cần so sánh phạm vi bảo vệ giữa ICC (A) 'mọi rủi ro', ICC (B) và ICC (C) 'rủi ro tối thiểu'.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `xnk-cargo-marine-insurance-claim` để thực hiện: Mua bảo hiểm hàng hóa quốc tế (ICC A/B/C) và xử lý bồi thường tổn thất."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Mua bảo hiểm hàng hóa quốc tế (ICC A/B/C) và xử lý bồi thường tổn thất."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Mua bảo hiểm hàng hóa quốc tế (ICC A/B/C) và xử lý bồi thường tổn thất."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Bộ quy tắc bảo hiểm hàng hóa của Hiệp hội Bảo hiểm London: Institute Cargo Clauses (ICC) 2009 - Điều kiện A, B, C.
- Luật Kinh doanh bảo hiểm Việt Nam và Bộ luật Hàng hải Việt Nam 2015.
- Quy tắc Incoterms 2020 (quy định mức bảo hiểm tối thiểu của CIF là ICC C, CIP là ICC A).

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Thông tin lô hàng & hành trình** | Loại hàng (dễ vỡ, điện tử, máy móc, nông sản...), trị giá CIF, cảng đi, cảng đến, phương thức đóng gói. |
| **Điều kiện bảo hiểm dự kiến** | ICC (A), ICC (B), hay ICC (C); có cần điều khoản bổ sung (rủi ro chiến tranh, đình công, hàng lạnh...) không. |
| **Thông tin sự cố (nếu đòi bồi thường)** | Tình trạng hư hỏng khi mở container, số seal, biên bản hiện trường. |
| **Lịch trình tàu & Tuyến vận chuyển** | Tên tàu, số chuyến, cảng chuyển tải (nếu có) và ngày dự kiến khởi hành (ETD). |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Thông tin lô hàng & hành trình": "<Loại hàng (dễ vỡ, điện tử, máy móc, nông sản...)>",
  "Điều kiện bảo hiểm dự kiến": "<ICC (A), ICC (B), hay ICC (C); có cần điều khoản>",
  "Thông tin sự cố (nếu đòi bồi thường)": "<Tình trạng hư hỏng khi mở container, số seal, bi>",
  "Lịch trình tàu & Tuyến vận chuyển": "<Tên tàu, số chuyến, cảng chuyển tải (nếu có) và >"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Chọn phạm vi bảo hiểm (ICC A, B hay C) phù hợp tính chất hàng
  - Khuyến nghị ICC (A) cho hàng giá trị cao, dễ vỡ, máy móc, hàng tiêu dùng (bảo vệ cả trộm cắp, nước mưa, va đập xếp dỡ).
  - ICC (C) chỉ bảo vệ rủi ro thảm họa lớn (chìm tàu, cháy nổ, mắc cạn, đâm va) - không bảo vệ mất cắp hay ướt nước mưa/nước biển thông thường.

### Bước 2: Tính số tiền bảo hiểm (Sum Insured) và phát hành đơn bảo hiểm
  - Áp dụng chuẩn quốc tế: Số tiền bảo hiểm = 110% trị giá CIF (hoặc 100% tùy hợp đồng, nhưng 110% là chuẩn để bù đắp lợi nhuận kỳ vọng).
  - Yêu cầu cấp Đơn bảo hiểm (Insurance Policy) trước ngày tàu chạy (ngày cấp không được muộn hơn ngày On-board trên B/L).

### Bước 3: Xử lý hiện trường ngay khi phát hiện tổn thất (Loss Mitigation)
  - Giữ nguyên hiện trạng hàng hóa hư hỏng, chụp ảnh/quay video rõ số container, số seal, vị trí hư hỏng.
  - Gửi Thông báo tổn thất (Notice of Loss) bằng văn bản ngay lập tức cho Công ty Bảo hiểm và Hãng tàu (trong vòng 3 ngày kể từ ngày nhận hàng nếu tổn thất không rõ rệt).

### Bước 4: Phối hợp Giám định tổn thất (Survey)
  - Mời giám định viên của Công ty bảo hiểm (hoặc tổ chức giám định độc lập được chỉ định trên Policy) đến lập Biên bản giám định (Survey Report).
  - Lập Biên bản hàng hư hỏng đổ vỡ (COR - Cargo Outturn Report) tại cảng nếu phát hiện tại bãi cảng.

### Bước 5: Hoàn thiện bộ hồ sơ khiếu nại đòi bồi thường (Claim)
  - Nộp đầy đủ: Đơn bảo hiểm gốc, B/L, Invoice, Packing List, Biên bản giám định, Thư khiếu nại hãng tàu, Hóa đơn sửa chữa/thanh lý hàng hỏng để nhận tiền bồi thường.
  - Theo dõi tiến độ giải quyết bồi thường và ký giấy thế quyền (Subrogation Form) cho công ty bảo hiểm truy đòi bên thứ 3 nếu cần.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Số tiền bảo hiểm chuẩn (V) = 110% x Giá trị CIF.
- Phí bảo hiểm (I) = V x Tỷ lệ phí bảo hiểm (R).
- Mức miễn thường (Deductible): Kiểm tra kỹ phần miễn thường không bồi thường (ví dụ 0.5% giá trị lô hàng hoặc tối thiểu 500 USD) trên đơn bảo hiểm.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Mua bảo hiểm sau khi tàu đã rời cảng hoặc khi hàng đã gặp sự cố (mua lùi ngày - vi phạm nguyên tắc bảo hiểm và bị L/C từ chối).
- [!] Thấy hàng hỏng tại kho liền tự ý dỡ hết hàng, vứt bỏ bao bì rồi mới báo bảo hiểm, dẫn đến không có bằng chứng giám định và bị từ chối bồi thường.
- [!] Quên gửi Thư khiếu nại/bảo lưu quyền khiếu nại cho Hãng tàu đúng thời hạn 3 ngày (đối với tổn thất ẩn), làm mất quyền thế quyền của công ty bảo hiểm.

### Checklist đầu ra bắt buộc
- [ ] Bảng so sánh quyền lợi và chi phí giữa ICC (A), ICC (B), ICC (C).
- [ ] Công thức tính 110% CIF và kiểm tra các điều khoản loại trừ/miễn thường trên Policy.
- [ ] Quy trình phản ứng khẩn cấp 24h khi phát hiện tổn thất hàng hóa.
- [ ] Checklist bộ chứng từ đòi bồi thường bảo hiểm hàng hải.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/xnk-cargo-marine-insurance-claim.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\xnk-cargo-marine-insurance-claim` (Windows) hoặc `~/.gemini/config/plugins/xnk-cargo-marine-insurance-claim` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/xnk-cargo-marine-insurance-claim/` vào `.agents/skills/xnk-cargo-marine-insurance-claim` hoặc `.claude/skills/xnk-cargo-marine-insurance-claim`.

### Cấu trúc tệp trong Repository
```text
xnk-cargo-marine-insurance-claim/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/xnk-cargo-marine-insurance-claim/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
