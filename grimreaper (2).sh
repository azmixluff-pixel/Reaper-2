#!/data/data/com.termux/files/usr/bin/env bash
R='\033[0m'; B='\033[1m'; D='\033[2m'; G='\033[32m'; Y='\033[33m'; RED='\033[31m'; C='\033[36m'; M='\033[35m'; BR='\033[91m'
UA="Mozilla/5.0 (Linux; Android 13) GRIMREAPER/1.2"

read -r -d '' ART <<'SKULL_ART'
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣀⣀⣠⠤⠤⠤⠤⠤⢄⣀⣀⡀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⠶⠒⠃⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠚⠒⠦⣀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣀⠶⠛⠀⠀⠀⠀⠀⠀⠀⣀⡰⠶⠶⠆⠆⠲⠰⢀⢀⠀⠀⠀⠋⢆⣆
⠀⠀⠀⠀⠀⠀⠀⣠⣴⠶⠶⠟⠛⠛⠛⠷⠶⣤⣤⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣤⡶⠛⠀⢀⠀⠀⠀⠀⡀⣀⠆⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠖⣀⢀⠈⠈⣆⣆
⠀⠀⠀⠀⠀⢀⡾⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠋⠶⣤⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣤⡜⠀⠀⠀⠀⠈⠶⠀⡀⠒⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠀⡀⠈⠈⣆
⠀⠀⠀⠀⢀⡞⠀⠀⠈⠁⠈⠑⠂⠀⠰⠀⠀⠀⠀⠀⠀⠀⠑⣆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠠⠌⠁⠀⠀⠤⢀⠀⠀⣀⠒⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠁⠀⡀⠘⣆
⠀⠀⠀⠀⡎⡆⠀⢀⣀⡠⠤⠄⠀⠐⠀⠀⠀⠀⢀⠀⠀⠀⠀⠘⣟⣇⠀⠀⠀⠀⠀⢀⡸⠃⠸⠢⢄⠀⠀⠈⠀⡰⠈⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡀⡀⢀⢀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠁⠀⠘⣆
⠀⠀⠀⠀⡇⠁⠀⠈⠉⢁⣀⡀⢐⠀⠀⠀⠀⢀⢐⠀⠀⠀⠀⠀⠈⠘⣆⠀⠀⠀⢠⠏⢡⡀⠀⠀⠈⠀⠀⡸⡹⠀⠀⠀⠀⠀⠀⠀⡀⠜⠊⠉⠑⠪⢄⠀⠀⠐⠢⠰⠀⠀⠀⠀⠀⠀⠀⠀⠀⠃⠀⡂
⠀⠀⠀⠀⡇⡄⠀⠰⠞⠋⠈⠁⠈⠠⡄⠀⠀⠀⢀⠁⠀⠀⠀⠀⠀⠀⠈⢆⠀⢰⠏⠀⠀⠘⠰⢦⠀⠀⡼⠁⠀⠀⠀⠀⠀⡄⠤⠋⠁⠀⠀⠀⠀⠀⠈⠈⠠⢄⠀⠀⢣⢃⠀⠀⠀⠀⠀⠀⠀⠀⡂⡇
⠀⠀⠀⠀⣇⡇⠀⠀⠀⢠⡴⠆⠀⠀⠈⠀⠀⠀⠀⠀⠁⠒⡄⡀⡀⠀⡄⠊⢡⣿⠇⠘⠳⢦⠀⣈⠀⣼⡿⠀⠀⠀⠀⠀⡞⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠐⢠⠀⠲⠀⠀⠀⠀⠀⠀⠀⠀⡆
⠀⠀⠀⠀⢘⣧⠀⠀⠈⠁⠀⠀⠀⠀⠸⠈⠀⠀⠀⠀⠀⠃⠅⠁⠁⠮⠀⠀⣠⢏⢐⢢⣄⡀⠈⠉⠁⡼⠁⠀⠀⠀⠀⠜⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠂⠀⣿⠀⠀⠀⠀⠀⠀⠀⠇
⠀⠀⠀⠀⠈⢿⢧⡀⠀⠀⢀⣠⠀⢀⣠⠐⠨⠀⠀⠀⠀⠀⠀⠅⠊⠑⠀⢰⣏⠘⡞⡆⠈⠑⠒⢢⢸⠀⠀⠀⠀⠀⠤⠞⠇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠱⣿⠀⠀⠀⠀⠀⠀⠀⡇
⠀⠀⠀⠀⠀⠈⢯⠁⢠⡔⠊⢁⣠⠈⢁⢀⠐⠀⠠⠀⠀⠀⠀⢄⠀⢆⠀⡰⣇⢀⡀⠐⢢⢄⡀⢀⢨⠀⠀⠀⠀⠀⠀⢨⠗⢅⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⠀⠀⠀⠀⠀⠀⠀⠇
⠀⠀⠀⠀⠀⠀⠈⢧⢎⠁⠘⠋⢁⢰⠸⠈⢀⣴⠀⣠⠅⡄⠄⢥⢣⠅⡘⠿⡃⠈⠙⢳⢶⣆⡀⠸⠀⠀⠀⠀⠀⠀⠤⡸⡅⠎⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣽⠀⠀⠀⠀⠀⠀⢀⠅
⠀⠀⠀⠀⠀⠀⠀⠈⢿⢇⠀⠰⢸⠈⢀⠰⠈⢀⠀⠀⠉⡁⡇⡰⠃⠰⠃⢠⣇⠰⢆⡀⠈⠉⠁⠀⠰⠀⠀⠀⢀⢰⢀⢚⢳⠀⠀⠀⠀⠀⠀⠀⢀⣀⡰⣰⠰⠰⠰⠰⠀⠀⠀⣿⡀⠀⠀⠀⠀⣠⠃
⠀⠀⠀⠀⠀⠀⠀⠀⠈⠏⢧⣀⢀⣰⠸⠀⠰⠉⢀⡶⠀⢁⡀⡃⣀⢃⠀⠰⣓⣃⣀⡈⠱⠶⠰⠀⠀⠀⠀⢀⡘⢊⢏⢸⠏⠀⠀⠀⠀⠀⣀⠊⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⢏⡀⠀⠀⠀⠰⣃
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠟⢯⠸⢠⠉⠁⣠⠟⠀⠀⡃⡃⠐⡳⠃⠀⠈⢫⣿⣯⡉⢱⡶⠤⠄⠀⠀⠤⢚⢴⠊⠋⠜⠀⠀⠀⠀⠀⠐⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⠏⠀⠀⠀⠀⣰⠃
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢳⣬⠀⠐⠈⠀⡀⠠⢢⠃⣠⠃⠀⠀⡀⠈⠛⢫⣫⢙⣱⡤⠄⢰⢰⡍⢐⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⡟⠀⠀⠀⠀⣠⠃
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⢻⣼⢠⣀⡈⠂⠃⠀⡃⠀⠀⠀⠃⠀⠀⠘⢩⡟⢋⢉⢩⢡⠚⠉⠙⠀⢠⠀⠀⠠⡄⡄⡄⠂⠀⠀⠀⠀⠀⠀⢀⣤⣤⠀⠀⣠⠋⠀⠀⠀⠀⣠⠃
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⡟⠼⣛⠭⠈⠂⡄⠀⠀⠀⠀⡄⢀⡄⠀⠀⠀⢠⠔⠐⠀⠀⠀⠀⠀⠀⢫⠀⠀⠀⠘⡽⡄⠀⠀⠀⠀⠀⠀⠀⢾⡉⠛⠷⠾⠀⠀⠀⠀⠀⣠⠃
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⢻⡄⠀⠀⠀⠀⠀⣣⠀⠀⡄⡄⠀⡄⠀⢸⡇⠘⠂⢀⡠⠖⠒⠒⠒⠒⠒⠯⠤⢄⠒⠒⠙⠙⡤⡄⠀⠀⠀⢀⡀⠈⢧⡀⠀⠀⠀⠀⠀⠀⡤⠃
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣾⡻⠶⠶⣀⣀⠀⠀⣧⠀⠀⡅⡅⠀⡇⠀⠈⢣⣆⣸⡁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⣄⠀⠀⠀⠈⠉⢄⡠⠄⠁⠀⠀⠈⠓⠶⠶⠶⠶⠚⠛
⠀⣴⠶⠶⠶⠶⢆⣀⣀⣀⡰⠶⠏⠈⠱⣆⡀⠀⠀⠿⠀⠭⠄⠀⠱⣶⡀⠱⡴⡄⠀⢀⠎⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⠀⣶⣄⠀⠀⠀⣄⣦⡄⠄⠂
⠈⠷⠶⣤⣤⡀⡀⠀⠀⠀⠀⠀⠀⠀⠀⢀⢾⡀⠀⠉⠶⣭⡁⠀⠐⣟⡍⢠⡍⠙⠛⠋⢠⣤⣤⣄⡀⠀⠀⠀⠀⢀⣤⠶⠁⣴⠈⠘⠒⠒⠃⡗⠛⠃⠁
⠀⠀⠀⠀⠀⠛⠛⠳⠶⠶⢢⣤⠔⠒⠈⠀⠈⠑⠀⠀⠀⠀⠛⠛⠛⣯⠉⠀⠀⠀⠀⡀⠀⠀⠐⠒⢨⢘⠒⠒⠒⠛⢀⣤⡼⠁⠀⠀⠀⠀⡌
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢐⠂⠤⠤⠂⣁⡶⠁⠀⠀⠀⠀⠀⠉⠡⢄⠀⠀⠀⠈⠒⠒⠒⠒⠉⠀⠁⠀⠀⡀⠤⠂
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠐⠂⠤⠤⠂⠉⡇⠤⠤⠤⠄⡀⡀⠀⠀⠈⠘⠛⠛⠛⢷⣲⠀⠀⠀⠀⡀⠤⠒⠁
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢐⠀⠀⠀⠀⡇⠀⠀⠀⠀⠀⠑⡄⠀⠀⠀⠀⠀⠀⠈⢳⢢⢲⠀⠚⠁
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠁⡀⠀⠀⠈⣧⠘⢆⠘⡆⠀⡰
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠁⠶⡄⠘⣯⢖⡔⠂⠃
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⠏⠀⠀⠀⠀⠀⢠⠔⠊⠁
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢧⣀⡀⠀⠀⠀⠀⠀⠀⠸⠄⠹⠽⠄⠀⠀⠀⡀⠀⠳
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢇⡈⠁⠇⠀⠨⠭⠭⠀⠀⠀⠀⠀⢠⠒⠀⠀⣱⡄⣒
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢷⠀⠀⠀⠀⠀⠀⠀⢀⣀⢰⠒⠀⠀⡀⡒⠉⠄⠉
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢧⡀⠀⢀⣀⡰⠈⢉⠀⠀⡀⠀⠀⢹⠹
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢿⠉⠁⢀⠀⠀⢘⡦⠰⠸⣄⢀⠞
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠧⠤⠌⠣⠔⠚⠀⠀⠀⠘⠊
SKULL_ART

