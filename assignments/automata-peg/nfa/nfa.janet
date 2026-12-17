# same keys as my dfa but every cell is a list of states
# a set of states is a sorted tuple like [:q0 :q1] so it can be a table key

(import ../dfa/dfa)

(defn- step-set
  "The set of states reachable from any state in `states` by reading `byte`."
  [nfa states byte]
  (def found @{})
  (each state states
    (each next-state (get-in nfa [:transitions state byte] [])
      (put found next-state true)))
  (tuple/slice (sorted (keys found))))

(defn- accepting-set?
  "True when at least one state in `states` is an accepting state of `nfa`."
  [nfa states]
  (var result false)
  (each state states
    (if (not (nil? (index-of state (get nfa :accepting))))
      (set result true)))
  result)

(defn nfa-accepts?
  ```
  True when `nfa` accepts the string `input`, false otherwise. Track the
  set of states the NFA can be in. A byte outside the alphabet rejects.
  ```
  [nfa input]
  (var states [(get nfa :start)])
  (each byte input
    (set states (step-set nfa states byte)))
  (accepting-set? nfa states))

(defn nfa->dfa
  ```
  The DFA that the subset construction builds from `nfa`: one state for
  each subset of NFA states reachable from the start, and no others.
  ```
  [nfa]
  (def start [(get nfa :start)])
  (def states @[start])
  # work holds the sets whose row is not filled in yet
  (def work @[start])
  (def accepting @[])
  (def transitions @{})
  (while (not (empty? work))
    (def subset (first work))
    (array/remove work 0)
    (def row @{})
    (each symbol (get nfa :alphabet)
      (def target (step-set nfa subset symbol))
      (put row symbol target)
      (if (nil? (index-of target states))
        (do
          (array/push states target)
          (array/push work target))))
    (put transitions subset row)
    (if (accepting-set? nfa subset)
      (array/push accepting subset)))
  {:states states
   :alphabet (get nfa :alphabet)
   :start start
   :accepting accepting
   :transitions transitions})

(def third-from-end-a
  {:states [:q0 :q1 :q2 :q3]
   :alphabet "ab"
   :start :q0
   :accepting [:q3]
   :transitions
   {:q0 {(chr "a") [:q0 :q1] (chr "b") [:q0]}
    :q1 {(chr "a") [:q2] (chr "b") [:q2]}
    :q2 {(chr "a") [:q3] (chr "b") [:q3]}
    :q3 {}}})

(def ends-with-ab-nfa
  {:states [:p0 :p1 :p2]
   :alphabet "ab"
   :start :p0
   :accepting [:p2]
   :transitions
   {:p0 {(chr "a") [:p0 :p1] (chr "b") [:p0]}
    :p1 {(chr "b") [:p2]}
    :p2 {}}})

# no bonus
(def a-star-b-star nil)
(def a-plus-or-b-plus nil)
