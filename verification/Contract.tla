---- MODULE Contract ----
\* sync: 66644d969f7c96b0a0af8715f33ba17cb1349377
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@66644d9
\* anchor accepted: verification/model.k:5@66644d9
\* anchor post: verification/model.k:5@66644d9
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,8,12,13,14,17,18,19,20}
Observed == {7,8,12,13,14,17,18,19,20}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@66644d9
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
