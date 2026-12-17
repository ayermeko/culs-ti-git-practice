# Task 2: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write an NFA, and how is a DFA state named after a set of NFA states? Did you have to change task 1 for it?

   Answer: My NFA has the same keys as my DFA from task 1. The only difference is that every cell in :transitions is a list of states, and if a cell is missing it means the empty set. A DFA state is a set of NFA states, and I write it as a sorted tuple like [:q0 :q1]. I sort it so the same set always looks the same, and I use a tuple because two tuples with the same content are equal keys in a table. I did not have to change task 1, because accepts? does not care what a state looks like.

2. An NFA with n states can need a DFA with up to 2ⁿ states. Why exactly 2ⁿ, and why is that an upper bound?

   Answer: A DFA state is a set of NFA states. For every one of the n NFA states there are two options, it is in the set or it is not. So there are 2·2·…·2 = 2ⁿ possible sets, and the empty set is one of them. It is an upper bound because every DFA state has to be one of these sets, so there can not be more. Usually there are fewer, because not all sets can be reached from the start.

3. Why does third-from-end-a need all 8 states, so that no smaller DFA exists? Hint: what must the DFA remember about the last three symbols? Find two words that end in different states and a suffix that tells them apart.

   Answer: The DFA has to remember if each of the last three letters was an a, because any of them can still become the third letter from the end. That is 2·2·2 = 8 cases. For example aaa and aba end in different states. If I add b, then aaab is accepted because its third letter from the end is a, but abab is rejected because it is b. It works the same for any two endings that differ somewhere: I add letters until that place is the third from the end, and then one word is accepted and the other is not. So no two of the 8 cases can be the same state.

4. Your construction builds only reachable subsets. For third-from-end-a, how many of the 16 subsets of {q0, q1, q2, q3} are never reached, and why do all reached ones contain q0?

   Answer: 8 of the 16 subsets are never reached, exactly the ones without q0. The start is {q0}, and q0 has a loop on both a and b, so q0 is always still there after the next letter. That is why every set I reach has q0 in it.

5. Bonus only: what is the ε-closure, and where in nfa-accepts? and nfa->dfa did you have to apply it?

   Answer: I did not do the bonus.

Sources and help used (if any): the lecture on DFA and NFA, my own task 1 code