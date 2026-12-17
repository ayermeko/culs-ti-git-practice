# every part captures a key and a value and struct turns them into the dictionary
# a missing optional part captures nothing so its key is not there

(defn- make-date [year month day] {:year year :month month :day day})
(defn- make-time [hour minute] {:hour hour :minute minute})
(defn- hours-and-minutes [hours minutes] (+ (* 60 hours) minutes))
(defn- hours-only [hours] (* 60 hours))

(def grammar
  (peg/compile
    ~{:S (some " ")
      :_ (any " ")
      # a word ends with a space or the end of the line
      :end (+ (look 0 " ") -1)
      :digit (range "09")
      :number (number (some :digit))

      :escape (* "\\" (<- (set "\"\\")))
      :plain (<- (if-not (set "\"\\") 1))
      :quoted (* "\"" (% (some (+ :escape :plain))) "\"" :end)
      :keyword (* (+ "due" "at" "for") :end)
      :word (* (not :keyword) (not "#") (some (if-not (set " \"") 1)))
      :bare (<- (* :word (any (* :S :word))))
      :title (* (constant :title) (+ :quoted :bare))

      :tag (* "#" (<- (some (+ (range "az" "09") "-"))) :end)
      :tags (* (constant :tags) (group (any (* :S :tag))))

      :year (number (repeat 4 :digit))
      :month (number (+ (* "0" (range "19")) (* "1" (range "02"))))
      :day (number (+ (* "0" (range "19")) (* (range "12") :digit) (* "3" (range "01"))))
      :date (/ (* :year "-" :month "-" :day :end) ,make-date)
      :hour (number (+ (* (range "01") :digit) (* "2" (range "03"))))
      :minute (number (* (range "05") :digit))
      :time (/ (* :hour ":" :minute :end) ,make-time)
      # the longest form goes first because a choice never goes back
      :duration (* (+ (/ (* :number "h" :number "m") ,hours-and-minutes)
                      (/ (* :number "h") ,hours-only)
                      (* :number "m"))
                   :end)
      :id (number (* (range "19") (any :digit)))

      :due (* :S "due" :S (constant :date) :date)
      :at (* :S "at" :S (constant :time) :time)
      :for (* :S "for" :S (constant :duration) :duration)
      :range (* :S (constant :range)
                (+ (* "today" (constant :today))
                   (* "week" (constant :week))
                   (* "all" (constant :all)))
                :end)

      :add (* "add" (constant :command) (constant :add)
              :S :title :tags (? (* :due (? :at))) (? :for))
      :start (* "start" (constant :command) (constant :start)
                :S :title :tags (? :at))
      :stop (* "stop" (constant :command) (constant :stop) (? :at))
      :done (* "done" (constant :command) (constant :done)
               :S (constant :id) :id :end)
      :list (* "list" (constant :command) (constant :list) (? :range) :tags)

      :main (/ (* :_ (+ :add :start :stop :done :list) :_ -1) ,struct)}))

(defn parse
  "The command `line` as a dictionary, or nil when it is not a command."
  [line]
  (first (peg/match grammar line)))
