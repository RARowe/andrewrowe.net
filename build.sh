src="src"
dist="docs"

rm -rf "$dist"
mkdir -p "$dist"

find "$src" -name "*.md" | while read -r file; do
    target_file="$dist/${file#$src/}"
    target_file="${target_file%.md}.html"

    mkdir -p $(dirname "$target_file")

    pandoc "$file" --template=template.html --metadata title='Andrew Rowe' --variable title="" --lua-filter=change-links.lua -o "$target_file" &
done

find "$src" -type f -not -name "*.md" | while read -r file; do
    target_file="$dist/${file#$src/}"
    mkdir -p $(dirname "$target_file")
    cp -f "$file" "$target_file"
done

# Move sources to docs/ for download
cp build.sh docs/build.sh.txt
mkdir docs/chant
mkdir docs/chant/christmas
cp -R chant/ docs/

