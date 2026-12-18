<#
.SYNOPSIS
PowerShell runner for standalone skill repository xnk-cargo-marine-insurance-claim.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/xnk-cargo-marine-insurance-claim'
)

$ErrorActionPreference = 'Stop'
$SkillId = '265'
$SkillSlug = 'xnk-cargo-marine-insurance-claim'
$RepoUrl = 'https://github.com/vbc-official/xnk-cargo-marine-insurance-claim.git'

$RequiredInputs = @(
    @{ Field = 'Thông tin lô hàng & hành trình'; Detail = 'Loại hàng (dễ vỡ, điện tử, máy móc, nông sản...), trị giá CIF, cảng đi, cảng đến, phương thức đóng gói.' },
    @{ Field = 'Điều kiện bảo hiểm dự kiến'; Detail = 'ICC (A), ICC (B), hay ICC (C); có cần điều khoản bổ sung (rủi ro chiến tranh, đình công, hàng lạnh...) không.' },
    @{ Field = 'Thông tin sự cố (nếu đòi bồi thường)'; Detail = 'Tình trạng hư hỏng khi mở container, số seal, biên bản hiện trường.' },
    @{ Field = 'Lịch trình tàu & Tuyến vận chuyển'; Detail = 'Tên tàu, số chuyến, cảng chuyển tải (nếu có) và ngày dự kiến khởi hành (ETD).' }
)
$Checklist = @(
    'Bảng so sánh quyền lợi và chi phí giữa ICC (A), ICC (B), ICC (C).',
    'Công thức tính 110% CIF và kiểm tra các điều khoản loại trừ/miễn thường trên Policy.',
    'Quy trình phản ứng khẩn cấp 24h khi phát hiện tổn thất hàng hóa.',
    'Checklist bộ chứng từ đòi bồi thường bảo hiểm hàng hải.'
)

$WorkflowSteps = @(
    @{ Step = 'Chọn phạm vi bảo hiểm (ICC A, B hay C) phù hợp tính chất hàng'; Actions = @('Khuyến nghị ICC (A) cho hàng giá trị cao, dễ vỡ, máy móc, hàng tiêu dùng (bảo vệ cả trộm cắp, nước mưa, va đập xếp dỡ).', 'ICC (C) chỉ bảo vệ rủi ro thảm họa lớn (chìm tàu, cháy nổ, mắc cạn, đâm va) - không bảo vệ mất cắp hay ướt nước mưa/nước biển thông thường.') },
    @{ Step = 'Tính số tiền bảo hiểm (Sum Insured) và phát hành đơn bảo hiểm'; Actions = @('Áp dụng chuẩn quốc tế: Số tiền bảo hiểm = 110% trị giá CIF (hoặc 100% tùy hợp đồng, nhưng 110% là chuẩn để bù đắp lợi nhuận kỳ vọng).', 'Yêu cầu cấp Đơn bảo hiểm (Insurance Policy) trước ngày tàu chạy (ngày cấp không được muộn hơn ngày On-board trên B/L).') },
    @{ Step = 'Xử lý hiện trường ngay khi phát hiện tổn thất (Loss Mitigation)'; Actions = @('Giữ nguyên hiện trạng hàng hóa hư hỏng, chụp ảnh/quay video rõ số container, số seal, vị trí hư hỏng.', 'Gửi Thông báo tổn thất (Notice of Loss) bằng văn bản ngay lập tức cho Công ty Bảo hiểm và Hãng tàu (trong vòng 3 ngày kể từ ngày nhận hàng nếu tổn thất không rõ rệt).') },
    @{ Step = 'Phối hợp Giám định tổn thất (Survey)'; Actions = @('Mời giám định viên của Công ty bảo hiểm (hoặc tổ chức giám định độc lập được chỉ định trên Policy) đến lập Biên bản giám định (Survey Report).', 'Lập Biên bản hàng hư hỏng đổ vỡ (COR - Cargo Outturn Report) tại cảng nếu phát hiện tại bãi cảng.') },
    @{ Step = 'Hoàn thiện bộ hồ sơ khiếu nại đòi bồi thường (Claim)'; Actions = @('Nộp đầy đủ: Đơn bảo hiểm gốc, B/L, Invoice, Packing List, Biên bản giám định, Thư khiếu nại hãng tàu, Hóa đơn sửa chữa/thanh lý hàng hỏng để nhận tiền bồi thường.', 'Theo dõi tiến độ giải quyết bồi thường và ký giấy thế quyền (Subrogation Form) cho công ty bảo hiểm truy đòi bên thứ 3 nếu cần.') }
)
$Rules = @(
    'Số tiền bảo hiểm chuẩn (V) = 110% x Giá trị CIF.',
    'Phí bảo hiểm (I) = V x Tỷ lệ phí bảo hiểm (R).',
    'Mức miễn thường (Deductible): Kiểm tra kỹ phần miễn thường không bồi thường (ví dụ 0.5% giá trị lô hàng hoặc tối thiểu 500 USD) trên đơn bảo hiểm.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Mua bảo hiểm hàng hóa quốc tế (ICC A/B/C) và xử lý bồi thường tổn thất'
            Category = 'Xuất Nhập Khẩu, Hải quan & Logistics'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
