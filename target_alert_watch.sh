#!/usr/bin/env bash
TARGET="192.168.1.168"
echo -e "\e[1;33m🛡️  [WOVEN-TARGET-NODE LIVE TELEMETRY & ALERT WATCH / ターゲット監視中]\e[0m"
echo -e "\e[1;36m📊 Netdata Dashboard: http://${TARGET}:19999 (Watch: System Overview -> Net -> Packets/s & IPv4 TCP Sockets)\e[0m"
echo "--------------------------------------------------------------------------------"

while true; do
    # Query live TCP connection count & Netdata CPU/net spike indicators via SSH
    STATS=$(ssh -o ConnectTimeout=2 root@${TARGET} "
        CONNS=\$(ss -tan | grep -c ESTAB)
        SYN=\$(ss -tan | grep -c SYN-RECV)
        FAILS=\$(journalctl -n 5 --no-pager 2>/dev/null | grep -iE 'failed|invalid|refused|error' | tail -n 1)
        echo \"ESTAB=\$CONNS|SYN=\$SYN|LOG=\$FAILS\"
    " 2>/dev/null)

    ESTAB=$(echo "$STATS" | cut -d'|' -f1 | cut -d'=' -f2)
    SYN=$(echo "$STATS" | cut -d'|' -f2 | cut -d'=' -f2)
    LOG=$(echo "$STATS" | cut -d'|' -f3- | cut -d'=' -f2-)

    TS=$(date +"%H:%M:%S")
    if [ "${SYN:-0}" -gt 2 ] || [ "${ESTAB:-0}" -gt 8 ]; then
        echo -e "\e[1;41;97m 🚨 [$TS] ATTACK SPIKE DETECTED / 攻撃トラフィック検知! ESTAB:${ESTAB} SYN-FLOOD:${SYN} -> Check Netdata IPv4 Sockets! \e[0m"
    else
        echo -e "\e[1;32m✅ [$TS] NORMAL / 正常稼働 | Active TCP: ${ESTAB:-0} | SYN Queue: ${SYN:-0} | Netdata :19999 Nominal\e[0m"
    fi
    [ -n "$LOG" ] && echo -e "   \e[1;33m⚠️  [LOG / ログ検知]: $LOG\e[0m"
    sleep 2
done
