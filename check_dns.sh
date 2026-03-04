#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
Sử dụng: ./check_dns.sh <domain>
Ví dụ:   ./check_dns.sh google.com

Script sẽ kiểm tra:
  - Bản ghi A
  - Bản ghi MX
  - Bản ghi TXT
USAGE
}

if [[ ${1:-} == "-h" || ${1:-} == "--help" ]]; then
  usage
  exit 0
fi

if [[ $# -ne 1 ]]; then
  usage
  exit 1
fi

domain="$1"

if ! command -v dig >/dev/null 2>&1; then
  echo "Lỗi: Không tìm thấy lệnh 'dig'. Vui lòng cài đặt gói dnsutils (Debian/Ubuntu) hoặc bind-utils (RHEL/CentOS)." >&2
  exit 1
fi

print_section() {
  local title="$1"
  printf '\n===== %s =====\n' "$title"
}

print_section "Kiểm tra bản ghi A cho ${domain}"
a_records="$(dig +short A "$domain" | sed '/^$/d')"
if [[ -n "$a_records" ]]; then
  echo "$a_records"
else
  echo "Không tìm thấy bản ghi A."
fi

print_section "Kiểm tra bản ghi MX cho ${domain}"
mx_records="$(dig +short MX "$domain" | sed '/^$/d')"
if [[ -n "$mx_records" ]]; then
  echo "$mx_records"
else
  echo "Không tìm thấy bản ghi MX."
fi

print_section "Kiểm tra bản ghi TXT cho ${domain}"
txt_records="$(dig +short TXT "$domain" | sed '/^$/d')"
if [[ -n "$txt_records" ]]; then
  echo "$txt_records"
else
  echo "Không tìm thấy bản ghi TXT."
fi
