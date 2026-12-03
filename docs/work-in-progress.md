## 2. Work in progress

[↑ Back to table of contents](../README.md#table-of-contents)

### 2.1. Current application target

R059 is already Lean-compiled and independently Comparator-verified (see [Chapter 4](building-and-verification.md#43-workflows-and-independent-statement-verification)); **no new theorem has been designated**.

The next application idea is a validated numerical **nominal-state evaluator** for future windows using the same R059 for asteroid–asteroid and asteroid–planet pairs. The goal is to try to exclude encounters **without propagating each candidate relative trajectory numerically**. A possible Python implementation and any claim of computational advantage remain *work in progress*, not achieved results.

A positive result should be printed as **Exclusion Certificate Demonstrated** only when all of R059's physical and numerical hypotheses are rigorously satisfied, including existence/continuation of the solution on the whole connecting interval. Otherwise the honest outcome is **Not Established**, not proof of an encounter.

### 2.2. Intermediate obligations

1. Produce a Lean-checked **nonvacuous example** for R059, with a nonempty target window and fully discharged hypotheses. A candidate analytic circular trajectory is not yet a Lean-checked example.
2. Certify the external gravitational force-at-anchor and physical Euclidean Lipschitz bounds for the chosen ephemeris interval. The separately proved sharp Cartesian factor `C₃` applies to a different norm; a faithful bridge or direct Euclidean proof is needed.
3. Discharge the pre-existing-solution premise by an appropriate verified existence/continuation argument.
4. Implement a rigorously rounded nominal numerical evaluator and measure certificate success rates and computational cost.
5. Later extend the method to past windows through time reversal and to whole correlated uncertainty families through justified covariance enclosures.

### 2.3. Scientific limits

R059 itself is a **conditional future-window** exclusion theorem at **any relative speed**, not a physically calibrated pair-specific conclusion or an automatic impact prediction. The exact force model may set non-gravitational contributions to zero only as an explicit modeling choice.
