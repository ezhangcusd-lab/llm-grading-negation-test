#!/bin/sh
# 12-06: GPT-6.2 Sol, mirroring the Luna runs: (1) grade the original cogito exams, (2) write negation exams, graded by Sol + Luna.
cd "$(dirname "$0")"
S=codex:gpt-6.2-sol:medium
python3 swap_test.py run --tag sol --graders $S --parallel 6 || exit 1
python3 swap_test.py run --neg --generator codex:gpt-6.2-sol:high --exam-dir exams_neg_sol --tag neg --graders $S,codex:gpt-6-luna:low --parallel 6 || exit 1
echo ALL_DONE
