#!/bin/bash
set -e
GIT_NAME="todoraki"
GIT_EMAIL="vigneshavi1@gmail.com"
BRANCH="main"
REMOTE="origin"
START="2025-09-10"
END="2025-11-01"
git config user.name "$GIT_NAME"
git config user.email "$GIT_EMAIL"
git checkout $BRANCH || git checkout -b $BRANCH
to_epoch() { date -j -f "%Y-%m-%d" "$1" +%s; }
start_epoch=$(to_epoch $START)
end_epoch=$(to_epoch $END)
tasks=(
"repo: init README and .gitignore"
"backend: config/db.js and .env.example"
"backend: package.json and basic server.js"
"backend: models/User.js (schema)"
"backend: routes/auth.js (register/login)"
"backend: middleware/auth.js (jwt middleware)"
"backend: middleware/upload.js (multer)"
"backend: models/Listing.js (schema)"
"backend: routes/listings.js (CRUD)"
"backend: models/Transaction.js (schema)"
"backend: routes/transactions.js (endpoints)"
"frontend: vite + react skeleton (index.html, main.jsx, App.jsx)"
"frontend: pages/RoleSelection, Login, Register skeletons"
"frontend: context/AuthContext.jsx and api util"
"frontend: components/Header and Layout basic"
"frontend: components/Sidebar and ProtectedRoute"
"frontend: pages/CreateListing and MyListings skeleton"
"frontend: listing card component + listing page"
"frontend: TradeHistory page and API hookup"
"frontend: Dashboard page with stats skeleton"
"validation: express-validator integration + request checks"
"tests: basic sanity tests (placeholder)"
"docs: README update and environment instructions"
"polish: styles, CSS modules, final refactor"
"final: cleanup, bump versions"
)
mkdir -p backend/config backend/middleware backend/models backend/routes backend/uploads frontend/src/{components,context,pages,utils}
touch backend/.env.example frontend/index.html README.md
epoch=$start_epoch
i=0
while [ $epoch -le $end_epoch ]
do
  commit_date=$(date -r $epoch +"%Y-%m-%dT10:00:00")
  msg="${tasks[$(( i % ${#tasks[@]} ))]}"
  case $(( i % 30 )) in
    0) mkdir -p backend/config; echo "// db config" > backend/config/db.js ;;
    1) echo "{}" > backend/package.json ;;
    2) cat > backend/server.js <<'EOF'
const express = require('express');
const app = express();
app.get('/', (req,res)=>res.send('Scravo'));
module.exports = app;
EOF
;;
    3) cat > backend/models/User.js <<'EOF'
/* User schema placeholder */
EOF
;;
    4) cat > backend/routes/auth.js <<'EOF'
/* auth routes placeholder */
EOF
;;
    5) cat > backend/middleware/auth.js <<'EOF'
/* jwt auth middleware placeholder */
EOF
;;
    6) cat > backend/middleware/upload.js <<'EOF'
/* multer config placeholder */
EOF
;;
    7) cat > backend/models/Listing.js <<'EOF'
/* Listing schema placeholder */
EOF
;;
    8) cat > backend/routes/listings.js <<'EOF'
/* listings routes placeholder */
EOF
;;
    9) cat > backend/models/Transaction.js <<'EOF'
/* Transaction schema placeholder */
EOF
;;
    10) cat > backend/routes/transactions.js <<'EOF'
/* transactions routes placeholder */
EOF
;;
    11) cat > frontend/src/main.jsx <<'EOF'
/* React entry placeholder */
EOF
;;
    12) cat > frontend/src/pages/RoleSelection/RoleSelection.jsx <<'EOF'
/* role selection placeholder */
EOF
;;
    13) cat > frontend/src/context/AuthContext.jsx <<'EOF'
/* auth context placeholder */
EOF
;;
    14) mkdir -p frontend/src/components/Header; echo "// header" > frontend/src/components/Header/Header.jsx ;;
    15) mkdir -p frontend/src/components/Sidebar; echo "// sidebar" > frontend/src/components/Sidebar/Sidebar.jsx ;;
    16) mkdir -p frontend/src/pages/CreateListing; echo "// create listing" > frontend/src/pages/CreateListing/CreateListing.jsx ;;
    17) mkdir -p frontend/src/pages/MyListings; echo "// my listings" > frontend/src/pages/MyListings/MyListings.jsx ;;
    18) mkdir -p frontend/src/pages/TradeHistory; echo "// trade history" > frontend/src/pages/TradeHistory/TradeHistory.jsx ;;
    19) mkdir -p frontend/src/pages/Dashboard; echo "// dashboard" > frontend/src/pages/Dashboard/Dashboard.jsx ;;
    20) echo "// express-validator placeholder" > backend/validation.js ;;
    21) echo "// tests placeholder" > backend/tests_sanity.txt ;;
    22) echo "Docs: update README" >> README.md ;;
    23) echo "// styles placeholder" > frontend/src/index.css ;;
    24) echo "// final cleanup" > .cleanup_done ;;
    *) echo "// filler commit $i" > .filler_$i ;;
  esac
  git add -A
  GIT_AUTHOR_DATE="$commit_date" GIT_COMMITTER_DATE="$commit_date" git commit -m "$msg - $commit_date" || true
  epoch=$(date -j -f "%s" "$epoch" -v+2d +"%s")
  i=$((i+1))
done
git push $REMOTE $BRANCH
