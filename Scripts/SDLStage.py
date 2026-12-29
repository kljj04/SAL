# Scripts/SDLStage.py
# SAL Project
# Copyright (C) 2026 SAL Developer kljj04

import os
import re
import selectors
import subprocess
import sys
import time

Stage, Color, Reset, *Command = sys.argv[1:]
Started = time.monotonic()
Terminal = sys.stderr.isatty()
Progress = 0
Detail = ""


def Draw(Finished=False):
    Elapsed = f"{int((time.monotonic() - Started) * 1000)}ms"
    Label = Stage
    Styled = Label
    if Stage == "Build":
        Full, Partial = divmod(Progress * 24 * 8 // 100, 8)
        Blocks = "█" * Full + " ▏▎▍▌▋▊▉"[Partial].strip()
        Empty = " " * (24 - len(Blocks))
        Label = f"Build [{Blocks}{Empty}] {Progress:3d}%"
        Styled = f"Build [{Color}{Blocks}{Reset}{Empty}] {Progress:3d}%"
    elif Detail and not Finished:
        Label = Styled = f"{Stage} · {Detail[:44]}"
    Width = os.get_terminal_size(sys.stderr.fileno()).columns if Terminal else 0
    if Terminal and Width < len(Label) + len(Elapsed) + 12:
        Label = Styled = Stage
    Column = Width - len(Elapsed) - 3
    Gap = f"\033[{Column}G" if Column > len(Label) + 8 else " "
    Prefix = "\r\033[2K" if Terminal else ""
    print(f"{Prefix}{Color}[SDL3]{Reset} {Styled}{Gap}··· {Elapsed}",
          end="\n" if Finished else "", file=sys.stderr, flush=True)


with subprocess.Popen(Command, stdout=subprocess.PIPE, stderr=subprocess.STDOUT) as Process:
    Log = bytearray()
    Pending = b""
    with selectors.DefaultSelector() as Selector:
        Selector.register(Process.stdout, selectors.EVENT_READ)
        while True:
            if Terminal:
                Draw()
            if not Selector.select(0.1):
                continue
            Chunk = os.read(Process.stdout.fileno(), 65536)
            if not Chunk:
                break
            Log.extend(Chunk)
            *Lines, Pending = (Pending + Chunk).split(b"\n")
            for Line in Lines:
                Match = re.match(rb"\[\s*(\d+)%\]", Line)
                if Match:
                    Progress = max(Progress, min(100, int(Match[1])))
                elif Line.startswith((b"-- Looking", b"-- Performing", b"-- Detecting", b"-- Checking")):
                    Detail = Line[3:].decode(errors="replace")
    Status = Process.wait()
    if Stage == "Build" and Status == 0:
        Progress = 100
    Draw(Finished=True)
    if Status:
        sys.stderr.buffer.write(Log)
    sys.exit(Status)
