# LLM grading and negation questions: a small follow-up test

A small test inspired by Lipow and Rowe, "Not Ready for Prime Time: Generating and Grading
Test Questions for Adult Learners with Large Language Models" (CSCI 2025). It asks two things:

1. **Answer swapping.** When an LLM grades a multiple-choice exam, how often does it misread
   which answer the student picked, and does putting the student's answer on its own line
   (instead of an asterisk next to the choice) help?
2. **Negation questions.** The paper says LLMs struggle with "Which of the following is NOT ..."
   questions. Do larger, newer models still have that problem when they write or grade them?

## Setup

- Cogito 8B wrote two 30-question multiple-choice exams on introductory AI (`exams/`).
- Each grader graded each exam in two formats, 3 runs per format:
  - `star`: the student's pick is marked with `*` (the paper's format)
  - `separate`: a `Student answer: x` line under each question
- The simulated student always picks the answer in the exam's key, so a perfect grader
  scores 100%.
- Metrics, per grader and format:
  - **swap%**: the grader reports a different student answer than the real one
  - **deduct%**: the grader marks a keyed answer wrong
  - **keydis%**: the grader disagrees with the exam's answer key
- For the negation test (`--neg`), the generator was told that at least half the questions
  must be "Which of the following is NOT ..." questions. GPT-6 Luna, Gemma 4 26B (Q4) and
  GPT-6.2 Sol each wrote two exams (`exams_neg_*/`), which were then graded the same way.

## Results (summaries in `summaries/`, raw grader output in `results_*.jsonl`)

| Test | Result |
|---|---|
| Small local models (the paper's four plus newer small models), Cogito exams | Swaps of 0–13% and deductions of 0–25% depending on model and format (`report_small_models.txt`) |
| GPT-6 Luna and GPT-6.2 Sol grading the Cogito exams | 0 swaps. Every deduction was on one of the same 5 questions, where Cogito's key was wrong or the question was ambiguous; both models flagged the same 5 |
| Negation exams by Luna and Gemma 4 26B | 36/60 and 31/60 NOT-questions; 0 swaps and 0 key disagreements across 48 gradings, but the wrong choices were often absurd, so the questions were easy |
| Negation exams by Sol | 31/60 NOT-questions with plausible wrong choices; all 31 keys checked correct; 0 swaps, 0 deductions |

Limits: only 2 exams per generator, 3 runs per format, and one topic (intro AI). The answer
keys were checked by reading, not by a panel of instructors.

## Running it

Local models run through Ollama (`http://127.0.0.1:11434`); `llama:` graders use a
llama-server on port 8091; `codex:<model>:<effort>` graders call the Codex CLI.

```sh
python3 swap_test.py smoke                       # one tiny exam, one model
python3 swap_test.py run --exams 2 --runs 3      # generate (cached) and grade
python3 swap_test.py report                      # table for the local graders
sh run_neg.sh                                    # negation exams: Luna + Gemma 4 26B
sh run_sol.sh                                    # Sol grading + Sol negation exams
```

Generated exams and grader outputs are cached on disk, so rerunning skips finished work.
