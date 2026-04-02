# FreeClaw by Vedang

FreeClaw is a highly optimized local proxy that intercepts the official Anthropic Claude Code terminal requests and seamlessly routes them to free LLM endpoints (like NVIDIA NIM) locally.

## Setup Instructions

1. Grab a free API key from [NVIDIA NIM](https://build.nvidia.com)
2. Ensure you have python installed. 
3. Run the Proxy setup:
```powershell
.\start_proxy.ps1
```
4. In another terminal, run Claude through the proxy:
```powershell
.\start_claude.ps1
```

*Note: Use `.\start_claude.ps1 -Fast` to map to Llama 3.1 8B Instruct for ultra-fast performance.*
