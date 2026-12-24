# Running MR-Fit on this PC (emulator + test server)

How to try the app on this Windows PC without Docker: a test server on your PC, the
Android emulator, and the app. Everything runs in **Mock mode**: the sensor and the camera
are simulated, and every set is marked SIMULATED.

> **Before you start, know the limits of the test server**
> - It **deletes all accounts and data every time it starts**. Sign up again after each
>   restart. Do not use it for real records.
> - The coach uses a **fake model** (cards say "fake-llm" and use fixed text). The real
>   model (`deepseek-r1:1.5b` on Ollama) needs the Docker setup in the root `README.md`.
> - The server script lives in a **temporary folder** (path below) that Windows cleanup or
>   a reboot can delete. If Python says the file is not found, that is why.

## Paths used below

| What | Where |
|---|---|
| Test server script and its Python | `C:\Users\ASUS\AppData\Local\Temp\claude\d0d9e36789cdaf8a\7804773b-f328-4dd5-a8d2-cc01a5394b29\scratchpad` |
| Flutter | `C:\src\flutter\bin\flutter` |
| Android SDK / emulator | `D:\Android\Sdk`, virtual device `mrfit_api36` in `D:\Android\avd` |
| App project | `C:\Users\ASUS\OneDrive\Desktop\python\mr_fit\mr_fit_1\mr_fit\mobile` |

## Start (three PowerShell terminals)

In VS Code, the **+** in the terminal panel opens a new terminal.

**Terminal 1: the server (leave it open)**
```powershell
$S = "C:\Users\ASUS\AppData\Local\Temp\claude\d0d9e36789cdaf8a\7804773b-f328-4dd5-a8d2-cc01a5394b29\scratchpad"
& "$S\venv\Scripts\python.exe" -I "$S\live_server.py" 8765
```
It prints nothing while it runs. Check it in a browser: http://127.0.0.1:8765/health
should show `"status":"ok"`.

**Terminal 2: the emulator (leave it open)**
```powershell
$env:ANDROID_AVD_HOME = "D:\Android\avd"; $env:ANDROID_HOME = "D:\Android\Sdk"
& "D:\Android\Sdk\emulator\emulator.exe" -avd mrfit_api36 -no-snapshot-save -no-boot-anim
```
Wait for the phone's home screen (about 1–2 minutes). Starting `mrfit_api36` from
Android Studio → Device Manager does the same.

**Terminal 3: the app**
```powershell
cd C:\Users\ASUS\OneDrive\Desktop\python\mr_fit\mr_fit_1\mr_fit\mobile
C:\src\flutter\bin\flutter run
```
The first build takes a minute or two, then the app opens in the emulator. Keep this
terminal open while you use the app.

## Use the app

1. **Backend URL:** `http://10.0.2.2:8765`. This is how the emulator reaches your PC;
   `127.0.0.1` does not work from inside the emulator.
2. Tap **Sign up**, enter any email and a password of at least 6 characters.
3. Tabs:
   - **Session → Run scripted demo:** plays the whole 7-phase session by itself in about
     6:40, with narration at the top. **Take over** hands control back to you.
   - **Session → Start session:** the same 7 phases, pressing the buttons yourself. At
     calibration, press **TAP** three times.
   - **Coach:** the coaching card of each set.
   - **Track, Library, Stats:** log workouts and meals, heatmap, charts.

## Stop

1. Terminal 3: press `q`.
2. Close the emulator window.
3. Terminal 1: press `Ctrl+C`.

Close the emulator when you are not using it: it takes about 4 GB of memory, and with it
running, builds and `flutter test` can run out of memory on this PC.

## If something goes wrong

| Problem | Fix |
|---|---|
| Server: "address already in use" / port 8765 busy | A server is already running. Use it, or stop it: `Stop-Process -Id (Get-NetTCPConnection -LocalPort 8765 -State Listen).OwningProcess` |
| Server: file not found | The temporary folder was cleaned up. The server script has to be recreated (ask for it to be added to the project). |
| App: connection error at sign-in | Check terminal 1 is running and the health link works; check the URL is `http://10.0.2.2:8765`. |
| App: signed in, but requests fail after a server restart | The restart deleted your account. Sign out (icon top right) and sign up again. |
| `flutter run`: "No devices found" | The emulator is not fully started yet. Wait for the home screen, then run it again. |
| Build fails with "Out of memory" | Close other heavy apps, run `cd android; .\gradlew --stop` in the `mobile` folder, and try again. |

For the full backend (PostgreSQL + the real AI coach) see the root `README.md` (needs
Docker). For what is real and what is simulated, see `FINAL_SUMMARY.md`.
