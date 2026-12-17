# Task 1: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write Q, Σ, δ, q₀ and F? Why did you choose it?

   Answer: I put the whole DFA in one struct. :states is Q, :alphabet is Σ, :start is q₀, :accepting is F and :transitions is δ. δ is a table inside a table, first I look up the state and then the byte, so it looks the same as the transition table I draw on paper. I did it like this because then one accepts? works for every automaton. F is a list because a DFA can have more than one accepting state.

2. Why is the empty word accepted by even-as and div-by-3? Which state does your automaton end in on it?

   Answer: On the empty word there are no letters, so the automaton does not move at all and stays in the start state. In both automata the start state is :q0 and it is accepting. For even-as it makes sense because zero as is an even number, and for div-by-3 the empty word counts as 0, which is divisible by 3.

3. exactly-ab is incomplete. Add the missing dead state on paper. Which transitions lead to it? Compare two choices for a byte outside Σ: rejecting it, as accepts? must, or raising an error. Why is rejecting consistent with the definition of a language over Σ?

   Answer: On paper I add a dead state q3. It gets the four missing transitions: q0 on b, q1 on a, q2 on a and q2 on b. From q3 it goes back to q3 on a and on b, so you can never get out. For a byte outside Σ I return false instead of an error. A language over Σ only has words made from Σ (L ⊆ Σ*), so a word with c in it just is not in the language. The question is "is this word in the language", and the answer is simply no, so an error would not really be correct.

4. Why can div-by-3 not have fewer than 3 states? Give, for each pair of its states, a word that is accepted from one state and rejected from the other.

   Answer: Each state stands for a remainder: q0 is 0, q1 is 1 and q2 is 2. To show that I can not merge two of them, I find a word that is accepted from one and rejected from the other:

   - q0 and q1: the empty word, because q0 accepts and q1 does not
   - q0 and q2: the empty word again, q0 accepts and q2 does not
   - q1 and q2: the word 1. From q1 I get 2·1 + 1 = 3, remainder 0, so it is accepted. From q2 I get 2·2 + 1 = 5, remainder 2, so it is rejected.

   So every pair behaves differently and I need all 3 states. With only 2 states two remainders would share one state and some word would get the wrong answer.

Sources and help used (if any): the lectures on DFA and Janet and checking youtube https://www.youtube.com/watch?v=PK3wL7DXuuw