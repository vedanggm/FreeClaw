# 🐾 FreeClaw
**Designed & Architected by Vedang**

FreeClaw is a highly optimized, open-source local proxy designed to intercept requests from the official Anthropic Claude Code terminal and seamlessly route them to *free* LLM API endpoints (like NVIDIA NIM) on your local machine.

## ✨ Features
- **Zero-Cost Claude Code:** Utilize the powerful Claude Code CLI without paying Anthropic's subscription fees.
- **Llama 3.3 70B & 3.1 8B Support:** Natively maps your CLI environment directly back to hyper-intelligent or lightning-fast Llama models on Nvidia architecture.
- **Hyper-Optimized Latency:** Features a 0.0 temperature lock and HTTP chunked streaming endpoints to guarantee <800ms Time-To-First-Token.
- **Built-in Authenticator Bypass:** Safely scrubs conflicting global system environment tokens before launching.

---

## 🚀 Prerequisites

> [!IMPORTANT]  
> You must install the official Claude Code CLI first! FreeClaw relies on manipulating the official software suite locally.

1. Ensure **Node.js** and **Python 3.x** are installed on your machine.
2. Install the Claude Code CLI via your terminal:  
   ```powershell
   npm install -g @anthropic-ai/claude-code
   ```
3. Grab a free API key from [NVIDIA NIM](https://build.nvidia.com).
4. Unzip this package, open `config.yaml`, and replace my dummy `nvapi-...` text with your actual API key!

---

## 🛠️ Step-by-Step Usage Guide

Starting up FreeClaw happens in two phases: booting up the invisible proxy bridge, and launching the actual Claude Interface.

### Step 1: Start the FreeClaw Proxy Server
This runs the background interceptor. (It will automatically build a python virtual environment and download dependencies the first time it boots).

1. Open a **new terminal** and navigate to the folder where you saved FreeClaw.
2. Run the background deployment script:
   ```powershell
   .\start_proxy.ps1
   ```
3. Wait until the terminal says the proxy is running on Port 4000. **Leave this terminal open in the background!**

### Step 2: Launch the Intercepted CLI
Once the proxy is active, you can launch Claude from *any folder on your computer*!

1. Open a **second, separate terminal**.
2. Navigate to the project directory where you want Claude to write code.
3. Run the injection script (use an absolute path if you are in a different folder):
   ```powershell
   & "C:\PATH\TO\FREECLAW\start_claude.ps1"
   ```

> [!TIP]
> **Need Extreme Performance?** Run `.\start_claude.ps1 -Fast`. This routes the logic away from the 70B model and into the Llama 3.1 8B Instruct model for blazing fast >400ms terminal operations.

---

## 🔧 Pro-Tip: Erasing "Conversational" Latency
Because 70 Billion parameter models take time to manually print out output tokens, you want to stop the model from talking too much "conversational filler" to artificially speed up its completion time!

Force Claude Code to *only* spit out raw code by modifying its native config. Run this once:
```powershell
claude config set customInstructions "Respond with extreme efficiency. Provide raw code, direct fixes, and execute commands immediately. Never apologize or use conversational filler. Silence is golden."
```
