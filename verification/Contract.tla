---- MODULE Contract ----
\* sync: 38ef9c530524368302bd81cec4cde3aa2c1f288f
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@38ef9c5
\* anchor accepted: verification/model.k:5@38ef9c5
\* anchor post: verification/model.k:5@38ef9c5
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6}
Observed == {3,4,5,6}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@38ef9c5
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
