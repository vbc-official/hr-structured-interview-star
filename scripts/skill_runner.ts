import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
