#!/bin/sh

input=$(cat)
root=$(git rev-parse --show-toplevel 2>/dev/null) || exit 0
branch=$(git -C "$root" branch --show-current 2>/dev/null)

field() {
  sed -n "s/^$1:[[:space:]]*//p" "$2" | head -n 1 | tr -d '\r' | sed 's/[[:space:]]*$//'
}

current=''
drafts=''

for file in "$root"/.docs/plans/*.md "$root"/docs/plans/*.md; do
  [ -f "$file" ] || continue
  path=${file#"$root"/}
  case $path in *[[:space:]\`]*) continue ;; esac

  [ -n "$(field Card "$file")" ] || continue
  status=$(field Status "$file")
  case $status in
    entendendo | 'aguardando aprovação' | aprovado) ;;
    *) continue ;;
  esac

  plan_branch=$(field Branch "$file")
  if [ -z "$plan_branch" ]; then
    drafts="$drafts- $path ($status)
"
  elif [ "$plan_branch" = "$branch" ]; then
    current="$current- $path ($status)
"
  fi
done

plans=${current:-$drafts}
[ -n "$plans" ] || exit 0

printf 'Planos abertos do team-kit:\n%s' "$plans"

if printf '%s' "$input" | grep -q '"source"[[:space:]]*:[[:space:]]*"compact"'; then
  printf '%s\n' 'O contexto foi compactado. Se estava trabalhando em um destes planos, releia o arquivo e o git diff e continue com a skill team-kit:task.'
else
  printf '%s\n' 'Se o dev quiser continuar, use a skill team-kit:task para retomar. Se ele pedir outra coisa, atenda o pedido.'
fi