ok(){ printf "  ${G}[✓]${R} %s\n" "$1"; }
bad(){ printf "  ${RED}[✗]${R} %s\n" "$1"; }
warn(){ printf "  ${Y}[!]${R} %s\n" "$1"; }
info(){ printf "  ${C}[i]${R} %s\n" "$1"; }
hit(){ printf "  ${B}${RED}[★]${R} ${B}%s${R}\n" "$1"; }

html_escape(){
  local s="$1"
  s="${s//&/&amp;}"
  s="${s//</&lt;}"
  s="${s//>/&gt;}"
  s="${s//\"/&quot;}"
  printf '%s' "$s"
}

sct(){
  local raw="$1"
  local n="${raw%%/*}"
  local rest="${raw#*/}"
  local total="${rest%% *}"
  local ttl="${rest#* }"
  local filled=$(( n * 20 / total ))
  local bar="" gap="" i
  for ((i=0;i<filled;i++)); do bar+="█"; done
  for ((i=filled;i<20;i++)); do gap+="░"; done
  printf "\n  [${BR}%s${D}%s${R}] %2d/%s  ${B}${M}▸ %s${R}\n" "$bar" "$gap" "$n" "$total" "$ttl"
}

FINDINGS_FILE=""
add_finding(){ printf '%s\x1f%s\x1f%s\x1f%s\x1f%s\n' "$1" "$2" "$3" "$4" "$5" >> "$FINDINGS_FILE"; }

LAST_SCORE=100; LAST_HIGH=0; LAST_MED=0; LAST_LOW=0

