#!/bin/bash
# Visual Demonstration of Sliding Window Protocol
# Shows real-time packet flow and window movement

clear

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
NC='\033[0m' # No Color
BOLD='\033[1m'

# Draw header
draw_header() {
    clear
    echo -e "${BOLD}${CYAN}╔════════════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${BOLD}${CYAN}║     SLIDING WINDOW PROTOCOL - LIVE DEMONSTRATION                  ║${NC}"
    echo -e "${BOLD}${CYAN}╚════════════════════════════════════════════════════════════════════╝${NC}"
    echo ""
}

# Draw window visualization
draw_window() {
    local base=$1
    local window_size=$2
    local total=$3
    local acked=$4
    
    echo -e "${BOLD}${YELLOW}SENDER WINDOW (Size: $window_size):${NC}"
    echo -n "Packets: "
    
    for ((i=0; i<total; i++)); do
        if [ $i -lt $acked ]; then
            echo -ne "${GREEN}[✓$i]${NC} "
        elif [ $i -ge $base ] && [ $i -lt $((base + window_size)) ]; then
            echo -ne "${YELLOW}[$i]${NC} "
        else
            echo -ne "${BLUE}[$i]${NC} "
        fi
    done
    echo ""
    
    # Window indicator
    echo -n "         "
    for ((i=0; i<total; i++)); do
        if [ $i -ge $base ] && [ $i -lt $((base + window_size)) ]; then
            echo -ne "${MAGENTA}^^^^${NC}"
        else
            echo -n "    "
        fi
    done
    echo -e " ${MAGENTA}← Window${NC}"
    echo ""
}

# Draw packet flow
draw_packet_flow() {
    local seq=$1
    local action=$2
    
    case $action in
        "SEND")
            echo -e "${CYAN}  📤 SENDING Packet #$seq${NC}"
            echo "     SENDER ─────[DATA $seq]────────────────> RECEIVER"
            ;;
        "ACK")
            echo -e "${GREEN}  📨 RECEIVED ACK #$seq${NC}"
            echo "     SENDER <────[ACK $seq]───────────────── RECEIVER"
            ;;
        "TIMEOUT")
            echo -e "${RED}  ⏱️  TIMEOUT! Packet #$seq${NC}"
            echo "     SENDER ─────[DATA $seq]─── ✗ ──────> RECEIVER"
            ;;
        "SLIDE")
            echo -e "${MAGENTA}  ➡️  WINDOW SLIDES FORWARD!${NC}"
            ;;
    esac
    echo ""
}

# Simulate protocol
simulate_protocol() {
    local total_packets=10
    local window_size=4
    local base=0
    local next_seq=0
    local acked=0
    
    draw_header
    echo -e "${BOLD}Starting simulation with $total_packets packets...${NC}"
    echo -e "Window Size: ${YELLOW}$window_size${NC}"
    echo ""
    sleep 2
    
    while [ $acked -lt $total_packets ]; do
        draw_header
        draw_window $base $window_size $total_packets $acked
        
        # Send packets in window
        echo -e "${BOLD}${CYAN}━━━ SENDING PHASE ━━━${NC}"
        while [ $next_seq -lt $((base + window_size)) ] && [ $next_seq -lt $total_packets ]; do
            draw_packet_flow $next_seq "SEND"
            sleep 0.5
            next_seq=$((next_seq + 1))
        done
        
        # Receive ACKs
        echo -e "${BOLD}${GREEN}━━━ RECEIVING ACKs ━━━${NC}"
        
        # Simulate occasional packet loss
        if [ $((RANDOM % 10)) -lt 2 ] && [ $base -lt 7 ]; then
            # Timeout scenario
            draw_packet_flow $base "TIMEOUT"
            echo -e "${RED}  🔄 Retransmitting from packet $base...${NC}"
            next_seq=$base
            sleep 1.5
        else
            # Normal ACK
            draw_packet_flow $base "ACK"
            base=$((base + 1))
            acked=$((acked + 1))
            
            if [ $acked -lt $total_packets ]; then
                draw_packet_flow $base "SLIDE"
                echo -e "${MAGENTA}  Base moved to: $base${NC}"
            fi
            sleep 1
        fi
        
        echo ""
        echo -e "${BOLD}Progress: ${GREEN}$acked${NC}/${total_packets} packets acknowledged${NC}"
        echo ""
        sleep 1
    done
    
    # Final screen
    draw_header
    draw_window $base $window_size $total_packets $acked
    echo -e "${BOLD}${GREEN}╔════════════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${BOLD}${GREEN}║  ✅ ALL PACKETS SUCCESSFULLY TRANSMITTED!                          ║${NC}"
    echo -e "${BOLD}${GREEN}╚════════════════════════════════════════════════════════════════════╝${NC}"
    echo ""
    echo -e "${BOLD}Summary:${NC}"
    echo -e "  • Total Packets: ${YELLOW}$total_packets${NC}"
    echo -e "  • Window Size: ${YELLOW}$window_size${NC}"
    echo -e "  • Successfully Delivered: ${GREEN}$acked${NC}"
    echo ""
}

# Main execution
echo -e "${BOLD}${CYAN}"
cat << "EOF"
  ____  _ _     _ _                __        ___           _                 
 / ___|| (_) __| (_)_ __   __ _   \ \      / (_)_ __   __| | _____      __ 
 \___ \| | |/ _` | | '_ \ / _` |   \ \ /\ / /| | '_ \ / _` |/ _ \ \ /\ / / 
  ___) | | | (_| | | | | | (_| |    \ V  V / | | | | | (_| | (_) \ V  V /  
 |____/|_|_|\__,_|_|_| |_|\__, |     \_/\_/  |_|_| |_|\__,_|\___/ \_/\_/   
                          |___/                                             
EOF
echo -e "${NC}"
echo -e "${BOLD}Press Enter to start the demonstration...${NC}"
read

simulate_protocol

echo -e "${BOLD}Demonstration complete!${NC}"
echo ""
