

# Soft Robot Path Planning & Kinematic Modeling (EE631)
EE631 Course project repository

## Overview
Soft robots can bend continuously and reach confined spaces inaccessible to rigid manipulators, though their infinite degrees of freedom make modeling and control challenging. This repository contains the code, baseline dataset, and visualization scripts for a project studying an elephant-trunk-inspired soft robot arm actuated by three liquid crystal elastomer (LCE) fibers ($\gamma_1, \gamma_2, \gamma_3$). 

Motion planning is formulated over a precomputed shape library dataset that connects initial and target configurations with similar poses using $k$-nearest neighbors ($k$-NN) and energy-based edge weights for obstacle avoidance (box and cylindrical obstacles). Using a toy shape library, this project replicates benchmark experiments and compares **Dijkstra** and **A\*** pathfinding algorithms from **node 741 to node 661** across multiple obstacle penalty weights ($\lambda$) to identify the optimal trajectory configuration.

---

## How to Run the Repository

### 1. Clone the Repository
```bash
git clone [https://github.com/](https://github.com/)<your-username>/<your-repo-name>.git
cd <your-repo-name>

```

### 2. Run the Python Notebook (`EE631_Student_Lab_changes.ipynb`)

`EE631_Baseline_Lab.zip` **must** be loaded and extracted before running the main experiment cells.

#### Option A: Google Colab (Recommended)

1. Upload `EE631_Student_Lab_changes.ipynb` to [Google Colab](https://colab.research.google.com/).
2. In the left sidebar, click the **Files** icon (folder symbol) and upload `EE631_Baseline_Lab.zip` into the session root directory (`/content/`).
3. Run the setup/unzip cell at the top of the notebook (or run `!unzip -q EE631_Baseline_Lab.zip` in a code cell) so the baseline modules and shape library data are accessible.
4. Click **Runtime > Run all** to build the $k$-NN shape graph, execute Dijkstra and A* searches, and generate all results tables and trajectory plots.

#### Option B: Local Jupyter Environment

1. Ensure Python 3.8+ is installed along with the required scientific packages:
```bash
pip install numpy scipy matplotlib jupyter

```


2. Extract `EE631_Baseline_Lab.zip` directly into the same folder as `EE631_Student_Lab_changes.ipynb`:
```bash
unzip EE631_Baseline_Lab.zip

```


3. Launch Jupyter and open the notebook:
```bash
jupyter notebook EE631_Student_Lab_changes.ipynb

```


4. Run all cells from top to bottom (skipping any Colab-specific file-upload prompts if already extracted locally).

### 3. Regenerate the 3D Figures in MATLAB (Optional)

1. Open MATLAB and navigate to the folder containing the `.m` scripts.
2. Open the desired script (fiber geometry or Cosserat rod model) and click **Run** to render the 3D figures.

```

```
