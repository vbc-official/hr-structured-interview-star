# Phỏng vấn cấu trúc theo mô hình STAR và phiếu đánh giá ứng viên

> **Nhóm chuyên môn:** Nhân sự, Lao động, Lương & BHXH 2026 | **Kho độc lập:** `vbc-official/hr-structured-interview-star` | **Giấy phép:** MIT

Thiết kế bộ câu hỏi phỏng vấn cấu trúc (Structured Interview) theo mô hình hành vi STAR (Situation - Task - Action - Result) và Bảng chấm điểm ứng viên (Scorecard) khách quan, giảm thiểu thiên kiến tuyển dụng.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Phỏng vấn cấu trúc theo mô hình STAR và phiếu đánh giá ứng viên** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Khi chuẩn bị phỏng vấn cho một vị trí mới để đảm bảo HR và Quản lý chuyên môn hỏi cùng một hệ quy chiếu.
- Khi muốn đánh giá chính xác năng lực thực tế của ứng viên dựa trên hành vi quá khứ thay vì cảm tính.
- Khi cần chuẩn hóa Phiếu đánh giá ứng viên để so sánh công bằng giữa nhiều ứng viên.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `hr-structured-interview-star` để thực hiện: Phỏng vấn cấu trúc theo mô hình STAR và phiếu đánh giá ứng viên."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Phỏng vấn cấu trúc theo mô hình STAR và phiếu đánh giá ứng viên."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Phỏng vấn cấu trúc theo mô hình STAR và phiếu đánh giá ứng viên."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Phương pháp phỏng vấn hành vi cấu trúc STAR (Situation, Task, Action, Result) trong khoa học tuyển dụng.
- Bộ luật Lao động 2019 (Điều 8 về nguyên tắc bình đẳng, không phân biệt đối xử trong tuyển dụng).
- Luật Bảo vệ dữ liệu cá nhân 91/2025/QH15 & Nghị định 356/2025/NĐ-CP (thu thập, lưu trữ thông tin ứng viên đúng mục đích tuyển dụng).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Bản mô tả công việc & Khung năng lực** | 3-5 năng lực trọng tâm và kỹ năng chuyên môn cần kiểm chứng. |
| **Cấp bậc vị trí** | Mới ra trường (Junior), Chuyên viên (Senior) hay Quản lý (Manager). |
| **Thời lượng và hội đồng phỏng vấn** | Thời gian dự kiến (45-60 phút), số người tham gia phỏng vấn. |
| **Giá trị cốt lõi doanh nghiệp** | Các yếu tố văn hóa phù hợp (Culture Fit / Culture Add) cần đánh giá. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Bản mô tả công việc & Khung năng lực": "<3-5 năng lực trọng tâm và kỹ năng chuyên môn cần>",
  "Cấp bậc vị trí": "<Mới ra trường (Junior), Chuyên viên (Senior) hay>",
  "Thời lượng và hội đồng phỏng vấn": "<Thời gian dự kiến (45-60 phút), số người tham gi>",
  "Giá trị cốt lõi doanh nghiệp": "<Các yếu tố văn hóa phù hợp (Culture Fit / Cultur>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Xác định 4-6 năng lực cốt lõi cần kiểm tra
  - Trích xuất từ JD các năng lực mang tính quyết định thành công của vị trí.
  - Phân bổ tỷ trọng điểm cho từng năng lực (tổng 100%).

### Bước 2: Soạn bộ câu hỏi hành vi STAR và câu hỏi đào sâu (Probing)
  - Viết câu hỏi mở bắt đầu bằng 'Hãy kể về một lần bạn...', 'Hãy mô tả tình huống khi bạn phải...' thay vì câu hỏi giả định 'Bạn sẽ làm gì nếu...'.
  - Chuẩn bị sẵn câu hỏi đào sâu cho 4 phần: S (Bối cảnh cụ thể?), T (Vai trò/mục tiêu của bạn?), A (Chính xác bạn đã làm gì, từng bước?), R (Kết quả định lượng ra sao, bài học rút ra?).

### Bước 3: Thiết kế Thang điểm đánh giá (Scorecard 1-5)
  - Mô tả rõ biểu hiện của ứng viên ở mức 1 (Không đạt), mức 3 (Đáp ứng chuẩn) và mức 5 (Vượt trội) cho từng câu hỏi.
  - Đưa ra quy tắc ngưỡng đậu (Ví dụ: Điểm tổng >= 3.5/5 và không có năng lực cốt lõi nào dưới 3.0).

### Bước 4: Phân công vai trò và loại bỏ câu hỏi vi phạm pháp lý
  - Phân vai rõ trong buổi phỏng vấn: HR hỏi về động lực, văn hóa, hành vi; Hiring Manager hỏi sâu chuyên môn, tình huống kỹ thuật.
  - Loại bỏ các câu hỏi nhạy cảm về kế hoạch sinh con, tôn giáo, chính trị, tình trạng sức khỏe riêng tư không liên quan công việc.

### Bước 5: Hướng dẫn tổng hợp đánh giá và ra quyết định tuyển dụng
  - Yêu cầu mỗi người phỏng vấn chấm điểm độc lập trước khi họp thảo luận (tránh hiệu ứng bầy đàn).
  - Tổng hợp điểm, ghi nhận rủi ro cần kiểm chứng thêm ở vòng kiểm tra tham chiếu (Reference Check) hoặc trong thời gian thử việc.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Cấu trúc STAR: Situation (10%) - Task (10%) - Action (60%, trọng tâm hành động của chính ứng viên 'Tôi' chứ không phải 'Chúng tôi') - Result (20%, kết quả đo lường được).
- Quy tắc phân bổ thời gian phỏng vấn 60 phút: Chào hỏi & giới thiệu (5p) -> Khai thác kinh nghiệm theo STAR (40p) -> Ứng viên đặt câu hỏi (10p) -> Chốt quy trình tiếp theo (5p).
- Điểm tổng hợp = Tổng (Điểm năng lực i x Trọng số i).

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Hỏi quá nhiều câu hỏi giả định ('Nếu gặp khách hàng khó tính bạn sẽ làm gì?') khiến ứng viên dễ trả lời lý thuyết suông.
- [!] Để ứng viên nói 'Chúng tôi đã làm...' mà không đào sâu xem cá nhân ứng viên trực tiếp làm phần nào.
- [!] Hỏi những câu mang tính định kiến hoặc vi phạm quyền riêng tư về gia đình, kế hoạch kết hôn, sinh con.

### Checklist đầu ra bắt buộc
- [ ] Bộ câu hỏi phỏng vấn cấu trúc STAR cho từng năng lực kèm câu hỏi đào sâu (Probing Questions).
- [ ] Phiếu đánh giá ứng viên (Interview Scorecard) có thang đo hành vi 1-5 và công thức tính điểm trọng số.
- [ ] Kịch bản điều phối buổi phỏng vấn 60 phút cho HR và Quản lý chuyên môn.
- [ ] Danh sách các câu hỏi cấm kỵ cần tránh trong phỏng vấn.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/hr-structured-interview-star.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\hr-structured-interview-star` (Windows) hoặc `~/.gemini/config/plugins/hr-structured-interview-star` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/hr-structured-interview-star/` vào `.agents/skills/hr-structured-interview-star` hoặc `.claude/skills/hr-structured-interview-star`.

### Cấu trúc tệp trong Repository
```text
hr-structured-interview-star/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/hr-structured-interview-star/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
