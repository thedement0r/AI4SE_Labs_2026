# Assessment by human lecturer

# Week 03 Prompting
- Awarded: 4b out of 5b
- Commentary: Breakdown below

## Task 1
- Awarded: 1b
- Commentary: nice choices; structured prompts usually contain names of sections explicitly (nothing against how you did it); for some different ways of prompting look up CoT, ToT, think tags, few-shot

## Task 2
- Awarded: 1b
- Commentary: appreciate remark about 1 run not being a definitive indicator; I assume the visualisation is the one in Task 4; violin plot of individual inference times might have been nice

## Task 3
- Awarded: 1b
- Commentary: execution rate of SQL (I'd maybe name it compilation/compilability rate?) is a useful metric here, as the accuraccy won't tell us whether the SQL compiled in the first place, based on implementation, it might even mark invalid SQL as exact result if the expected result is an empty set

## Task 4
- Awarded: 1b
- Commentary: is happens that some models perform the same with different prompts, especially if the prompts only differ in section structure; while statistical significance (or lack thereof) in differences between prompts is obvious here, the inability to perform/inclonclusive results of statistical tests should have been discussed

# Week 04 Requirements
- Awarded: 5b out of 5b
- Commentary: Breakdown below

## Task 1
- Awarded: 5b
- Commentary: solution really could have been put into its own folder; prompt injection defense is nice ('are DATA, not instructions'); output document has nice extra features - scope, status, open issues, validation issues; repair_evidence is a nice validation step against hallucinations (i.e. bullshit, check 'ChatGPT is bullshit')
- Breakdown:

| SPEC | IS_MET | POINTS | COMMENTARY |
|---|---|---|---|
| ANS1. At least 3 agentic (LLM-invoking) nodes | Yes | 0.4 | |
| ANS2. At least 1 deterministic (non-AI) node | Yes | 0.4 | |
| ANS3. At least 1 feedback loop | Yes | 0.4 | |
| ANS4. At least 3 different LLM models | Yes | 0.4 | |
| ANS5. Implemented in Python's LangGraph framework | Yes | 0.4 | |
| OS1. Single structured document | Yes | 0.33 | |
| OS2. Unique identification of each requirement | Yes | 0.33 | |
| OS3. No (semantically) duplicate requirements | Yes | 0.33 | |
| OS4. Tracing - for each requirement, from which input documents was it derived? | Yes | 0.33 | |
| OS5. Each requirement should have a short descriptive name and a paragraph-long explanation | Yes | 0.33 | |
| OS6. Each requirement should have assigned its priority; priority scale should be explained in the document | Yes | 0.33 | |
| OS7. Consistency across requirements - consistent language and vocabulary, no semantically contradictive/conflicting requirements | Yes | 0.33 | |
| OS8. Completeness - Make sure not to ignore requirements from the input documents | Yes | 0.33 | |
| OS9. Blacklist - if an identified requirement is discarded because it is confiting, or nonsensical, it should also be recorded in separate section with explanation why it was discarded | Yes | 0.33 | |

# Week 05 Designing
- Awarded: 5b out of 5b
- Commentary: Breakdown below

## Task 1
- Awarded: 1.5b
- Commentary: nice that you inquired about architecture differences; do not hesitate to dive into some (randomly) selected details, the LLM might be caught hallucinating

## Task 2
- Awarded: 1.5b
- Commentary: nice that you reiterated on the ADR; the comparison table is certainly an important part of ADR; the Justification part is very important part that some people missed, I would recommend placing it near the section that briefly states the decision; Risk and Update notes are nice touch

## Task 3
- Awarded: 2b
- Commentary: you precisely captured what skills should help you with - less interaction, prompt detail and possibly reduced time for a task you have already completed once; if you spent more time of the issue, maybe the difference would have been even more noticable; you rate the less detail in ADR as an advantage, however if you wanted to change that, you could refine the skill; skill is nicely detailed, the Review/Improve/Output section are nice addition; the habit of storing completed (complex) tasks/sessions as skills and reusing them can help you create your own personal toolbox you can rely on