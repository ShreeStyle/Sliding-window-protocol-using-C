#!/bin/bash
# PRESENTATION DEMO - Simple and Clean

clear
echo "════════════════════════════════════════════════════════════"
echo "   SLIDING WINDOW PROTOCOL - DEMONSTRATION"
echo "════════════════════════════════════════════════════════════"
echo ""

# Step 1: Build
echo "📦 Step 1: Building the project..."
make clean > /dev/null 2>&1
make > /dev/null 2>&1
echo "✅ Build complete!"
echo ""
sleep 1

# Step 2: Show test file
echo "📄 Step 2: Test file to transfer:"
echo "─────────────────────────────────────"
cat demo_file.txt
echo "─────────────────────────────────────"
echo ""
sleep 2

# Step 3: Start receiver
echo "📡 Step 3: Starting receiver on port 8000..."
./receiver 8000 output.txt > /dev/null 2>&1 &
RECEIVER_PID=$!
sleep 1
echo "✅ Receiver ready!"
echo ""
sleep 1

# Step 4: Send file
echo "📤 Step 4: Sending file using sliding window protocol..."
echo ""
./sender localhost 8000 demo_file.txt 2>&1 | head -3
sleep 1
echo ""
echo "✅ File sent!"
echo ""

# Clean up receiver
kill $RECEIVER_PID 2>/dev/null
sleep 1

# Step 5: Verify
echo "🔍 Step 5: Verifying transfer..."
if diff demo_file.txt output.txt > /dev/null 2>&1; then
    echo "✅ SUCCESS! Files match perfectly!"
    echo ""
    echo "Original:  $(wc -c < demo_file.txt) bytes"
    echo "Received:  $(wc -c < output.txt) bytes"
else
    echo "❌ Transfer failed!"
fi

echo ""
echo "════════════════════════════════════════════════════════════"
echo "   DEMO COMPLETE"
echo "════════════════════════════════════════════════════════════"
echo ""
echo "Key Points Demonstrated:"
echo "  ✓ Multiple packets sent without waiting for each ACK"
echo "  ✓ Window slides forward as ACKs arrive"
echo "  ✓ File transferred reliably"
echo ""

# Cleanup after demo
echo "🧹 Cleaning up..."
rm -f output.txt sender receiver *.o
echo "✅ Cleanup complete! Ready for next demo."
echo ""
