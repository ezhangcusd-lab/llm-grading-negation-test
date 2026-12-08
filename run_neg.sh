#!/bin/sh
# 12-06: negation-heavy exams written by Luna and Gemma 4 26B, each graded by both (tests paper 3 "Semantic Limitations").
cd "$(dirname "$0")"
L=codex:gpt-6-luna:high; G=llama:gemma4-26b-iq4xs
for gen in luna gemma26; do
  [ $gen = luna ] && GEN=$L || GEN=$G
  python3 swap_test.py run --neg --generator $GEN --exam-dir exams_neg_$gen --tag neg --graders codex:gpt-6-luna:low --parallel 6 || exit 1
  python3 swap_test.py run --neg --generator $GEN --exam-dir exams_neg_$gen --tag neg --graders $G --parallel 2 || exit 1
done
echo ALL_DONE
