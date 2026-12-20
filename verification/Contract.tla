---- MODULE Contract ----
\* sync: 0d1dfeaff7be4d9782ecf6d1cd5a6186c421f0cf
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@0d1dfea
\* anchor accepted: verification/model.k:5@0d1dfea
\* anchor post: verification/model.k:5@0d1dfea
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,8,12,13,14,17,18,19,20}
Observed == {7,8,12,13,14,17,18,19,20}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@0d1dfea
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
