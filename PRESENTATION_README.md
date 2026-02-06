# 🎯 SLIDING WINDOW PROTOCOL - PRESENTATION FILES

## 📂 Essential Files (For Presentation Only)

### 1. **DIAGRAM.txt** 
Visual explanation of how window slides

### 2. **Core Code Files:**
- `gbn.c` (lines 251-271) - Window sliding logic
- `gbn.h` - Packet structure
- `sender.c` - Sender implementation
- `receiver.c` - Receiver implementation

### 3. **Demo Files:**
- `DEMO.sh` - Simple file transfer demo
- `visual_demo.sh` - Animated window sliding visualization
- `demo_file.txt` - Test file for transfer

### 4. **Build System:**
- `Makefile` - Compile the project

---

## 🚀 Quick Demo (For Your Professor)

### Step 1: View the Diagram
```bash
cat DIAGRAM.txt
```

### Step 2: Show the Core Code
```bash
# Show sliding window logic (lines 251-271)
sed -n '251,271p' gbn.c
```

### Step 3: Run File Transfer Demo
```bash
chmod +x DEMO.sh
./DEMO.sh
```

### Step 4: Run Visual Animation
```bash
./visual_demo.sh
```

---

## 💡 What Each Demo Shows

**DEMO.sh:**
- Real file transfer using your code
- Proves it works!

**visual_demo.sh:**
- Animated visualization of window sliding
- Shows packets, ACKs, timeouts
- Helps professor understand concept

---

## 📝 Presentation Outline

1. Show **DIAGRAM.txt** - Explain concept
2. Show **gbn.c lines 251-271** - Core algorithm
3. Run **DEMO.sh** - Prove it works
4. Run **visual_demo.sh** - Visual explanation

**Total time: 5 minutes**

---

## ✅ Before Presentation

Test everything works:
```bash
make clean && make
./DEMO.sh
./visual_demo.sh
```

Good luck! 🎓
