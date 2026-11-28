#!/usr/bin/env bash
tmux kill-session -t woven-ops 2>/dev/null
tmux -f ~/development/woven-cyber-ops/woven_hud.conf new-session -d -s woven-ops -n "CYBER-OPS" "cd ~/development/woven-cyber-ops && ./woven_cyber_ops.sh; bash" \; \
  select-pane -T "⚔️ RED TEAM ARSENAL // 攻撃フェーズ" \; \
  split-window -v -p 32 "cd ~/development/woven-cyber-ops && ./target_alert_watch.sh; bash" \; \
  select-pane -T "🛡️ BLUE TEAM TELEMETRY & NETDATA ALERTS // ターゲット監視" \; \
  select-pane -t 0 \; \
  attach-session -t woven-ops
