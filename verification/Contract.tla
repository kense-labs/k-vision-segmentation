---- MODULE Contract ----
\* sync: 11b6cd8f0cd3f74c58bd6954124e73bcafd6ac5a
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@11b6cd8
\* anchor accepted: verification/model.k:5@11b6cd8
\* anchor post: verification/model.k:5@11b6cd8
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6}
Observed == {3,4,5,6}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@11b6cd8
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
