#!/usr/bin/env python3
"""Python runner and input validator for hr-structured-interview-star."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "069",
  "slug": "hr-structured-interview-star",
  "title": "Phỏng vấn cấu trúc theo mô hình STAR và phiếu đánh giá ứng viên",
  "description": "Thiết kế bộ câu hỏi phỏng vấn cấu trúc (Structured Interview) theo mô hình hành vi STAR (Situation - Task - Action - Result) và Bảng chấm điểm ứng viên (Scorecard) khách quan, giảm thiểu thiên kiến tuyển dụng.",
  "category": "Nhân sự, Lao động, Lương & BHXH 2026",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Bản mô tả công việc & Khung năng lực",
      "detail": "3-5 năng lực trọng tâm và kỹ năng chuyên môn cần kiểm chứng."
    },
    {
      "field": "Cấp bậc vị trí",
      "detail": "Mới ra trường (Junior), Chuyên viên (Senior) hay Quản lý (Manager)."
    },
    {
      "field": "Thời lượng và hội đồng phỏng vấn",
      "detail": "Thời gian dự kiến (45-60 phút), số người tham gia phỏng vấn."
    },
    {
      "field": "Giá trị cốt lõi doanh nghiệp",
      "detail": "Các yếu tố văn hóa phù hợp (Culture Fit / Culture Add) cần đánh giá."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Xác định 4-6 năng lực cốt lõi cần kiểm tra",
      "actions": [
        "Trích xuất từ JD các năng lực mang tính quyết định thành công của vị trí.",
        "Phân bổ tỷ trọng điểm cho từng năng lực (tổng 100%)."
      ]
    },
    {
      "stepTitle": "Soạn bộ câu hỏi hành vi STAR và câu hỏi đào sâu (Probing)",
      "actions": [
        "Viết câu hỏi mở bắt đầu bằng 'Hãy kể về một lần bạn...', 'Hãy mô tả tình huống khi bạn phải...' thay vì câu hỏi giả định 'Bạn sẽ làm gì nếu...'.",
        "Chuẩn bị sẵn câu hỏi đào sâu cho 4 phần: S (Bối cảnh cụ thể?), T (Vai trò/mục tiêu của bạn?), A (Chính xác bạn đã làm gì, từng bước?), R (Kết quả định lượng ra sao, bài học rút ra?)."
      ]
    },
    {
      "stepTitle": "Thiết kế Thang điểm đánh giá (Scorecard 1-5)",
      "actions": [
        "Mô tả rõ biểu hiện của ứng viên ở mức 1 (Không đạt), mức 3 (Đáp ứng chuẩn) và mức 5 (Vượt trội) cho từng câu hỏi.",
        "Đưa ra quy tắc ngưỡng đậu (Ví dụ: Điểm tổng >= 3.5/5 và không có năng lực cốt lõi nào dưới 3.0)."
      ]
    },
    {
      "stepTitle": "Phân công vai trò và loại bỏ câu hỏi vi phạm pháp lý",
      "actions": [
        "Phân vai rõ trong buổi phỏng vấn: HR hỏi về động lực, văn hóa, hành vi; Hiring Manager hỏi sâu chuyên môn, tình huống kỹ thuật.",
        "Loại bỏ các câu hỏi nhạy cảm về kế hoạch sinh con, tôn giáo, chính trị, tình trạng sức khỏe riêng tư không liên quan công việc."
      ]
    },
    {
      "stepTitle": "Hướng dẫn tổng hợp đánh giá và ra quyết định tuyển dụng",
      "actions": [
        "Yêu cầu mỗi người phỏng vấn chấm điểm độc lập trước khi họp thảo luận (tránh hiệu ứng bầy đàn).",
        "Tổng hợp điểm, ghi nhận rủi ro cần kiểm chứng thêm ở vòng kiểm tra tham chiếu (Reference Check) hoặc trong thời gian thử việc."
      ]
    }
  ],
  "rules": [
    "Cấu trúc STAR: Situation (10%) - Task (10%) - Action (60%, trọng tâm hành động của chính ứng viên 'Tôi' chứ không phải 'Chúng tôi') - Result (20%, kết quả đo lường được).",
    "Quy tắc phân bổ thời gian phỏng vấn 60 phút: Chào hỏi & giới thiệu (5p) -> Khai thác kinh nghiệm theo STAR (40p) -> Ứng viên đặt câu hỏi (10p) -> Chốt quy trình tiếp theo (5p).",
    "Điểm tổng hợp = Tổng (Điểm năng lực i x Trọng số i)."
  ],
  "pitfalls": [
    "Hỏi quá nhiều câu hỏi giả định ('Nếu gặp khách hàng khó tính bạn sẽ làm gì?') khiến ứng viên dễ trả lời lý thuyết suông.",
    "Để ứng viên nói 'Chúng tôi đã làm...' mà không đào sâu xem cá nhân ứng viên trực tiếp làm phần nào.",
    "Hỏi những câu mang tính định kiến hoặc vi phạm quyền riêng tư về gia đình, kế hoạch kết hôn, sinh con."
  ],
  "checklist": [
    "Bộ câu hỏi phỏng vấn cấu trúc STAR cho từng năng lực kèm câu hỏi đào sâu (Probing Questions).",
    "Phiếu đánh giá ứng viên (Interview Scorecard) có thang đo hành vi 1-5 và công thức tính điểm trọng số.",
    "Kịch bản điều phối buổi phỏng vấn 60 phút cho HR và Quản lý chuyên môn.",
    "Danh sách các câu hỏi cấm kỵ cần tránh trong phỏng vấn."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