print_findings(){
  local f="$1"
  if [ ! -s "$f" ]; then
    printf "  ${G}tidak ada temuan kritis di permukaan.${R}\n"
    LAST_SCORE=100; LAST_HIGH=0; LAST_MED=0; LAST_LOW=0
    return
  fi
  local total_high=0 total_med=0 total_low=0
  local sev title detail impact fix
  while IFS=$'\x1f' read -r sev title detail impact fix; do
    case "$sev" in
      HIGH) local col="${RED}${B}HIGH  ${R}"; total_high=$((total_high+1));;
      MED)  local col="${Y}MED   ${R}"; total_med=$((total_med+1));;
      *)    local col="${C}LOW   ${R}"; total_low=$((total_low+1));;
    esac
    printf "  ${col}│ ${B}%s${R}\n" "$title"
    printf "        ${D}detail :${R} %s\n" "$detail"
    printf "        ${D}dampak :${R} %s\n" "$impact"
    printf "        ${D}fix    :${R} %s\n" "$fix"
    printf "\n"
  done < "$f"

  local total=$((total_high + total_med + total_low))
  local score=100
  score=$((score - total_high*15 - total_med*7 - total_low*2))
  [ "$score" -lt 0 ] && score=0
  printf "  ${D}────────────────────────────────────${R}\n"
  printf "  ${B}SKOR KEAMANAN :${R} "
  if [ "$score" -ge 80 ]; then printf "${G}%d/100${R}\n" "$score"
  elif [ "$score" -ge 50 ]; then printf "${Y}%d/100${R}\n" "$score"
  else printf "${RED}%d/100${R}\n" "$score"; fi
  printf "  ${D}HIGH:%d  MED:%d  LOW:%d${R}\n" "$total_high" "$total_med" "$total_low"
  LAST_SCORE="$score"; LAST_HIGH="$total_high"; LAST_MED="$total_med"; LAST_LOW="$total_low"
}

