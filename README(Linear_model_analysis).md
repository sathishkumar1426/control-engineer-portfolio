# 01 — Linear Model and Stability Analysis

## Objective
Demonstrate a repeatable workflow for inspecting a continuous-time state-space model and assessing its open-loop eigenvalues.

## Engineering method
For a linearized model

\[\dot{x}=Ax+Bu, \qquad y=Cx+Du\]

the eigenvalues of `A` describe the natural modes of the unforced linear system. For a continuous-time LTI model, a mode with a positive real part is unstable; a negative real part indicates asymptotic decay. Complex-conjugate pairs indicate oscillatory modes.

## Run
In MATLAB, set this folder as the current folder and execute:

```matlab
run_demo
```

The A and B matrices below are synthetic, dimensionally consistent examples only. They are not aircraft data.
