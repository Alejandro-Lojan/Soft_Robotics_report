# Soft_Robotics_report
EE631 Course project repository
# Soft Robot Path Planning & Kinematic Modeling (EE631)

## Overview
Soft robots can bend continuously and reach confined spaces inaccessible to rigid manipulators, though their infinite degrees of freedom make modeling and control challenging. This repository contains the code, baseline dataset, and visualization scripts for a project studying an elephant-trunk-inspired soft robot arm actuated by three liquid crystal elastomer (LCE) fibers ($\gamma_1, \gamma_2, \gamma_3$). 

Motion planning is formulated over a precomputed shape library dataset that connects initial and target configurations with similar poses using $k$-nearest neighbors ($k$-NN) and energy-based edge weights for obstacle avoidance (box and cylindrical obstacles). Using a toy shape library, this project replicates benchmark experiments and compares **Dijkstra** and **A\*** pathfinding algorithms from **node 741 to node 661** across multiple obstacle penalty weights ($\lambda$) to identify the optimal trajectory configuration.

---

## Repository Structure

```text
├── EE631_Student_Lab_changes.ipynb   # Main Jupyter/Colab notebook with A* implementation & experiments
├── EE631_Baseline_Lab.zip            # Required baseline environment, helper modules, and shape library data
├── matlab/                           # MATLAB scripts generating the 3D robot structural & kinematic figures
│   └── *.m                           # Scripts for fiber layout (straight & ±108° helical) and Cosserat rod model
└── README.md
