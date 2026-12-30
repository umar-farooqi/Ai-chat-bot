OREX AI — Personal AI Assistant for Muhammad Umar Farooq
Version 1.0.0 | Windows 11 | 16 GB RAM | Hybrid AI
======================================================

QUICK INSTALL (Roman Urdu)
1. Is ZIP ko pehle Extract All karein (ZIP ke andar se CMD na chalayein).
2. Extracted folder mein Install-OREX.cmd ko double-click karein.
3. Continue installation? Y likhein aur Enter karein. Agar Python nahi hai,
   installer aap ki ijazat se official Python 3.12 winget se install karega.
4. Installation ke baad Desktop ya Start Menu se OREX AI open karein.
   Microsoft Edge app-style window mein open hoga (local server, not a hosted website).
5. Settings & memory open karein aur Offline/Online engines configure karein.

OFFLINE AI (free model, no OpenAI API charges)
1. Ollama download and install: https://ollama.com/download/windows
2. Ollama open karein. Command Prompt (CMD) mein ye command chalayein:
      ollama pull qwen2.5-coder:7b
   Model download approx 4.7 GB; initial download needs internet and disk space.
   Agar laptop par slow ho to lighter model:
      ollama pull qwen2.5-coder:3b
   OREX Settings mein exact downloaded model name set karein.
3. Settings -> Refresh. 'Ollama connected' and 'Local model ready' confirm karein.
4. Choose Hybrid (local first) or Offline only, then start chatting.
   Offline answers depend on the downloaded model and CPU/GPU speed.
5. 7B coding model handles text/code. Local screenshot/image analysis needs a
   separate vision-capable downloaded model. Offline PDF is text extraction only.

ONLINE AI (optional, internet required; API charges may apply)
1. Create your own API key: https://platform.openai.com/api-keys
   API billing is separate from ChatGPT subscriptions/Team plans.
2. OREX Settings -> Online AI -> paste key -> Set key.
   Default model gpt-5.4-mini; change the model ID to one available on your API account.
3. Select Online or use Hybrid when local is unavailable. OREX asks before sending.
4. Never send passwords, production data or private customer records to Online AI.
   The key is held only in the local app process and must be entered on next restart.

WHAT IS INCLUDED
- Oracle APEX, Code & Debug, Software Builder, Study and General modes.
- English, Urdu, Roman Urdu preference and editable personal project memory.
- Local history/search, export Markdown, copy/save AI-generated code.
- Text/code files, local text-based PDF (first 20 pages / 18,000 characters),
  online document/PDF/image analysis where supported; local images need vision model.
- Dark/light theme; local-only application; no telemetry service in this source.
- Up to five attachments per message; 10 MB per binary file; 90 KB per text file.
- Recent conversation context only (up to 24 messages, provider context may be smaller).
- Binary attachments are only used in their sending request; attach again if needed.

BUILD YOUR OWN STANDALONE WINDOWS EXE (OPTIONAL)
This ZIP includes complete editable source and install scripts, NOT a precompiled
Windows EXE. The Windows EXE build was not run in the Linux build environment.
To generate one on your Windows machine:
1. Double-click Build-EXE.cmd. Confirm download of PyInstaller and Python if needed.
2. After a successful build, find dist\OREX AI.exe.
3. Run Install-OREX.cmd again; it detects that EXE and installs shortcuts to it.
Standalone EXE still needs Ollama/AI model for offline inference or an online API key.
No paid hosting is needed for this local app. You can also run Start-OREX.cmd directly.

SECURITY & DATA
- OREX binds only to 127.0.0.1 on an ephemeral port and protects its API with a
  random session token and host/origin checks. Do not expose this server to the internet.
- App files: %LOCALAPPDATA%\OREX AI\Program
- Chat history, settings, memory: %LOCALAPPDATA%\OREX AI\Data\chats.json
- Local history isn't encrypted. Protect the Windows account and don't store secrets.
- Edits in OREX chat are suggestions only. It does not run generated code, SQL,
  shell commands, inspect your machine automatically or connect to Oracle Database.
- Online mode sends your current prompt, recent chat, chosen project context and
  relevant attachments to OpenAI; store=false is requested in the API call, but
  provider data-handling policies apply. Explicit confirmation is required per request.
- Local mode connects only to Ollama on 127.0.0.1:11434, using downloaded model tags.
- To close the background local app, select Exit application in the sidebar.
- Uninstall: run %LOCALAPPDATA%\OREX AI\Uninstall-OREX.cmd (history retention optional).
- This release is unsigned. Review the source before running; do not disable
  Windows protections or run as Administrator. The CMD invokes a PowerShell script
  with a process-only execution-policy setting; it makes no machine-wide policy change.

TROUBLESHOOTING
- Offline setup needed: install/start Ollama, pull a model, then click Refresh.
- HTTP 401: check your OpenAI API key. HTTP 429: check rate limit / API billing.
- App window not opening: run Start-OREX.cmd (shows console error), then reopen.
- Local answers are slow: try the 3B model, close unused apps, split long files.
- Incorrect code: ask OREX to review it and run tests yourself. Never run generated
  destructive SQL without inspection, backups and a test environment.
- OREX can't read an Oracle database directly in this version; paste SQL or attach
  schema exports instead. Voice, live web browsing and automatic coding-agent
  execution are not implemented in this initial release.

See docs/DEVELOPER-GUIDE.md for architecture, source structure and testing.
