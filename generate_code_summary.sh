#!/bin/bash
# Writes project_code_summary.md: a diagram, the file tree and all source code.
set -euo pipefail
cd "$(dirname "$0")"

output_file="project_code_summary.md"

# Tracked and new files that exist on disk, minus ignored ones and the summary itself
list_files() {
    git ls-files -co --exclude-standard -- "$@" | LC_ALL=C sort -u | while IFS= read -r file; do
        if [ -f "$file" ] && [ "$file" != "$output_file" ]; then echo "$file"; fi
    done
}

# Built from imports, URL strings, Rails routes and Orbat::Service calls, so it follows the code
diagram() {
    list_files '*.js' '*.gjs' plugin.rb | tr '\n' '\0' | xargs -0 awk '
        function node(name,   id) {
            id = name
            gsub(/[^A-Za-z0-9]/, "_", id)
            return "n_" id "[\"" name "\"]"
        }
        function edge(from, to) {
            if (!seen[from, to]++) print "  " node(from) " --> " node(to)
        }
        function resolve(from, path) {
            sub(/\/[^\/]*$/, "", from)
            sub(/^\.\//, "", path)
            while (sub(/^\.\.\//, "", path)) if (!sub(/\/[^\/]*$/, "", from)) from = ""
            return from (from == "" ? "" : "/") path
        }
        BEGIN { print "flowchart LR" }
        { sub(/\r$/, "") }
        FNR == 1 {
            file = FILENAME
            sub(/^assets\/javascripts\/discourse\//, "", file)
            sub(/\.g?js$/, "", file)
            # Ember pairs these by name instead of importing them
            if (file ~ /^(routes|controllers)\//) {
                template = file
                sub(/^[^\/]*/, "templates", template)
                edge(file, template)
            }
        }
        FILENAME != "plugin.rb" {
            if (match($0, /from "\.\.?\/[^"]+"/))
                edge(file, resolve(file, substr($0, RSTART + 6, RLENGTH - 7)))
            line = $0
            while (match(line, /["`]\/(orbat\.json|admin\/|uniform\/|user-badges\/)[^"`]*["`]/)) {
                url = substr(line, RSTART + 1, RLENGTH - 2)
                line = substr(line, RSTART + RLENGTH)
                gsub(/\$\{[^}]*\}/, ":id", url)
                edge(file, url)
            }
            next
        }
        /^ *on\(/ { action = "Discourse events" }
        /^ *class [A-Za-z]+Controller/ {
            controller = $2
            sub(/Controller$/, "", controller)
            gsub(/[A-Z]/, "_&", controller)
            controller = "orbat/" tolower(substr(controller, 2))
        }
        /^ *def / { action = controller "#" $2 }
        /^ *(get|post|put|delete) "/ {
            split($0, part, "\"")
            edge(part[2], part[4])
        }
        match($0, /Orbat::Service\.[a-z_]+/) { edge(action, substr($0, RSTART, RLENGTH)) }
    '
}

tree_view() {
    list_files | awk -F/ '{
        path = ""
        for (i = 1; i <= NF; i++) {
            path = path "/" $i
            if (!seen[path]++) printf "%*s%s%s\n", (i - 1) * 2, "", $i, (i < NF ? "/" : "")
        }
    }'
}

{
    echo "# Project code summary"
    echo
    echo "Generated on: $(date '+%Y-%m-%d %H:%M:%S %z')"
    printf '\n## Overview\n\n```mermaid\n'
    diagram
    printf '```\n\n## Files\n\n```text\n'
    tree_view
    printf '```\n\n## Code\n'
    list_files '*.js' '*.gjs' '*.scss' '*.yml' '*.rb' | while IFS= read -r file; do
        language="${file##*.}"
        [ "$language" = "gjs" ] && language="js"
        # Four backticks, so code containing ``` cannot close the block
        printf '\n### %s\n\n````%s\n' "$file" "$language"
        tr -d '\r' < "$file"
        printf '\n````\n'
    done
} > "$output_file"

echo "Code summary written to $output_file"