write_html_report(){
  local out="$1" target="$2" f="$3" score="$4" high="$5" med="$6" low="$7" outdir="$8"
  {
    printf '<!DOCTYPE html><html lang="id"><head><meta charset="UTF-8">'
    printf '<meta name="viewport" content="width=device-width, initial-scale=1">'
    printf '<title>GRIM REAPER Report - %s</title>' "$(html_escape "$target")"
    cat <<'CSS'
<style>
:root{--bg:#0a0a0a;--panel:#141414;--line:#2a2a2a;--red:#ff2d2d;--green:#2ecc71;--yellow:#f1c40f;--text:#e8e8e8;--muted:#9a9a9a}
*{box-sizing:border-box}
body{background:var(--bg);color:var(--text);font-family:'Courier New',monospace;margin:0;padding:24px}
h1{color:var(--red);font-size:20px;letter-spacing:2px;margin:0 0 4px}
.sub{color:var(--muted);font-size:13px;margin-bottom:20px}
.scorebox{display:flex;gap:16px;flex-wrap:wrap;margin-bottom:24px}
.card{background:var(--panel);border:1px solid var(--line);border-radius:8px;padding:14px 18px;min-width:110px}
.card .num{font-size:28px;font-weight:bold}
.card .lbl{color:var(--muted);font-size:11px;text-transform:uppercase;letter-spacing:1px}
.score-high{color:var(--green)} .score-mid{color:var(--yellow)} .score-low{color:var(--red)}
.finding{background:var(--panel);border:1px solid var(--line);border-left:4px solid var(--muted);border-radius:6px;padding:12px 16px;margin-bottom:10px}
.finding.HIGH{border-left-color:var(--red)}
.finding.MED{border-left-color:var(--yellow)}
.finding.LOW{border-left-color:#3498db}
.badge{display:inline-block;font-size:11px;font-weight:bold;padding:2px 8px;border-radius:4px;margin-right:8px}
.badge.HIGH{background:var(--red);color:#fff}
.badge.MED{background:var(--yellow);color:#000}
.badge.LOW{background:#3498db;color:#fff}
.ftitle{font-weight:bold;font-size:14px}
.frow{color:var(--muted);font-size:12px;margin-top:4px}
.frow b{color:var(--text)}
ul.subs{columns:2;font-size:12px;color:var(--muted)}
footer{color:var(--muted);font-size:11px;margin-top:30px;border-top:1px solid var(--line);padding-top:10px}
</style>
CSS
    printf '</head><body>'
    printf '<h1>&#9760; GRIM REAPER &mdash; LAPORAN SCAN</h1>'
    printf '<div class="sub">target: %s &nbsp;&middot;&nbsp; dibuat: %s</div>' "$(html_escape "$target")" "$(date '+%Y-%m-%d %H:%M:%S')"
    local sclass="score-low"
    [ "$score" -ge 50 ] && sclass="score-mid"
    [ "$score" -ge 80 ] && sclass="score-high"
    printf '<div class="scorebox">'
    printf '<div class="card"><div class="num %s">%s/100</div><div class="lbl">skor keamanan</div></div>' "$sclass" "$score"
    printf '<div class="card"><div class="num" style="color:var(--red)">%s</div><div class="lbl">high</div></div>' "$high"
    printf '<div class="card"><div class="num" style="color:var(--yellow)">%s</div><div class="lbl">medium</div></div>' "$med"
    printf '<div class="card"><div class="num" style="color:#3498db">%s</div><div class="lbl">low</div></div>' "$low"
    printf '</div>'
    if [ -s "$f" ]; then
      local sev title detail impact fix
      while IFS=$'\x1f' read -r sev title detail impact fix; do
        printf '<div class="finding %s"><span class="badge %s">%s</span><span class="ftitle">%s</span>' "$sev" "$sev" "$sev" "$(html_escape "$title")"
        printf '<div class="frow"><b>detail:</b> %s</div>' "$(html_escape "$detail")"
        printf '<div class="frow"><b>dampak:</b> %s</div>' "$(html_escape "$impact")"
        printf '<div class="frow"><b>fix:</b> %s</div></div>' "$(html_escape "$fix")"
      done < "$f"
    else
      printf '<p style="color:var(--green)">Tidak ada temuan kritis di permukaan.</p>'
    fi
    if [ -s "$outdir/subdomains.txt" ]; then
      printf '<h3 style="color:var(--red);margin-top:30px">Subdomain (crt.sh)</h3><ul class="subs">'
      local sd
      while IFS= read -r sd; do printf '<li>%s</li>' "$(html_escape "$sd")"; done < "$outdir/subdomains.txt"
      printf '</ul>'
    fi
    printf '<footer>generated by GRIM REAPER v1.2 &middot; author: hazz</footer>'
    printf '</body></html>'
  } > "$out"
}

spin(){
  local label="$1"; shift
  local frames=("⠋" "⠙" "⠹" "⠸" "⠼" "⠴" "⠦" "⠧" "⠇" "⠏")
  local cols=("$RED" "$BR" "$M" "$C")
  local i=0 pid cidx
  "$@" &
  pid=$!
  printf "  ${D}%-16s${R} " "$label"
  while kill -0 "$pid" 2>/dev/null; do
    cidx=$(( (i/3) % 4 ))
    printf "\r  ${D}%-16s${R} ${cols[$cidx]}%s${R} " "$label" "${frames[$((i % 10))]}"
    sleep 0.08; i=$((i+1))
  done
  wait "$pid" 2>/dev/null
  printf "\r  ${D}%-16s${R} ${G}✓ selesai${R}   \n" "$label"
}

spin_wait(){
  local label="$1"; shift
  local -a pids=("$@")
  local frames=("⠋" "⠙" "⠹" "⠸" "⠼" "⠴" "⠦" "⠧" "⠇" "⠏")
  local cols=("$RED" "$BR" "$M" "$C")
  local i=0 cidx
  printf "  ${D}%-16s${R} " "$label"
  while :; do
    local alive=0 p
    for p in "${pids[@]}"; do kill -0 "$p" 2>/dev/null && alive=1; done
    [ "$alive" -eq 0 ] && break
    cidx=$(( (i/3) % 4 ))
    printf "\r  ${D}%-16s${R} ${cols[$cidx]}%s${R} " "$label" "${frames[$((i % 10))]}"
    sleep 0.08; i=$((i+1))
  done
  wait "${pids[@]}" 2>/dev/null
  printf "\r  ${D}%-16s${R} ${G}✓ selesai${R}   \n" "$label"
}

print_glossy_art(){
  local -a lines
  mapfile -t lines <<< "$ART"
  local total=${#lines[@]}
  local grad=(255 224 217 210 203 196 196 160 160 124 124 88 52)
  local n=${#grad[@]}
  local denom=$(( total>1 ? total-1 : 1 ))
  local i idx
  for ((i=0;i<total;i++)); do
    idx=$(( i*(n-1)/denom ))
    printf "\033[38;5;%sm%s\033[0m\n" "${grad[$idx]}" "${lines[$i]}"
  done
}

shimmer_sweep(){
  local -a lines; mapfile -t lines <<< "$ART"
  local total=${#lines[@]}
  local grad=(255 224 217 210 203 196 196 160 160 124 124 88 52)
  local ng=${#grad[@]}
  local denom=$(( total>1 ? total-1 : 1 ))
  local pass i idx hi j
  for ((pass=-3; pass<total+3; pass++)); do
    clear 2>/dev/null
    for ((i=0;i<total;i++)); do
      idx=$(( i*(ng-1)/denom ))
      hi=0
      for ((j=-1;j<=1;j++)); do [ $((pass+j)) -eq "$i" ] && hi=1; done
      if [ "$hi" = "1" ]; then
        printf "\033[1;38;5;231m%s\033[0m\n" "${lines[$i]}"
      else
        printf "\033[38;5;%sm%s\033[0m\n" "${grad[$idx]}" "${lines[$i]}"
      fi
    done
    sleep 0.02
  done
}

boot_sequence(){
  spin "core modules  " sleep 0.18
  spin "sig database  " sleep 0.15
  spin "waf detector  " sleep 0.12
  spin "net sockets   " sleep 0.1
  printf "  ${G}${B}[ READY ]${R}\n\n"
}

export_ascii(){
  local out="$HOME/grim_reports/skull_ascii.txt"
  mkdir -p "$HOME/grim_reports"
  printf '%s\n' "$ART" > "$out"
  printf "\n"
  printf '%s\n' "$ART"
  printf "\n  ${D}tersimpan di:${R} %s\n  ${D}buka file itu buat salin bersih, gak kebawa kode warna/wrap terminal.${R}\n\n" "$out"
}

__BANNER_FIRST=1
banner(){
  clear 2>/dev/null
  if [ "$__BANNER_FIRST" = "1" ]; then
    shimmer_sweep
    local title="GRIM REAPER v1.2" k
    printf "  ${B}${RED}"
    for ((k=0;k<${#title};k++)); do printf "%s" "${title:$k:1}"; sleep 0.012; done
    printf "${R} ${D}· author: hazz${R}\n\n"
    boot_sequence
    __BANNER_FIRST=0
  else
    print_glossy_art
    printf "  ${B}${RED}GRIM REAPER v1.2${R} ${D}· author: hazz${R}\n"
  fi
  printf "  ${D}────────────────────────────────────${R}\n\n"
}

probe_parallel(){
  local t="$1" outfile="$2"; shift 2
  local -a paths=("$@")
  local tmp="$outfile.tmp"; : > "$tmp"
  local p
  for p in "${paths[@]}"; do
    (
      code=$(curl -sS -m 5 -o /dev/null -w '%{http_code}' -A "$UA" "$t$p" 2>/dev/null || echo 000)
      if [ "$code" = "200" ]; then printf 'HIT 200 %s\n' "$t$p" >> "$tmp"
      elif [ "$code" = "301" ] || [ "$code" = "302" ] || [ "$code" = "401" ] || [ "$code" = "403" ]; then
        printf 'WARN %s %s\n' "$code" "$t$p" >> "$tmp"
      fi
    ) &
  done
  wait
  sort -u "$tmp" 2>/dev/null > "$outfile"; rm -f "$tmp"
}

scan_target(){
  local input="$1"
  local t="$input"
  if [[ "$t" == http://* || "$t" == https://* ]]; then t="${t%/}"; else t="https://${t%/}"; fi
  local host="${t#https://}"; host="${host#http://}"; host="${host%%/*}"
  local OUT="$HOME/grim_reports/${host}_$(date +%s)"
  mkdir -p "$OUT"
  FINDINGS_FILE="$OUT/findings.txt"; : > "$FINDINGS_FILE"

  printf "  ${D}target :${R} ${B}%s${R}\n  ${D}report :${R} %s/\n" "$t" "$OUT"

  sct "0/13 KONEKSI"
  local err
  err=$(curl -sS -L --http1.1 -m 8 -A "$UA" -D "$OUT/headers.txt" -o "$OUT/index.html" "$t" 2>&1 >/dev/null)
  if [ $? -ne 0 ]; then
    if [[ "$t" == https://* ]]; then
      t="http://${t#https://}"
      err=$(curl -sS -L --http1.1 -m 8 -A "$UA" -D "$OUT/headers.txt" -o "$OUT/index.html" "$t" 2>&1 >/dev/null)
    fi
    if [ $? -ne 0 ]; then bad "gagal konek: ${err:-unknown}"; return 1; fi
  fi
  ok "target hidup"

  sct "1/13 FINGERPRINT & WAF"
  spin "fingerprint" sleep 0.2
  local SRV PWR CMS WAF
  SRV=$(grep -i '^server:' "$OUT/headers.txt" 2>/dev/null | head -1 | cut -d' ' -f2- | tr -d '\r'); [ -z "$SRV" ] && SRV="-"
  PWR=$(grep -i '^x-powered-by:' "$OUT/headers.txt" 2>/dev/null | head -1 | cut -d' ' -f2- | tr -d '\r'); [ -z "$PWR" ] && PWR="-"
  CMS=$(grep -oiE '(wordpress|joomla|drupal|laravel|django|react|next\.js|nginx|apache|cloudflare|shopify|magento|vercel|netlify)' "$OUT/index.html" 2>/dev/null | sort -u | paste -sd, -); [ -z "$CMS" ] && CMS="-"
  WAF="-"
  if grep -qi '^cf-ray:' "$OUT/headers.txt" 2>/dev/null || grep -qi 'cloudflare' "$OUT/headers.txt" 2>/dev/null; then WAF="Cloudflare"
  elif grep -qi '^x-sucuri-id:\|^x-sucuri-cache:' "$OUT/headers.txt" 2>/dev/null; then WAF="Sucuri"
  elif grep -qi '^x-iinfo:\|incapsula' "$OUT/headers.txt" 2>/dev/null; then WAF="Imperva/Incapsula"
  elif grep -qi 'akamaighost\|^x-akamai' "$OUT/headers.txt" 2>/dev/null; then WAF="Akamai"
  elif grep -qi '^x-amz-cf-id:\|^x-amz-cf-pop:' "$OUT/headers.txt" 2>/dev/null; then WAF="Amazon CloudFront"
  elif grep -qi '^x-azure-ref:' "$OUT/headers.txt" 2>/dev/null; then WAF="Azure Front Door"
  elif grep -qi '^x-datadome:' "$OUT/headers.txt" 2>/dev/null; then WAF="DataDome"
  fi
  info "server    : $SRV"
  info "powered-by: $PWR"
  info "cms hints : $CMS"
  info "waf/cdn   : $WAF"
  if [ "$PWR" != "-" ]; then
    add_finding "LOW" "X-Powered-By Terbuka" "$PWR" "Teknologi backend terbuka ke publik, memudahkan attacker memilih exploit sesuai versi." "Matikan header X-Powered-By di konfigurasi server."
  fi
  if [ "$WAF" != "-" ]; then
    add_finding "LOW" "WAF/CDN Terdeteksi: $WAF" "Header mengindikasikan proteksi $WAF aktif." "Payload mentah XSS/SQLi kemungkinan ke-filter WAF sebelum sampai app, jadi hasil negatif di step lain belum tentu berarti bersih total." "Tidak perlu di-fix, ini catatan recon buat interpretasi hasil."
  fi

  sct "2/13 CRAWL LINK & JS"
  printf '%s\n' "$t" > "$OUT/urls.txt"
  local tmp="$OUT/.links.$$"
  grep -oE 'href="[^"]+"' "$OUT/index.html" 2>/dev/null | sed -E 's/^href="//; s/"$//' > "$tmp" || true
  local l full
  while IFS= read -r l; do
    [ -z "$l" ] && continue
    if [[ "$l" == http* || "$l" == //* || "$l" == javascript:* || "$l" == mailto:* || "$l" == tel:* || "$l" == \#* ]]; then continue; fi
    if [[ "$l" == /* ]]; then full="https://${host}${l}"; else full="https://${host}/${l}"; fi
    grep -qxF "$full" "$OUT/urls.txt" 2>/dev/null || printf '%s\n' "$full" >> "$OUT/urls.txt"
  done < "$tmp"
  rm -f "$tmp"
  local TOTAL; TOTAL=$(wc -l < "$OUT/urls.txt" | tr -d ' ')
  if [ "$TOTAL" -le 1 ]; then warn "tidak ada link internal"; else ok "$((TOTAL-1)) link internal"; fi

  local jstmp="$OUT/.jsraw.$$"
  grep -oE '<script[^>]+src="[^"]+"' "$OUT/index.html" 2>/dev/null | grep -oE 'src="[^"]+"' | sed -E 's/^src="//; s/"$//' > "$jstmp" || true
  : > "$OUT/jsfiles.txt"
  while IFS= read -r l; do
    [ -z "$l" ] && continue
    if [[ "$l" == http* ]]; then full="$l"
    elif [[ "$l" == //* ]]; then full="https:$l"
    elif [[ "$l" == /* ]]; then full="https://${host}${l}"
    else full="https://${host}/${l}"; fi
    printf '%s\n' "$full" >> "$OUT/jsfiles.txt"
  done < "$jstmp"
  rm -f "$jstmp"
  local JSCOUNT; JSCOUNT=$(wc -l < "$OUT/jsfiles.txt" 2>/dev/null | tr -d ' '); [ -z "$JSCOUNT" ] && JSCOUNT=0
  ok "$JSCOUNT file js ditemukan"

  sct "3/13 SENSITIVE PATHS"
  local SENS=(/.git/HEAD /.git/config /.git/logs/HEAD /.svn/entries /.DS_Store /robots.txt /sitemap.xml /phpinfo.php /info.php /server-status /actuator/env /wp-config.php.bak /backup.zip /db.sql /.htaccess /config.json /composer.json /package.json /admin /admin/login /api /api/v1 /graphql /swagger.json /openapi.json /api-docs /.env /.env.local /.env.production /.well-known/security.txt /wp-json/wp/v2/users /.npmrc /Dockerfile /docker-compose.yml /.aws/credentials /id_rsa /.vscode/sftp.json /debug.log /error_log /config.php.bak)
  spin "probe ${#SENS[@]} path" probe_parallel "$t" "$OUT/paths.txt" "${SENS[@]}"
  if [ -s "$OUT/paths.txt" ]; then
    while IFS= read -r l; do
      case "$l" in
        HIT*)
          local url="${l#HIT 200 }"
          hit "${l#HIT }"
          add_finding "HIGH" "Path Sensitif Terbuka: ${url}" "URL ${url} mengembalikan HTTP 200." "File/endpoint internal bisa diakses siapa saja — data rahasia, source code, atau kredensial bisa bocor." "Blokir akses publik ke ${url}, pindahkan ke area auth atau hapus dari server."
          ;;
        WARN*) warn "${l#WARN }";;
      esac
    done < "$OUT/paths.txt"
  else
    ok "tidak ada path sensitif terbuka"
  fi

  sct "4/13 SECURITY HEADERS"
  local MISS=0 h
  for h in x-frame-options content-security-policy strict-transport-security x-content-type-options referrer-policy permissions-policy cross-origin-opener-policy; do
    if grep -qi "^$h:" "$OUT/headers.txt" 2>/dev/null; then ok "$h"
    else
      bad "$h MISSING"; MISS=$((MISS+1))
      case "$h" in
        x-frame-options) add_finding "MED" "Header X-Frame-Options Hilang" "Response tidak mengirim X-Frame-Options." "Halaman bisa di-embed di iframe situs lain — clickjacking." "Tambahkan X-Frame-Options: DENY atau SAMEORIGIN.";;
        content-security-policy) add_finding "MED" "Header CSP Hilang" "Tidak ada Content-Security-Policy." "Tidak ada pembatasan source script — XSS lebih mudah dieksekusi." "Tambahkan CSP minimal: default-src 'self'.";;
        strict-transport-security) add_finding "MED" "Header HSTS Hilang" "Tidak ada Strict-Transport-Security." "Browser bisa downgrade ke HTTP tanpa enkripsi (MITM)." "Tambahkan Strict-Transport-Security: max-age=31536000; includeSubDomains.";;
        x-content-type-options) add_finding "LOW" "Header X-Content-Type-Options Hilang" "Browser bisa menebak MIME type." "MIME sniffing bisa membuat file non-script dieksekusi sebagai script." "Tambahkan X-Content-Type-Options: nosniff.";;
        referrer-policy) add_finding "LOW" "Header Referrer-Policy Hilang" "URL referrer bisa bocor ke pihak ketiga." "Data sensitif di URL bisa ikut terkirim ke situs eksternal." "Tambahkan Referrer-Policy: no-referrer atau strict-origin.";;
        permissions-policy) add_finding "LOW" "Header Permissions-Policy Hilang" "Fitur browser tidak dibatasi." "Situs pihak ketiga yang embed halaman bisa pakai fitur sensitif (kamera, lokasi)." "Tambahkan Permissions-Policy: geolocation=(), camera=(), microphone=().";;
        cross-origin-opener-policy) add_finding "LOW" "Header COOP Hilang" "Tidak ada Cross-Origin-Opener-Policy." "Tanpa COOP, halaman rentan window-referencing attack dan info leak cross-origin gaya Spectre." "Tambahkan Cross-Origin-Opener-Policy: same-origin.";;
      esac
    fi
  done
  printf "  ${D}total hilang :${R} ${RED}%d${R}\n" "$MISS"

  sct "5/13 HTTP METHODS"
  local METHODS
  METHODS=$(curl -sS -m 5 -A "$UA" -X OPTIONS -D - -o /dev/null "$t" 2>/dev/null | grep -i '^allow:' | head -1 | cut -d' ' -f2- | tr -d '\r')
  if [ -n "$METHODS" ]; then
    info "allow     : $METHODS"
    local risky
    for risky in PUT DELETE TRACE CONNECT; do
      if printf '%s' "$METHODS" | grep -qiw "$risky"; then
        hit "method $risky diizinkan"
        add_finding "MED" "HTTP Method Berisiko: $risky" "Response OPTIONS mengizinkan method $risky." "Method ini bisa dipakai modifikasi/hapus resource (PUT/DELETE) atau Cross-Site Tracing (TRACE) kalau tidak dibatasi otorisasi aplikasi." "Nonaktifkan method yang tidak dipakai di web server/reverse proxy (LimitExcept di Apache, limit_except di nginx)."
      fi
    done
  else
    ok "OPTIONS tidak mengembalikan Allow header"
  fi

  sct "6/13 XSS REFLECTION"
  local PROBE="grim$(date +%s)zz"
  local xss_tmp="$OUT/.xss.$$"; : > "$xss_tmp"
  local param
  local -a xss_pids=()
  for param in q s search id page url redirect next ref callback name email; do
    (
      body=$(curl -sS -m 5 -A "$UA" "$t?$param=$PROBE" 2>/dev/null || true)
      printf '%s' "$body" | grep -q "$PROBE" && printf 'XSS %s\n' "$param" >> "$xss_tmp"
    ) &
    xss_pids+=("$!")
  done
  spin_wait "probe ${#xss_pids[@]} param" "${xss_pids[@]}"
  if [ -s "$xss_tmp" ]; then
    while IFS= read -r l; do
      local p="${l#XSS }"
      hit "param '$p' reflects → XSS surface"
      add_finding "HIGH" "Reflected XSS Surface: ?$p=" "Parameter $p merefleksikan input mentah di response." "Attacker bisa kirim link berisi script jahat yang dieksekusi di browser korban." "Encode output (htmlspecialchars) dan pasang CSP + validasi input di server."
    done < "$xss_tmp"
  else ok "tidak ada refleksi"; fi
  rm -f "$xss_tmp"

  sct "7/13 SQLi ERROR-BASED"
  local sqli_tmp="$OUT/.sqli.$$"; : > "$sqli_tmp"
  local -a sqli_pids=()
  for param in id page cat item product user; do
    (
      r=$(curl -sS -m 5 -A "$UA" "$t?$param=1'" 2>/dev/null || true)
      printf '%s' "$r" | grep -qiE "SQL syntax|mysql_fetch|ORA-[0-9]|PostgreSQL|sqlite3|syntax error.*SQL" && printf 'SQLi %s\n' "$param" >> "$sqli_tmp"
    ) &
    sqli_pids+=("$!")
  done
  spin_wait "probe ${#sqli_pids[@]} param" "${sqli_pids[@]}"
  if [ -s "$sqli_tmp" ]; then
    while IFS= read -r l; do
      local p="${l#SQLi }"
      hit "param '$p' → SQL error leak"
      add_finding "HIGH" "SQL Error Leak: ?$p=" "Single quote memicu pesan error SQL di response." "Bisa jadi pintu masuk SQL injection — data database bocor atau terhapus." "Gunakan prepared statement / parameterized query, matikan display_errors di produksi."
    done < "$sqli_tmp"
  else ok "tidak ada SQL error"; fi
  rm -f "$sqli_tmp"

  sct "8/13 CORS & OPEN REDIRECT"
  spin "cors/redirect" bash -c 'sleep 0.2'
  curl -sS -m 5 -A "$UA" -D "$OUT/cors.txt" -o /dev/null -H "Origin: https://evil.grim.example" "$t" 2>/dev/null || true
  if grep -qi '^access-control-allow-origin:' "$OUT/cors.txt" 2>/dev/null; then
    local A; A=$(grep -i '^access-control-allow-origin:' "$OUT/cors.txt" | head -1 | tr -d '\r')
    if printf '%s' "$A" | grep -q 'evil.grim.example'; then
      hit "CORS wildcard reflection"
      add_finding "HIGH" "CORS Misconfiguration (Reflect Origin)" "$A" "Situs manapun bisa baca response API ini dengan credential korban." "Batasi Access-Control-Allow-Origin ke whitelist domain, jangan reflect arbitrary Origin."
    else
      warn "$A"
      add_finding "LOW" "Header CORS Ditemukan" "$A" "Perlu dicek apakah origin yang diizinkan terlalu lebar." "Review whitelist origin di konfigurasi CORS."
    fi
  else ok "tidak ada ACAO"; fi
  local loc rp
  for rp in next redirect url return to goto; do
    loc=$(curl -sS -m 4 -A "$UA" -o /dev/null -w '%{redirect_url}' "$t?$rp=https://evil.example/" 2>/dev/null || true)
    if printf '%s' "$loc" | grep -q 'evil.example'; then
      hit "param '$rp' → open redirect"
      add_finding "MED" "Open Redirect: ?$rp=" "Parameter $rp mengalihkan ke domain eksternal." "Bisa dipakai phishing — link kredibel mengarah ke situs jahat." "Whitelist URL redirect yang diizinkan, tolak URL eksternal."
    fi
  done
  ok "open redirect dicek"

  sct "9/13 DIRECTORY LISTING"
  local dir_tmp="$OUT/.dir.$$"; : > "$dir_tmp"
  local d
  local -a dir_pids=()
  for d in /uploads/ /backup/ /files/ /assets/ /images/ /logs/ /tmp/; do
    (
      body=$(curl -sS -m 4 -A "$UA" "$t$d" 2>/dev/null || true)
      printf '%s' "$body" | grep -qi "Index of /" && printf 'DIR %s\n' "$d" >> "$dir_tmp"
    ) &
    dir_pids+=("$!")
  done
  spin_wait "probe ${#dir_pids[@]} dir" "${dir_pids[@]}"
  if [ -s "$dir_tmp" ]; then
    while IFS= read -r l; do
      local dp="${l#DIR }"
      hit "dir listing: $t$dp"
      add_finding "MED" "Directory Listing Terbuka: $dp" "Index of / muncul di $t$dp." "Semua file di direktori terlihat — backup, source, konfigurasi." "Matikan autoindex di server (Options -Indexes di Apache, autoindex off di nginx)."
    done < "$dir_tmp"
  else ok "tidak ada dir listing"; fi
  rm -f "$dir_tmp"

  sct "10/13 JS SECRETS SCAN"
  local js_tmp="$OUT/.jssecrets.$$"; : > "$js_tmp"
  local -a js_pids=()
  local jsurl jscount=0
  if [ -s "$OUT/jsfiles.txt" ]; then
    while IFS= read -r jsurl; do
      jscount=$((jscount+1))
      [ "$jscount" -gt 15 ] && break
      (
        body=$(curl -sS -m 6 -A "$UA" "$jsurl" 2>/dev/null || true)
        m=$(printf '%s' "$body" | grep -oE 'AKIA[0-9A-Z]{16}' | head -1)
        [ -n "$m" ] && printf 'SECRET AWS_KEY %s %s\n' "$jsurl" "$m" >> "$js_tmp"
        m=$(printf '%s' "$body" | grep -oE 'AIza[0-9A-Za-z_-]{35}' | head -1)
        [ -n "$m" ] && printf 'SECRET GOOGLE_API %s %s\n' "$jsurl" "$m" >> "$js_tmp"
        m=$(printf '%s' "$body" | grep -oE 'xox[baprs]-[0-9A-Za-z-]{10,}' | head -1)
        [ -n "$m" ] && printf 'SECRET SLACK_TOKEN %s %s\n' "$jsurl" "$m" >> "$js_tmp"
        m=$(printf '%s' "$body" | grep -oE -- '-----BEGIN (RSA |EC |)PRIVATE KEY-----' | head -1)
        [ -n "$m" ] && printf 'SECRET PRIVATE_KEY %s %s\n' "$jsurl" "$m" >> "$js_tmp"
        m=$(printf '%s' "$body" | grep -oiE "(api|access)[_-]?(key|token|secret)['\"][[:space:]]*[:=][[:space:]]*['\"][A-Za-z0-9_-]{16,}['\"]" | head -1)
        [ -n "$m" ] && printf 'SECRET GENERIC_KEY %s %s\n' "$jsurl" "$(printf '%s' "$m" | cut -c1-60)" >> "$js_tmp"
      ) &
      js_pids+=("$!")
    done < "$OUT/jsfiles.txt"
  fi
  if [ "${#js_pids[@]}" -gt 0 ]; then
    spin_wait "scan $jscount js" "${js_pids[@]}"
  else
    ok "tidak ada file js buat discan"
  fi
  if [ -s "$js_tmp" ]; then
    while IFS=' ' read -r tag kind jsurl val; do
      hit "secret $kind di $jsurl"
      add_finding "HIGH" "Secret Bocor di JS: $kind" "Pola $kind ditemukan di $jsurl (cuplikan: ${val:0:40})." "Key/token yang ketemu di file JS bisa dipakai siapa saja yang buka file itu — penyalahgunaan API, biaya cloud, atau akses data tanpa izin." "Pindahkan secret ke backend/environment server (jangan hardcode di JS client-side), dan rotate key yang ketahuan."
    done < "$js_tmp"
  else
    ok "tidak ada pola secret di JS yang diperiksa"
  fi
  rm -f "$js_tmp"

  sct "11/13 OPREK RESPONSE"
  local HID COM COOK TRV
  HID=$(grep -oiE '<input[^>]*type="hidden"[^>]*>' "$OUT/index.html" 2>/dev/null | head -5)
  if [ -n "$HID" ]; then
    hit "hidden input ditemukan"
    add_finding "LOW" "Hidden Form Field Terbuka" "$(printf '%s' "$HID" | tr '\n' ' ' | cut -c1-80)" "Field tersembunyi bisa dimanipulasi attacker (harga, role, token)." "Validasi semua hidden field di server, jangan percaya nilai dari client."
  fi
  COM=$(grep -oE '<!--[^>]+-->' "$OUT/index.html" 2>/dev/null | head -5)
  if [ -n "$COM" ]; then
    hit "komentar HTML (bocor info)"
    add_finding "LOW" "HTML Comment Bocor" "$(printf '%s' "$COM" | tr '\n' ' ' | cut -c1-80)" "Komentar developer bisa bocorin path internal, endpoint, atau catatan sensitif." "Strip komentar HTML di build produksi."
  fi
  COOK=$(grep -i '^set-cookie:' "$OUT/headers.txt" 2>/dev/null | head -5)
  if [ -n "$COOK" ]; then
    if ! printf '%s' "$COOK" | grep -qi 'httponly'; then
      warn "cookie tanpa HttpOnly"
      add_finding "MED" "Cookie Tanpa HttpOnly" "Set-Cookie tanpa flag HttpOnly." "Cookie bisa dicuri lewat XSS." "Tambahkan flag HttpOnly di semua cookie session."
    fi
    if ! printf '%s' "$COOK" | grep -qi 'secure'; then
      warn "cookie tanpa Secure"
      add_finding "MED" "Cookie Tanpa Secure" "Set-Cookie tanpa flag Secure." "Cookie bisa dikirim lewat HTTP biasa (MITM)." "Tambahkan flag Secure — cookie cuma boleh lewat HTTPS."
    fi
    if ! printf '%s' "$COOK" | grep -qi 'samesite'; then
      warn "cookie tanpa SameSite"
      add_finding "LOW" "Cookie Tanpa SameSite" "Set-Cookie tanpa atribut SameSite." "Tanpa SameSite, cookie bisa ikut terkirim di request cross-site — memudahkan CSRF." "Tambahkan SameSite=Lax atau Strict di cookie session."
    fi
  fi
  TRV=$(curl -sS -m 4 -A "$UA" -o /dev/null -w '%{http_code}' "$t/../../../../etc/passwd" 2>/dev/null || echo 000)
  if [ "$TRV" = "200" ]; then
    hit "path traversal /etc/passwd → 200"
    add_finding "HIGH" "Path Traversal" "$t/../../../../etc/passwd mengembalikan 200." "Attacker bisa baca file di luar root — config, kredensial, /etc/passwd." "Sanitasi path input, gunakan canonical path + chroot jail."
  fi
  [ ! -s "$FINDINGS_FILE" ] && ok "tidak ada temuan oprek"

  sct "12/13 TLS CERTIFICATE"
  local CERT
  CERT=$(echo | openssl s_client -connect "${host}:443" -servername "${host}" 2>/dev/null | openssl x509 -noout -subject -issuer -dates 2>/dev/null | tr -d '\r')
  if [ -n "$CERT" ]; then
    printf '%s\n' "$CERT" | sed 's/^/    /'
    local WEAK
    WEAK=$(echo | openssl s_client -connect "${host}:443" -servername "${host}" -tls1 2>&1 | grep -i "Cipher is" || true)
    if [ -n "$WEAK" ]; then
      warn "server masih menerima TLS 1.0"
      add_finding "MED" "TLS 1.0 Masih Aktif" "Handshake dengan protokol TLS 1.0 berhasil ke server ini." "TLS 1.0 sudah deprecated (kerentanan BEAST dll) dan ditolak PCI-DSS serta browser modern." "Matikan TLS 1.0/1.1 di konfigurasi server, minimal TLS 1.2."
    fi
  else
    warn "tidak ada TLS"
    add_finding "MED" "TLS Tidak Terdeteksi" "Tidak ada sertifikat TLS di port 443." "Koneksi tidak terenkripsi — data bisa disadap (MITM)." "Aktifkan HTTPS dengan Let's Encrypt dan redirect semua HTTP ke HTTPS."
  fi

  sct "13/13 SUBDOMAIN RECON"
  local -a labels; IFS='.' read -ra labels <<< "$host"
  local nlabels=${#labels[@]}
  local basedomain="$host"
  if [ "$nlabels" -ge 3 ]; then
    local secondlast="${labels[$((nlabels-2))]}"
    case "$secondlast" in
      co|com|net|org|gov|ac|edu|or|ne) basedomain="${labels[$((nlabels-3))]}.${labels[$((nlabels-2))]}.${labels[$((nlabels-1))]}";;
      *) basedomain="${labels[$((nlabels-2))]}.${labels[$((nlabels-1))]}";;
    esac
  fi
  local CRT
  CRT=$(curl -sS -m 10 -A "$UA" "https://crt.sh/?q=%25.${basedomain}&output=json" 2>/dev/null)
  if [ -n "$CRT" ] && printf '%s' "$CRT" | grep -q 'name_value'; then
    printf '%s' "$CRT" | grep -oE '"name_value":"[^"]*"' | sed -E 's/"name_value":"//; s/"$//' | sed 's/\\n/\n/g' | sed 's/^\*\.//' | sort -u > "$OUT/subdomains.txt"
    local SUBCOUNT; SUBCOUNT=$(wc -l < "$OUT/subdomains.txt" | tr -d ' ')
    ok "$SUBCOUNT subdomain unik via crt.sh (basis: $basedomain)"
    local sd shown=0
    while IFS= read -r sd; do
      shown=$((shown+1))
      [ "$shown" -gt 15 ] && break
      info "  $sd"
    done < "$OUT/subdomains.txt"
    [ "$SUBCOUNT" -gt 15 ] && info "  ...sisanya di $OUT/subdomains.txt"
  else
    warn "crt.sh tidak merespons / tidak ada data (cek koneksi atau rate limit)"
  fi

  printf "\n  ${D}════════════════════════════════════════${R}\n"
  printf "  ${B}${RED}GRIM REAPER — DETAIL TEMUAN${R}\n"
  printf "  ${D}report :${R} %s/\n\n" "$OUT"
  print_findings "$FINDINGS_FILE"
  printf "  ${D}════════════════════════════════════════${R}\n\n"
  write_html_report "$OUT/report.html" "$t" "$FINDINGS_FILE" "$LAST_SCORE" "$LAST_HIGH" "$LAST_MED" "$LAST_LOW" "$OUT"
  ok "laporan HTML: $OUT/report.html"
}

main(){
  mkdir -p "$HOME/grim_reports" 2>/dev/null
  banner
  while true; do
    printf "  ${D}target${R} (domain/URL, path file list, atau ${C}art${D} buat ekspor ascii) ${D}atau${R} ${Y}q${R} ${D}keluar${R}\n"
    printf "  ${RED}target ›${R} "
    IFS= read -r input || break
    if [ -z "$input" ]; then continue; fi
    if [ "$input" = "q" ] || [ "$input" = "exit" ] || [ "$input" = "quit" ]; then
      printf "  ${D}sampai jumpa.${R}\n"; break
    fi
    if [ "$input" = "art" ] || [ "$input" = "ascii" ]; then
      export_ascii
      continue
    fi
    if [ -f "$input" ]; then
      local tgt
      while IFS= read -r tgt; do
        [ -z "$tgt" ] && continue
        scan_target "$tgt"
      done < "$input"
    else
      scan_target "$input"
    fi
    printf "  ${D}tekan enter untuk kembali ke menu...${R}"
    IFS= read -r _ || true
    banner
  done
}

main
