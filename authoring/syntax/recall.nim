## Compile in the extracted kit: nim c recall.nim
## Only the embedded card bank is read. User answers are compared as text.
import std/[json, os, random, sets, strutils, tempfiles, algorithm, sequtils]

const
  bank = staticRead("cards.json")
  header = "Nim syntax practice / @EDITION@"
  usage = """recall [all|gap|line|result|fix|mix|review] [count] [sheet]
  recall gap 10        ten gaps, shuffled without replacement
  recall line 5 37     the five whole lines on sheet 37
  recall result 5 68   five result expressions on sheet 68
  recall review        up to ten previous misses
  :context             show preceding declarations on this sheet
  :show                reveal the answer and save it for review
  :quit                leave the current question unscored"""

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

proc run() =
  let args = commandLineParams()
  let mode = if args.len > 0: args[0] else: "all"
  if mode in ["-h", "--help"]:
    echo usage
    return
  if args.len > 3 or mode notin ["all", "gap", "line", "result", "fix", "mix", "review"]:
    quit(usage, 2)
  let limit = if args.len > 1: positive(args[1]) else: 10
  let sheet = if args.len > 2: positive(args[2]) else: 0
  let path = getAppDir() / "@EDITION@-missed.txt"
  var missed = loadMisses(path)
  var choices: seq[JsonNode]
  for item in parseJson(bank).items:
    if sheet != 0 and item["sheet"].getInt != sheet: continue
    if mode == "review":
      if item["id"].getStr notin missed: continue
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
  echo "Exact spelling. :context / :show / :quit"
  var correct, attempted: int
  for i in 0 ..< count:
    let item = choices[i]
    let id = item["id"].getStr
    let key = item["key"].getStr
    echo "\n", i + 1, "/", count, "  ", id
    echo item["question"].getStr
    var reply: string
    while true:
      stdout.write("> ")
      stdout.flushFile()
      if not stdin.readLine(reply): reply = ":quit"
      reply = reply.strip
      if reply != ":context": break
      echo item["context"].getStr
    if reply == ":quit": break
    inc attempted
    let wasMissed = id in missed
    if reply == key:
      inc correct
      missed.excl id
      echo "Correct."
    else:
      missed.incl id
      echo "Answer: ", key
      echo item["note"].getStr
    if wasMissed != (id in missed): save(path, missed)
  echo "Score: ", correct, "/", attempted, "  Review: ", missed.len

when isMainModule: run()
