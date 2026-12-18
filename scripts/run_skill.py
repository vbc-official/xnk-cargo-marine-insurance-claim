#!/usr/bin/env python3
"""Python runner and input validator for xnk-cargo-marine-insurance-claim."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "265",
  "slug": "xnk-cargo-marine-insurance-claim",
  "title": "Mua bảo hiểm hàng hóa quốc tế (ICC A/B/C) và xử lý bồi thường tổn thất",
  "description": "Tư vấn lựa chọn điều kiện bảo hiểm hàng hóa quốc tế (Institute Cargo Clauses A, B, C), tính phí bảo hiểm chuẩn 110% trị giá CIF và hướng dẫn quy trình giám định, khiếu nại đòi bồi thường khi hàng bị hư hỏng, mất mát.",
  "category": "Xuất Nhập Khẩu, Hải quan & Logistics",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Thông tin lô hàng & hành trình",
      "detail": "Loại hàng (dễ vỡ, điện tử, máy móc, nông sản...), trị giá CIF, cảng đi, cảng đến, phương thức đóng gói."
    },
    {
      "field": "Điều kiện bảo hiểm dự kiến",
      "detail": "ICC (A), ICC (B), hay ICC (C); có cần điều khoản bổ sung (rủi ro chiến tranh, đình công, hàng lạnh...) không."
    },
    {
      "field": "Thông tin sự cố (nếu đòi bồi thường)",
      "detail": "Tình trạng hư hỏng khi mở container, số seal, biên bản hiện trường."
    },
    {
      "field": "Lịch trình tàu & Tuyến vận chuyển",
      "detail": "Tên tàu, số chuyến, cảng chuyển tải (nếu có) và ngày dự kiến khởi hành (ETD)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Chọn phạm vi bảo hiểm (ICC A, B hay C) phù hợp tính chất hàng",
      "actions": [
        "Khuyến nghị ICC (A) cho hàng giá trị cao, dễ vỡ, máy móc, hàng tiêu dùng (bảo vệ cả trộm cắp, nước mưa, va đập xếp dỡ).",
        "ICC (C) chỉ bảo vệ rủi ro thảm họa lớn (chìm tàu, cháy nổ, mắc cạn, đâm va) - không bảo vệ mất cắp hay ướt nước mưa/nước biển thông thường."
      ]
    },
    {
      "stepTitle": "Tính số tiền bảo hiểm (Sum Insured) và phát hành đơn bảo hiểm",
      "actions": [
        "Áp dụng chuẩn quốc tế: Số tiền bảo hiểm = 110% trị giá CIF (hoặc 100% tùy hợp đồng, nhưng 110% là chuẩn để bù đắp lợi nhuận kỳ vọng).",
        "Yêu cầu cấp Đơn bảo hiểm (Insurance Policy) trước ngày tàu chạy (ngày cấp không được muộn hơn ngày On-board trên B/L)."
      ]
    },
    {
      "stepTitle": "Xử lý hiện trường ngay khi phát hiện tổn thất (Loss Mitigation)",
      "actions": [
        "Giữ nguyên hiện trạng hàng hóa hư hỏng, chụp ảnh/quay video rõ số container, số seal, vị trí hư hỏng.",
        "Gửi Thông báo tổn thất (Notice of Loss) bằng văn bản ngay lập tức cho Công ty Bảo hiểm và Hãng tàu (trong vòng 3 ngày kể từ ngày nhận hàng nếu tổn thất không rõ rệt)."
      ]
    },
    {
      "stepTitle": "Phối hợp Giám định tổn thất (Survey)",
      "actions": [
        "Mời giám định viên của Công ty bảo hiểm (hoặc tổ chức giám định độc lập được chỉ định trên Policy) đến lập Biên bản giám định (Survey Report).",
        "Lập Biên bản hàng hư hỏng đổ vỡ (COR - Cargo Outturn Report) tại cảng nếu phát hiện tại bãi cảng."
      ]
    },
    {
      "stepTitle": "Hoàn thiện bộ hồ sơ khiếu nại đòi bồi thường (Claim)",
      "actions": [
        "Nộp đầy đủ: Đơn bảo hiểm gốc, B/L, Invoice, Packing List, Biên bản giám định, Thư khiếu nại hãng tàu, Hóa đơn sửa chữa/thanh lý hàng hỏng để nhận tiền bồi thường.",
        "Theo dõi tiến độ giải quyết bồi thường và ký giấy thế quyền (Subrogation Form) cho công ty bảo hiểm truy đòi bên thứ 3 nếu cần."
      ]
    }
  ],
  "rules": [
    "Số tiền bảo hiểm chuẩn (V) = 110% x Giá trị CIF.",
    "Phí bảo hiểm (I) = V x Tỷ lệ phí bảo hiểm (R).",
    "Mức miễn thường (Deductible): Kiểm tra kỹ phần miễn thường không bồi thường (ví dụ 0.5% giá trị lô hàng hoặc tối thiểu 500 USD) trên đơn bảo hiểm."
  ],
  "pitfalls": [
    "Mua bảo hiểm sau khi tàu đã rời cảng hoặc khi hàng đã gặp sự cố (mua lùi ngày - vi phạm nguyên tắc bảo hiểm và bị L/C từ chối).",
    "Thấy hàng hỏng tại kho liền tự ý dỡ hết hàng, vứt bỏ bao bì rồi mới báo bảo hiểm, dẫn đến không có bằng chứng giám định và bị từ chối bồi thường.",
    "Quên gửi Thư khiếu nại/bảo lưu quyền khiếu nại cho Hãng tàu đúng thời hạn 3 ngày (đối với tổn thất ẩn), làm mất quyền thế quyền của công ty bảo hiểm."
  ],
  "checklist": [
    "Bảng so sánh quyền lợi và chi phí giữa ICC (A), ICC (B), ICC (C).",
    "Công thức tính 110% CIF và kiểm tra các điều khoản loại trừ/miễn thường trên Policy.",
    "Quy trình phản ứng khẩn cấp 24h khi phát hiện tổn thất hàng hóa.",
    "Checklist bộ chứng từ đòi bồi thường bảo hiểm hàng hải."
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
