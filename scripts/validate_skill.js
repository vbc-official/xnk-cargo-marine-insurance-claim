#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
