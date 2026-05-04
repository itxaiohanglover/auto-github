#!/bin/bash
# 依赖检查脚本 - 在 PR 前验证关键依赖是否安装
# 如果关键依赖缺失，阻止 PR 流程

set -e

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 检查函数
check_python_dependency() {
    local module=$1
    local importance=$2

    echo -n "检查 $module ... "
    if python -c "import ${module}" 2>/dev/null; then
        echo -e "${GREEN}✓${NC}"
        return 0
    else
        echo -e "${RED}✗${NC}"
        if [ "$importance" = "critical" ]; then
            echo -e "${RED}错误: 关键依赖 ${module} 缺失，无法继续 PR 流程${NC}"
            return 1
        else
            echo -e "${YELLOW}警告: 可选依赖 ${module} 缺失${NC}"
            return 0
        fi
    fi
}

# 当前目录确认
echo "📍 当前目录: $(pwd)"
echo "📍 确认在 auto-github 根目录..."

if [[ ! -f ".claude/CLAUDE.md" ]]; then
    echo -e "${RED}错误: 未找到 .claude/CLAUDE.md，可能不在 auto-github 根目录${NC}"
    exit 1
fi

echo -e "${GREEN}✓ 目录确认通过${NC}"
echo ""

# Python 项目依赖检查（如果 workspace/repos 中有 Python 项目）
if compgen -G "workspace/repos/*/requirements.txt" > /dev/null; then
    echo "🔍 检查 Python 项目依赖..."

    # 关键依赖检查（示例：pydantic, fastapi 等）
    if ls workspace/repos/*/app/models/schemas.py 1> /dev/null 2>&1; then
        echo "检测到 Pydantic 模型文件，检查 pydantic..."
        check_python_dependency "pydantic" "critical" || exit 1
    fi

    if ls workspace/repos/*/app/api/*.py 1> /dev/null 2>&1; then
        echo "检测到 FastAPI 项目，检查 fastapi..."
        check_python_dependency "fastapi" "critical" || exit 1
    fi

    if ls workspace/repos/*/graph.py 1> /dev/null 2>&1; then
        echo "检测到 LangGraph 项目，检查 langgraph..."
        check_python_dependency "langgraph" "critical" || exit 1
    fi
fi

echo ""
echo -e "${GREEN}✅ 依赖检查通过${NC}"
echo "可以安全继续 PR 流程"
