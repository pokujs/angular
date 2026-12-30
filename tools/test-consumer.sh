set -euo pipefail

consumer=$(mktemp -d)
trap 'rm -rf "$consumer"' EXIT
npm pack --pack-destination "$consumer"
mkdir "$consumer/tests"
grep -Fxq 'npm i -D poku tsx @pokujs/angular' README.md
sed -n '/^\/\/ poku.config.js$/,/^```$/p' README.md | sed '1d;$d' > "$consumer/poku.config.js"
sed -n '/^\/\/ tests\/counter.test.ts$/,/^```$/p' README.md | sed '1d;$d' > "$consumer/tests/counter.test.ts"

cd "$consumer"
test -s poku.config.js
test -s tests/counter.test.ts
printf '{"private":true,"type":"module"}\n' > package.json
npm install -D ./*.tgz poku@4.6.0 tsx happy-dom@20 @happy-dom/global-registrator@20 \
  @angular/common@21 @angular/compiler@21 @angular/core@21 \
  @angular/platform-browser@21 @angular/platform-browser-dynamic@21
for mode in process none; do
  ./node_modules/.bin/poku tests --isolation="$mode" | tee output.log
  grep -Fq '● increments the counter' output.log
done
