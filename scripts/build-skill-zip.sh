#!/usr/bin/env bash
set -euo pipefail

# 确定性打包 ModelPod Skill 为 modelpod-skill.zip（适用于 Claude Free / Web 上传与静态分发）
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
SKILL_SRC_DIR="${SKILLS_ROOT}/skills/modelpod"
DIST_DIR="${SKILLS_ROOT}/dist"
OUT_ZIP="${DIST_DIR}/modelpod-skill.zip"

if [[ ! -f "${SKILL_SRC_DIR}/SKILL.md" ]]; then
  echo "ERROR: missing ${SKILL_SRC_DIR}/SKILL.md" >&2
  exit 1
fi

mkdir -p "${DIST_DIR}"

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "${TMP_DIR}"' EXIT

STAGE_DIR="${TMP_DIR}/modelpod"
mkdir -p "${STAGE_DIR}"
cp "${SKILL_SRC_DIR}/SKILL.md" "${STAGE_DIR}/SKILL.md"

# 固定所有文件与目录时间戳并按字典序写入，确保跨机器构建哈希 100% 确定性
find "${TMP_DIR}" -exec touch -t 202601010000.00 {} +
rm -f "${OUT_ZIP}"

(
  cd "${TMP_DIR}"
  LC_ALL=C find modelpod -type f | sort | zip -X -q -@ "${OUT_ZIP}"
)

# 校验压缩包完整性
unzip -tqq "${OUT_ZIP}"

if command -v shasum >/dev/null 2>&1; then
  SHA="$(shasum -a 256 "${OUT_ZIP}" | awk '{print $1}')"
  echo "Built ${OUT_ZIP} (sha256: ${SHA})"
else
  echo "Built ${OUT_ZIP}"
fi
