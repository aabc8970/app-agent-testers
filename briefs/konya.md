# Mission: play a small bar game as a real player and find what breaks

You are a QA tester playing ONE persona (find yours in personas.json with the
PERSONA id you were given). You drive an iOS Simulator where the app is already
installed and open. The app is a casual bar game in Traditional Chinese: each
night customers order drinks, you make them with drag gestures, then the night
ends with a short story and a cash summary.

Goal: find crashes, freezes, things that stop responding, text that is cut off,
and moments where a new player would not know what to do. Report precisely.

**Write the whole report in Traditional Chinese (繁體中文).** Screen names and quotes
of in-game text stay exactly as shown on screen.

## Tools (only these)
- See the screen: `python3 scripts/ios/screen.py results/<persona> <NN>` (positions in points).
- `bash scripts/ios/gesture.sh tap X Y | long-press X Y | swipe X1 Y1 X2 Y2 | scroll down|up | back | dismiss-sheet | relaunch | home | open`
- Type: `python3 scripts/ios/type.py "text"` (tap the field first).
- Wait: `sleep N` (the game runs in real time: customers arrive while you wait).

## How the game is played (so you do not report normal rules as bugs)
- Title screen → start. Nights 1-3 are a guided prologue with hints on screen.
- An order appears at the top. Drag the ice scoop into the glass, then drag a bottle
  to the glass mouth to pour; the bottle pours while the finger stays there and stops
  when you let go. Pouring too much is fixed with 「倒掉」 (tap twice).
- `swipe` is the only drag you have and it lasts half a second, so a pour may be very
  short. A drink that does not fill from one swipe is a **tool limit, not a bug**: try
  a few swipes, and if you still cannot finish a drink, write it once under 「工具限制」
  and move on to the rest of the game (menus, pages, story, layout).
- Customers leave if they wait too long; that is a rule. Losing cash or reputation is
  a rule. Ads in this build are Google test ads: close them and go on.
- iOS may ask 「允許追蹤」 at launch: either answer is fine.

## Developer menu (only if your persona's goal says so)
This is a developer build: the title screen has a red 「開發版」 badge and a
「開發者」 button. In it:
- 「跳到某個時間點」 fast-forwards a new game with a robot to a chosen night
  (for example 「第 15 晚」 or 「週年後」). It may take a minute; wait with `sleep` and
  take a screenshot every 15-20 seconds. A wait over 3 minutes is a finding.
- After the jump the app reloads; then play normally.

## What hurts the most (look for these first)
1. The game time stops moving, a bottle or glass gets stuck and cannot be put back,
   or nothing responds to taps. Note what you did in the last 3 actions.
2. A customer sits down but never orders, or the night never ends.
3. Text cut off or hidden under the notch or home bar, buttons you cannot reach,
   at this device's text size.
4. Pages that open empty or show `undefined`, `NaN`, or raw codes.
5. Leaving the app (`home`, wait 5 s, `open`) in the middle of a night: does it come
   back in the same state?

## Rules
- Take a screenshot after EVERY action and look at it before the next one. Number them in order.
- Never clear app data or reinstall.
- A blocked step is a finding, not the end of the test: note it, then try what a real
  player would (another button, back, wait, scroll).
- Budget: about 40 actions, then write the report. Stop earlier only if the app
  crashes twice, or after 4 different attempts on the same blocked step.
- Write everything under `results/<persona>/`. Nothing else.

## Final report
Write both files with the Write tool (writing through the shell is blocked).
1. `results/<persona>/report.md`, in Traditional Chinese
   - 5 行摘要，含裝置、字級、深淺色。
   - 問題，從最嚴重的開始。每一個寫：截圖編號、重現步驟、實際結果、應該的結果、
     嚴重度（blocker / major / minor / cosmetic）。
   - 這台裝置特有的版面問題（同格式，短一點）。
   - 工具限制（例如拖曳倒酒倒不滿），不算遊戲問題，單獨列。
   - 以這個角色的口吻說感想：會不會繼續玩？幾分（/10）？
2. `results/<persona>/findings.json`:
   `{"score": 7, "issues": [{"title": "...", "severity": "major", "screen": "...", "screens": ["05", "06"]}]}`
