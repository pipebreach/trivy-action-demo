#!/bin/bash
set -e

IMAGE=${INPUT_IMAGE_REF:-"nginx:latest"}
SEVERITY=${INPUT_SEVERITY:-"HIGH,CRITICAL"}

echo ""
echo "========================================"
echo "  Trivy Action Demo — Security Scanner"
echo "========================================"
echo "  Image    : $IMAGE"
echo "  Severity : $SEVERITY"
echo "========================================"
echo ""
echo "Fetching vulnerability database..."
sleep 1
echo "Scanning $IMAGE..."
sleep 1
echo ""
echo "Results for $IMAGE"
echo "──────────────────────────────────────────────────────"
printf "%-20s %-16s %-10s %-30s\n" "LIBRARY" "CVE" "SEVERITY" "TITLE"
echo "──────────────────────────────────────────────────────"
printf "%-20s %-16s %-10s %-30s\n" "openssl" "CVE-2023-0464" "HIGH" "Certificate chain validation"
printf "%-20s %-16s %-10s %-30s\n" "libssl3" "CVE-2023-2650" "HIGH" "ASN.1 object denial of service"
printf "%-20s %-16s %-10s %-30s\n" "zlib" "CVE-2022-37434" "CRITICAL" "Heap buffer overflow"
echo "──────────────────────────────────────────────────────"
echo ""
echo "Total: 2 HIGH, 1 CRITICAL"
echo ""
echo "Scan complete."
