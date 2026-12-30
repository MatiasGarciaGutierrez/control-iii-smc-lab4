# Control III Lab 4 · Sliding mode control

[Atenea assignment](https://atenea.upc.edu/mod/assign/view.php?id=5729562) · [Lecture slides](https://atenea.upc.edu/mod/resource/view.php?id=5729559) · [Report source](report/main.tex)

Atenea lists this assignment as **Computer Room V**. The deadline is 31 December 2026 at 23:59.

| Exercises | Work | Location |
|---|---|---|
| 1–3 | Sliding dynamics, reaching time and robustness to matched disturbances | [Derivations](report/sections/) |
| 4–5 | Chattering, boundary layers and nonlinear tracking | [Derivations](report/sections/) |
| 6 | Regulate the buck converter output to 12 V | [Buck simulation](Q6Simulation/) |
| 7 | Regulate the boost converter inductor current to 2.4 A | [Boost simulation](Q7Simulation/) |

Keep shared MATLAB functions in `matlab/`, generated data in `results/` and selected figures in `report/images/`. See the [report build instructions](report/README.md).

Course PDFs stay local. Save the handout in `context/` and the lecture slides in `classes/`.

## Reproduce the results

From the repository root in MATLAB, run

    run('Q6Simulation/buck.m')
    run('Q7Simulation/boost.m')

Both scripts check continuous conduction and verify that the final millisecond averages are within 0.5% of the predicted values. They regenerate the figures in `report/images/`. See the [completed report](report/lab4_report.pdf).
