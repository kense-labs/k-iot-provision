---- MODULE Contract ----
\* sync: d2ef20e389bfe17772a6c3f8c16c99516c9cd4dc
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@d2ef20e
\* anchor accepted: verification/model.k:5@d2ef20e
\* anchor post: verification/model.k:5@d2ef20e
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {10,11,12,14,15,16}
Observed == {10,11,12,14,15,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@d2ef20e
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
