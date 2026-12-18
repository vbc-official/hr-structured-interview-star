<#
.SYNOPSIS
PowerShell runner for standalone skill repository hr-structured-interview-star.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/hr-structured-interview-star'
)

$ErrorActionPreference = 'Stop'
$SkillId = '069'
$SkillSlug = 'hr-structured-interview-star'
$RepoUrl = 'https://github.com/vbc-official/hr-structured-interview-star.git'

$RequiredInputs = @(
    @{ Field = 'Bản mô tả công việc & Khung năng lực'; Detail = '3-5 năng lực trọng tâm và kỹ năng chuyên môn cần kiểm chứng.' },
    @{ Field = 'Cấp bậc vị trí'; Detail = 'Mới ra trường (Junior), Chuyên viên (Senior) hay Quản lý (Manager).' },
    @{ Field = 'Thời lượng và hội đồng phỏng vấn'; Detail = 'Thời gian dự kiến (45-60 phút), số người tham gia phỏng vấn.' },
    @{ Field = 'Giá trị cốt lõi doanh nghiệp'; Detail = 'Các yếu tố văn hóa phù hợp (Culture Fit / Culture Add) cần đánh giá.' }
)
$Checklist = @(
    'Bộ câu hỏi phỏng vấn cấu trúc STAR cho từng năng lực kèm câu hỏi đào sâu (Probing Questions).',
    'Phiếu đánh giá ứng viên (Interview Scorecard) có thang đo hành vi 1-5 và công thức tính điểm trọng số.',
    'Kịch bản điều phối buổi phỏng vấn 60 phút cho HR và Quản lý chuyên môn.',
    'Danh sách các câu hỏi cấm kỵ cần tránh trong phỏng vấn.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Phỏng vấn cấu trúc theo mô hình STAR và phiếu đánh giá ứng viên'
            Category = 'Nhân sự, Lao động, Lương & BHXH 2026'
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
