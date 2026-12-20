---- MODULE Contract ----
\* sync: fef4ea9594c24af4b8062ff25f7d6d9f7abe54d0
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@fef4ea9
\* anchor accepted: verification/model.k:6@fef4ea9
\* anchor post: verification/model.k:6@fef4ea9
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,8,9}
Observed == {7,8,9}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@fef4ea9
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
