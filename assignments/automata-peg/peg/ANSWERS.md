# Task 3: answers

Answer in a few sentences each, in your own words.

1. Is the set of valid command lines a regular language? Argue why or why not. If it is, why is a PEG still a good tool for this task?

   Answer: Yes, I think it is regular. Every part is a fixed pattern or something that repeats (words, tags, digits), the optional parts always come in the same order, and nothing has to be counted without a limit or nested inside each other. So in theory a DFA or one very long regex could recognise it. A PEG is still better here because it does not only say yes or no, it also builds the dictionary while it reads, for example it turns 1h30m into 90. Also the named rules like :date and :tag are much easier to read and test than one huge regex.

2. `add Pay rent due 2026-02-31` parses, but there is no 31 February. Is that a problem of syntax or of semantics? Where would you check it, and why not in the grammar?

   Answer: It is semantics, not syntax. The form is fine, the day is between 01 and 31, but the date does not exist because February has no 31st. I would check it after parsing in normal code, for example with a date function, and then show the user a clear error. Doing it in the grammar would need different rules for every month and for leap years, and the grammar would get long and hard to read.

3. What happens with `for 1h30m` if DURATION tries `Nh` before `NhMm`? Explain it with how ordered choice and the full-line match work.

   Answer: If Nh is tried first, it matches 1h and the choice is finished. Then the check for the end of the word fails, because 30m is still left. A PEG never goes back into a choice that already worked to try the next option, so the whole line fails and parse gives nil. That is why I put NhMm first, then Nh, then Mm.

4. A context-free grammar can be ambiguous: one string, two parse trees. Why can a PEG never return two different results for one input? What does it give up in exchange?

   Answer: In a PEG every choice is ordered. It takes the first option that matches and never comes back to try the others, so there is only one way to read the input and you get one result or nothing. The price is that the order of the options matters. If I put them in the wrong order, like in question 3, the grammar rejects lines that should be fine, so I have to think about the order myself.

Sources and help used (if any): PEG lecture, Janet PEG docs.