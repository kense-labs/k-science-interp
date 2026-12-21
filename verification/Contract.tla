---- MODULE Contract ----
\* sync: 6ca68db75f816c62a39ff7142d423fad9f5fe89c
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@6ca68db
\* anchor accepted: verification/model.k:6@6ca68db
\* anchor post: verification/model.k:6@6ca68db
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,8,9}
Observed == {7,8,9}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@6ca68db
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
