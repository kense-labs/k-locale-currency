---- MODULE Contract ----
\* sync: 71b065e8ee938ba3a944b0a614d9072f9b17eefe
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@71b065e
\* anchor accepted: verification/model.k:5@71b065e
\* anchor post: verification/model.k:5@71b065e
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Observed == {5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@71b065e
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
