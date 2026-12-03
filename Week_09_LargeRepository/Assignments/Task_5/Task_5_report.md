Results report


Setup	    Suggested           avg rating	    Total tokens	Execution time
Task 1 —    Basic	            8.50/10	            N/A	            290.199 s
Task 2 —    Rude	            9.00/10	           772,105	        214.667 s
Task 3 —    AGENTS.md	        9.75/10	          1,455,716	        283.107 s
Task 4 —    AGENTS.md + grep	9.25/10	          1,386,400	        214.136 s


Task 1 gave good answers, but some lacked detailed code examples. Task 2 gave more practical answers and used the fewest recorded tokens. However, it continued the previous session, so Codex already knew the repository. So I think that it doesnt prove that being rude improved the answers.

Task 3 gave the most detailed and useful answers in this review. The AGENTS.md files may have helped Codex understand the repository structure. However, this approach used more tokens and took more time than Task 4.

Task 4 was the fastest, although almost tied with Task 2. Using grep with AGENTS.md produced focused answers and used fewer tokens than Task 3. It provided a good balance between answer quality and speed.

Overall, Task 3 had the highest suggested quality rating, while Task 4 would be a practical choice for everyday work cause its not so far from best option. The time spent creating AGENTS.md is not included in the question-answering times, but it taskes roughly like 10 mins. Exact inference times were unavailable, and Task 1 token usage was not recorded.