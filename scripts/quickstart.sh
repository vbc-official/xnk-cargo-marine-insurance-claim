#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="265"
SKILL_SLUG="xnk-cargo-marine-insurance-claim"
REPO_URL="https://github.com/vbc-official/xnk-cargo-marine-insurance-claim.git"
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
  printf '  - %s: %s\n' "Thông tin lô hàng & hành trình" "Loại hàng (dễ vỡ, điện tử, máy móc, nông sản...), trị giá CIF, cảng đi, cảng đến, phương thức đóng gói."
  printf '  - %s: %s\n' "Điều kiện bảo hiểm dự kiến" "ICC (A), ICC (B), hay ICC (C); có cần điều khoản bổ sung (rủi ro chiến tranh, đình công, hàng lạnh...) không."
  printf '  - %s: %s\n' "Thông tin sự cố (nếu đòi bồi thường)" "Tình trạng hư hỏng khi mở container, số seal, biên bản hiện trường."
  printf '  - %s: %s\n' "Lịch trình tàu & Tuyến vận chuyển" "Tên tàu, số chuyến, cảng chuyển tải (nếu có) và ngày dự kiến khởi hành (ETD)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng so sánh quyền lợi và chi phí giữa ICC (A), ICC (B), ICC (C)."
  printf '%s\n' "2. [ ] Công thức tính 110% CIF và kiểm tra các điều khoản loại trừ/miễn thường trên Policy."
  printf '%s\n' "3. [ ] Quy trình phản ứng khẩn cấp 24h khi phát hiện tổn thất hàng hóa."
  printf '%s\n' "4. [ ] Checklist bộ chứng từ đòi bồi thường bảo hiểm hàng hải."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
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
