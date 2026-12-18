#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="069"
SKILL_SLUG="hr-structured-interview-star"
REPO_URL="https://github.com/vbc-official/hr-structured-interview-star.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Bản mô tả công việc & Khung năng lực" "3-5 năng lực trọng tâm và kỹ năng chuyên môn cần kiểm chứng."
  printf '  - %s: %s\n' "Cấp bậc vị trí" "Mới ra trường (Junior), Chuyên viên (Senior) hay Quản lý (Manager)."
  printf '  - %s: %s\n' "Thời lượng và hội đồng phỏng vấn" "Thời gian dự kiến (45-60 phút), số người tham gia phỏng vấn."
  printf '  - %s: %s\n' "Giá trị cốt lõi doanh nghiệp" "Các yếu tố văn hóa phù hợp (Culture Fit / Culture Add) cần đánh giá."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bộ câu hỏi phỏng vấn cấu trúc STAR cho từng năng lực kèm câu hỏi đào sâu (Probing Questions)."
  printf '%s\n' "2. [ ] Phiếu đánh giá ứng viên (Interview Scorecard) có thang đo hành vi 1-5 và công thức tính điểm trọng số."
  printf '%s\n' "3. [ ] Kịch bản điều phối buổi phỏng vấn 60 phút cho HR và Quản lý chuyên môn."
  printf '%s\n' "4. [ ] Danh sách các câu hỏi cấm kỵ cần tránh trong phỏng vấn."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Xác định 4-6 năng lực cốt lõi cần kiểm tra"
  printf '   - %s\n' "Trích xuất từ JD các năng lực mang tính quyết định thành công của vị trí."
  printf '   - %s\n' "Phân bổ tỷ trọng điểm cho từng năng lực (tổng 100%)."
  printf '%s\n' "2. Soạn bộ câu hỏi hành vi STAR và câu hỏi đào sâu (Probing)"
  printf '   - %s\n' "Viết câu hỏi mở bắt đầu bằng 'Hãy kể về một lần bạn...', 'Hãy mô tả tình huống khi bạn phải...' thay vì câu hỏi giả định 'Bạn sẽ làm gì nếu...'."
  printf '   - %s\n' "Chuẩn bị sẵn câu hỏi đào sâu cho 4 phần: S (Bối cảnh cụ thể?), T (Vai trò/mục tiêu của bạn?), A (Chính xác bạn đã làm gì, từng bước?), R (Kết quả định lượng ra sao, bài học rút ra?)."
  printf '%s\n' "3. Thiết kế Thang điểm đánh giá (Scorecard 1-5)"
  printf '   - %s\n' "Mô tả rõ biểu hiện của ứng viên ở mức 1 (Không đạt), mức 3 (Đáp ứng chuẩn) và mức 5 (Vượt trội) cho từng câu hỏi."
  printf '   - %s\n' "Đưa ra quy tắc ngưỡng đậu (Ví dụ: Điểm tổng >= 3.5/5 và không có năng lực cốt lõi nào dưới 3.0)."
  printf '%s\n' "4. Phân công vai trò và loại bỏ câu hỏi vi phạm pháp lý"
  printf '   - %s\n' "Phân vai rõ trong buổi phỏng vấn: HR hỏi về động lực, văn hóa, hành vi; Hiring Manager hỏi sâu chuyên môn, tình huống kỹ thuật."
  printf '   - %s\n' "Loại bỏ các câu hỏi nhạy cảm về kế hoạch sinh con, tôn giáo, chính trị, tình trạng sức khỏe riêng tư không liên quan công việc."
  printf '%s\n' "5. Hướng dẫn tổng hợp đánh giá và ra quyết định tuyển dụng"
  printf '   - %s\n' "Yêu cầu mỗi người phỏng vấn chấm điểm độc lập trước khi họp thảo luận (tránh hiệu ứng bầy đàn)."
  printf '   - %s\n' "Tổng hợp điểm, ghi nhận rủi ro cần kiểm chứng thêm ở vòng kiểm tra tham chiếu (Reference Check) hoặc trong thời gian thử việc."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Cấu trúc STAR: Situation (10%) - Task (10%) - Action (60%, trọng tâm hành động của chính ứng viên 'Tôi' chứ không phải 'Chúng tôi') - Result (20%, kết quả đo lường được)."
  printf '  * %s\n' "Quy tắc phân bổ thời gian phỏng vấn 60 phút: Chào hỏi & giới thiệu (5p) -> Khai thác kinh nghiệm theo STAR (40p) -> Ứng viên đặt câu hỏi (10p) -> Chốt quy trình tiếp theo (5p)."
  printf '  * %s\n' "Điểm tổng hợp = Tổng (Điểm năng lực i x Trọng số i)."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
