# Counting modes of three bivariate Gaussian components

[Read the manuscript](paper.pdf) · [Edit the Typst source](paper.typ)

Research manuscript by the project account @soyo-seoul. All reviews were internal AI assessments. The manuscript distinguishes the mathematical reviews from later checks of readability and layout in “Provenance and review status.” It has received no external peer review or formal verification.

The proposed bound of 40 counts distinct local maxima including degenerate ones. For arbitrary mixtures, the proposed bound of 79 counts only nondegenerate critical points. It covers all critical points on the dense regular family used in the argument. The transfer to degenerate modes uses finiteness from [Améndola and Rodriguez, Theorem 1.1](https://arxiv.org/html/2608.28558v2#S1.Thmtheorem1). The nondegenerate count is independent of that theorem. The weights may be any positive probabilities and the three covariances may vary independently.

## Build locally

From this directory, with Typst 0.15.1 and its bundled fonts, run

~~~sh
typst compile --ignore-system-fonts paper.typ paper.pdf
~~~

Alternatively, in a Python virtual environment, use the Python binding used for this PDF (Python 3.13.14, typst 0.15.2, embedded compiler 0.15.1).

~~~sh
python -m pip install typst==0.15.2
python -c "from pathlib import Path; import typst; p=Path('paper.typ'); p.with_suffix('.pdf').write_bytes(typst.compile(p.read_bytes(), ignore_system_fonts=True))"
~~~

Use a local working directory accessible to the compiler. No other project files, external packages for Typst, downloaded fonts or bibliography database are required. Compilation itself works offline. The source suppresses the document date. Different compiler builds may produce different PDF bytes.

## Reading guide

The first page outlines the proof and distinguishes the literature bound of 196 modes from the proposed bound of 40. Section 1.1 derives 123 modes as a separate upper bound by specializing Pang’s argument. Sections 2–4 reduce the critical count to a tangency count. Sections 5–6 give the complex intersection argument. Section 7 transfers the estimates to every admissible mixture. The counts at successive stages are tabulated at the end of Section 7.
