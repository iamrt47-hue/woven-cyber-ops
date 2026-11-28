# 🥷 Woven Cyber-Ops HUD | サイバー攻撃・監視統合デモ環境

## 📌 Overview | 概要
A split-screen Red Team / Blue Team training command center built with **`tmux`** in an **Acid-Jade & Amber Tactical** theme. Chains **Nmap**, **ffuf**, **Nuclei**, **SQLMap**, **John the Ripper**, and **Metasploit** with dual live progress bars and bilingual (EN/JP) decision checkpoints against a live **Rocky Linux 10** target monitored via **Netdata**.

## ⚔️ 5-Stage Kill Chain & Telemetry | 5段階攻撃チェーンと監視指標
- **Stage 01 (`20%` — `Nmap`):** Port & service discovery (`IPv4 TCP Sockets` SYN spike)
- **Stage 02 (`40%` — `ffuf`):** Hidden REST API fuzzing (inbound HTTP bandwidth burst)
- **Stage 03 (`60%` — `Nuclei`):** Template-based vulnerability & misconfig scanning
- **Stage 04 (`80%` — `SQLMap` + `John`):** SQL injection extraction & offline hash cracking
- **Stage 05 (`100%` — `Metasploit`):** Interactive `generic/shell_bind_tcp` session (`:4444` alert)

## 🚀 Quick Start | 起動方法
./launch_hud.sh
