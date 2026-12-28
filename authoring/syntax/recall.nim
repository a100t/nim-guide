## Compile in the extracted kit: nim c recall.nim
## Only the embedded card bank is read. User answers are compared as text.
import std/[json, os, random, sets, strutils, tempfiles, algorithm, sequtils]
from std/unicode import toRunes

const
  bank = staticRead("cards.json")
  header = "Nim syntax practice / @EDITION@"
  usage = """recall [all|gap|line|result|fix|mix|block|pair|spell|exam|review] [count] [sheet]
  recall gap 10        ten gaps, shuffled without replacement
  recall line 5 37     the five whole lines on sheet 37
  recall result 5 68   five result expressions on sheet 68
  recall block 3       write three complete constructs, retaining indentation
  recall pair 8        predict a result; :context shows the other version
  recall spell 8       reconstruct syntax from the required result
  recall exam 20       mixed blanks, no retries, corrections after the score
  recall review        up to ten previous misses
  recall status        list the IDs waiting for review
  recall carry FILE    merge matching IDs from a previous kit
  :context             show preceding declarations on this sheet
  :show                reveal the answer and save it for review
  :quit                stop (a first attempt still counts)"""

proc positive(s: string): int =
  try:
    result = parseInt(s)
  except ValueError:
    quit(usage, 2)
  if result < 1: quit(usage, 2)

proc loadMisses(path: string): HashSet[string] =
  if not fileExists(path): return
  let saved = readFile(path).splitLines()
  if saved.len == 0 or saved[0] != header:
    quit("Unrecognized progress file: " & path, 2)
  for id in saved:
    if id != header and id.len > 0:
      result.incl id

proc save(path: string; missed: HashSet[string]) =
  let (file, tmp) = createTempFile("recall-", ".tmp", parentDir(path))
  defer:
    if fileExists(tmp): removeFile(tmp)
  block:
    defer: file.close()
    file.writeLine(header)
    for id in toSeq(missed.items).sorted(): file.writeLine(id)
  moveFile(tmp, path)

proc lineHint(reply, key: string): string =
  let actual = reply.toRunes
  let target = key.toRunes
  var i = 0
  while i < min(actual.len, target.len) and int(actual[i]) == int(target[i]): inc i
  if i == actual.len: return "Correct prefix. Continue at character " & $(i+1) & "."
  if i == target.len: return "Extra text starts at character " & $(i+1) & "."
  "First difference at character " & $(i+1) & "."

proc hint(reply, key: string): string =
  if '\n' notin key: return lineHint(reply,key)
  let lines = reply.splitLines()
  let expected = key.splitLines()
  for i,line in expected:
    if i >= lines.len: return "Missing line " & $(i+1)
    if lines[i] != line:
      return "Line " & $(i+1) & ": " & lineHint(lines[i],line)

proc carry(source, path: string; cards: JsonNode; missed: var HashSet[string]) =
  if not fileExists(source): quit("Progress file not found.", 2)
  let rows = readFile(source).splitLines()
  let prefix = "Nim syntax practice / nim-v"
  if rows.len == 0 or not rows[0].startsWith(prefix): quit("Invalid progress header.", 2)
  let edition = positive(rows[0][prefix.len .. ^1])
  if edition < 15 or edition > positive(header[prefix.len .. ^1]):
    quit("Incompatible edition.", 2)
  var known = initHashSet[string]()
  for c in cards.items: known.incl c["id"].getStr
  let before = missed.len
  var skipped = 0
  for i in 1 ..< rows.len:
    if rows[i].len == 0: continue
    if rows[i] in known: missed.incl rows[i]
    else: inc skipped
  if missed.len > before: save(path, missed)
  echo "Added: ", missed.len - before, "  Unknown: ", skipped, "  Review: ", missed.len

proc readReply(item: JsonNode; prompt: string; exam = false): string =
  let count = item["key"].getStr.count('\n') + 1
  var lines: seq[string]
  while lines.len < count:
    if count > 1: stdout.write(lines.len+1, "/", count, " ")
    stdout.write(prompt)
    stdout.flushFile()
    var line: string
    if not stdin.readLine(line): return ":quit"
    case line.strip
    of ":show", ":quit": return line.strip
    of ":context":
      if exam: echo "No hints during an exam. :show skips this card."
      else: echo item["context"].getStr
    else: lines.add line.strip(leading = count == 1)
  result = lines.join("\n")

proc run() =
  let args = commandLineParams()
  let mode = if args.len > 0: args[0] else: "all"
  if mode in ["-h", "--help"]:
    echo usage
    return
  let path = getAppDir() / "@EDITION@-missed.txt"
  var missed = loadMisses(path)
  if mode == "status" and args.len == 1:
    echo "Review: ", missed.len
    for id in toSeq(missed.items).sorted(): echo id
    return
  let cards = parseJson(bank)
  if mode == "carry" and args.len == 2:
    carry(args[1], path, cards, missed)
    return
  if args.len > 3 or mode notin ["all", "gap", "line", "result", "fix", "mix", "block", "pair", "spell", "exam", "review"]:
    quit(usage, 2)
  let limit = if args.len > 1: positive(args[1]) else: 10
  let sheet = if args.len > 2: positive(args[2]) else: 0
  let exam = mode == "exam"
  var choices: seq[JsonNode]
  for item in cards.items:
    if sheet != 0 and item["sheet"].getInt != sheet: continue
    if mode == "review":
      if item["id"].getStr notin missed: continue
    elif exam:
      if item["mode"].getStr != "mix": continue
    elif mode != "all" and item["mode"].getStr != mode:
      continue
    choices.add item
  if choices.len == 0:
    if mode == "review":
      echo "No misses to review."
      return
    quit("No prompts for this mode and sheet.", 2)
  randomize()
  shuffle(choices)
  let count = min(limit, choices.len)
  if exam:
    echo "Exam: answers after the score. :show skips for review. :quit stops."
  else:
    echo "Exact spelling. One retry; only first attempts score. :context / :show / :quit"
  var corrections: seq[JsonNode]
  var correct, attempted: int
  for i in 0 ..< count:
    let item = choices[i]
    let id = item["id"].getStr
    let key = item["key"].getStr
    echo "\n", i + 1, "/", count, "  ", id
    echo item["question"].getStr
    let reply = readReply(item, "> ", exam)
    if reply == ":quit": break
    inc attempted
    let wasMissed = id in missed
    if reply == key:
      inc correct
      missed.excl id
      if not exam: echo "Correct."
    else:
      missed.incl id
    if wasMissed != (id in missed): save(path, missed)
    if exam:
      if reply != key: corrections.add item
      continue
    if reply != key:
      if reply != ":show":
        if item.hasKey("opposite") and reply == item["opposite"].getStr:
          echo "That matches the other version. Compare the two forms with :context."
        else:
          echo hint(reply, key)
        let retry = readReply(item, "Retry > ")
        if retry == key:
          echo "Corrected. Kept for a first-try review."
          continue
        if retry == ":quit": break
      echo "Answer: ", key
      echo item["note"].getStr
  echo "Score: ", correct, "/", attempted, "  Review: ", missed.len
  for card in corrections:
    echo "\n", card["id"].getStr, "\n", card["question"].getStr
    echo "Answer: ", card["key"].getStr
    echo card["note"].getStr

when isMainModule: run()
