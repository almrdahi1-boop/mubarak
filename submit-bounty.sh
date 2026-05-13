#!/bin/bash
# ==============================================================
# GitHub Bounty #4468 — Archestra WIF Fix
# قدم bounty واستلم $25
# ==============================================================

GITHUB_USERNAME=""
REPO_NAME="mubarak"

echo "═══════════════════════════════════════════"
echo "  🏆 تقديم Bounty Archestra #4468"
echo "═══════════════════════════════════════════"

# 1. اطلب اسم المستخدم
read -p "أدخل اسم مستخدم GitHub: " GITHUB_USERNAME

if [ -z "$GITHUB_USERNAME" ]; then
  echo "❌ لازم تدخل اسم المستخدم"
  exit 1
fi

FORK_URL="https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"
ORIGINAL_URL="https://github.com/archestra-ai/$REPO_NAME.git"

# 2. استنساخ الفورك
echo ""
echo "📦 1. استنساخ الـ Fork..."
cd /tmp
rm -rf $REPO_NAME-bounty
git clone $FORK_URL $REPO_NAME-bounty 2>/dev/null

# لو الفش فال clone (يمكن ما سويت fork)
if [ $? -ne 0 ]; then
  echo "⚠️ ما لقيت الفورك. روح اعمل fork الأول:"
  echo "   https://github.com/archestra-ai/archestra/fork"
  echo "   وبعدين ارجع شغل السكربت مرة ثانية"
  exit 1
fi

cd $REPO_NAME-bounty
git remote add upstream $ORIGINAL_URL
git fetch upstream main
git checkout main
git merge upstream/main

# 3. طبق التعديلات
echo ""
echo "🛠️  2. تطبيق التعديلات..."
# استنساخ التعديلات من ملفات سطح المكتب
cp -r ~/Desktop/archestra-fix/* .

# 4. Commit و Push
echo ""
echo "📤 3. Commit و Push..."
git checkout -b feat/anthropic-wif
git add -A
git commit -m "feat: add Anthropic Workload Identity Federation support (#4468)"
git push origin feat/anthropic-wif

echo ""
echo "✅ تم! روح اعمل PR الآن:"
echo "   https://github.com/$GITHUB_USERNAME/mubarak/pull/new/feat/anthropic-wif"
echo ""
echo "📝 بعد ما تسوي الـ PR، اكتب تعليق على الـ issue:"
echo "   https://github.com/archestra-ai/archestra/issues/4468"
echo ""
echo "   اكتب: /attempt #4468"
echo ""
echo "💰 والـ $25 في طريقها لك!"
echo "═══════════════════════════════════════════"
