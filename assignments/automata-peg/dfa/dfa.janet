# a dfa is one struct with :states :alphabet :start :accepting and :transitions
# the transition keys are bytes so (chr "a") is used for a

(defn accepts?
  ```
  True when `dfa` accepts the string `input`, false otherwise. A byte
  outside the alphabet, or a missing transition, rejects: never an error.
  ```
  [dfa input]
  (var state (get dfa :start))
  # a missing transition gives nil and it stays nil until the end
  (each byte input
    (set state (get-in dfa [:transitions state byte])))
  (not (nil? (index-of state (get dfa :accepting)))))

(defn complete?
  "True when `dfa` has a transition for every state and every symbol of its alphabet."
  [dfa]
  (var result true)
  (each state (get dfa :states)
    (each symbol (get dfa :alphabet)
      (if (nil? (get-in dfa [:transitions state symbol]))
        (set result false))))
  result)

(defn state-count
  "The number of states of `dfa`."
  [dfa]
  (length (get dfa :states)))

(def even-as
  {:states [:q0 :q1]
   :alphabet "ab"
   :start :q0
   :accepting [:q0]
   :transitions
   {:q0 {(chr "a") :q1 (chr "b") :q0}
    :q1 {(chr "a") :q0 (chr "b") :q1}}})

# the state is the remainder after dividing by 3
(def div-by-3
  {:states [:q0 :q1 :q2]
   :alphabet "01"
   :start :q0
   :accepting [:q0]
   :transitions
   {:q0 {(chr "0") :q0 (chr "1") :q1}
    :q1 {(chr "0") :q2 (chr "1") :q0}
    :q2 {(chr "0") :q1 (chr "1") :q2}}})

(def ends-with-ab
  {:states [:q0 :q1 :q2]
   :alphabet "ab"
   :start :q0
   :accepting [:q2]
   :transitions
   {:q0 {(chr "a") :q1 (chr "b") :q0}
    :q1 {(chr "a") :q1 (chr "b") :q2}
    :q2 {(chr "a") :q1 (chr "b") :q0}}})

# no dead state here so this one is incomplete
(def exactly-ab
  {:states [:q0 :q1 :q2]
   :alphabet "ab"
   :start :q0
   :accepting [:q2]
   :transitions
   {:q0 {(chr "a") :q1}
    :q1 {(chr "b") :q2}
    :q2 {}}})
