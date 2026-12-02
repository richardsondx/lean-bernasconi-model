# GAP, lean-bernasconi-model

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: The Bernasconi model: binary sequences with energy given by the sum of squared off-peak autocorrelations, mapped to an Ising spin glass. Source: Bernasconi, Journal de Physique 48 (1987), for the model. Status: the model frames the recorded class in this file. No binary sequence and no autocorrelation sum is defined in Lean here.
- G2: Low-autocorrelation sequences in the Bernasconi model, bench task labs-bernasconi: sequences with high merit factor at each length. Source: open at each length in general. Status: stated in Lean as a recorded schema form, BernasconiStatement, with `BernasconiClass` as a parameter. The statement is not proved.
- G3: The best merit factor at each length. Source: open. Status: not built here. Record values at small lengths sit in the search literature, and no theorem in this file touches them.
- G4: Golay's conjectured ceiling on the merit factor. Source: conjecture, Golay's conjecture on the asymptotic merit factor ceiling. Status: recorded here as a conjecture only. This file proves nothing about it.
- G5: The sequence link: from the recorded energy and merit factor values of this file to binary sequences, their autocorrelation sums, and search over sequences. Source: open in Lean. The recorded class is proved in this file. The sequence layer is not built here.

## Non-claims

- This library proves recorded algebra in the problem-level class: energy positivity, vanishing, nonnegativity, a swap identity, and growth under a fourth term, and merit factor positivity, vanishing, factor 4 growth, and halving.
- It states the Bernasconi merit factor class as a recorded schema form. It does not prove it.
- It does not solve the bench task labs-bernasconi.
- It does not build a binary sequence, an autocorrelation sum, or a search.
