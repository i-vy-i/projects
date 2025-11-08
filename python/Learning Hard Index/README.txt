LEARNING HARD INDEX (LHI) ANALYSIS USING t-SNE AND UMAP
=====================================================

This project explores the Learning Hard Index (LHI) — a quantitative measure 
of how difficult a dataset is to learn — using both t-SNE and UMAP 
dimensionality reduction techniques. The analysis is performed on the Iris 
and COVID datasets to assess label–manifold alignment and learning hardness 
across different parameter settings.

[Google Colab link]
https://colab.research.google.com/drive/1aGl0x08EPsRrswEB8482iUQh7e06yyxF?usp=sharing


OVERVIEW
-----------------------------------------------------
The Learning Hard Index (LHI) evaluates how well the intrinsic structure of data 
aligns with its true labels. It is defined as:

    LHI(X) = 1 - AMI(Xr, Xp)

where:
    AMI = Adjusted Mutual Information between true labels and K-means cluster assignments
    Xr  = data representation (raw or reduced by t-SNE/UMAP)

A lower LHI indicates learning-easy data (clusters match labels well),
while a higher LHI suggests learning-hard data (clusters and labels are misaligned).


OBJECTIVES
-----------------------------------------------------
1. Understand and implement LHI computation based on Adjusted Mutual Information (AMI).
2. Compare LHI values for the Iris dataset:
   - Without t-SNE (raw features)
   - With t-SNE visualization
3. Analyze COVID data:
   - With and without t-SNE across different perplexity values
   - With and without UMAP across different neighborhood sizes
4. Draw conclusions about dataset difficulty and the effect of manifold learning.


METHODOLOGY
-----------------------------------------------------
Datasets:
  - Iris: 4-feature flower classification dataset
  - COVID: custom dataset with numerical features and categorical labels

Pipeline:
  1. Load and preprocess data (drop non-numeric columns, encode labels)
  2. Compute baseline LHI using K-means on raw data
  3. Apply t-SNE and UMAP for nonlinear dimensionality reduction
  4. Recompute LHI in the embedded space
  5. Visualize embeddings and summarize results

Parameters tested:
  - t-SNE: Perplexity = [5, 10, 15, 20, 25, 30]
  - UMAP: n_neighbors = [5, 10, 15, 20, 25, 30]


KEY FINDINGS
-----------------------------------------------------
IRIS DATASET
  - Without t-SNE: LHI = 0.2449 → learning-able
  - With t-SNE:   LHI = 0.1885 → learning-able
  - Clusters are well-separated; t-SNE slightly improves alignment.

COVID DATASET (t-SNE)
  - LHI(t-SNE): ~0.93–0.95
  - LHI(baseline): ~0.79
  - Clusters overlap heavily; high LHI suggests learning-hard data.
  - t-SNE does not significantly improve separability across perplexity settings.

COVID DATASET (UMAP)
  - LHI(UMAP): ranges 0.75–0.94 depending on neighborhood size.
  - Smaller neighborhoods (n_neighbors=5) slightly reduce LHI.
  - Larger neighborhoods blur local details, increasing LHI again.


CONCLUSIONS
-----------------------------------------------------
- t-SNE and UMAP improve visualization but not necessarily learnability.
- The Iris dataset is inherently easy to learn with well-defined class separation.
- The COVID dataset remains learning-hard even after dimensionality reduction.
- Parameter tuning affects layout but only slightly influences LHI.


DEPENDENCIES
-----------------------------------------------------
Python 3.x
Required libraries:
  - pandas
  - numpy
  - matplotlib
  - scikit-learn
  - umap-learn


HOW TO RUN
-----------------------------------------------------
1. Open LHI.ipynb in Google Colab.
2. Install required dependencies if not already available.
3. Mount Google Drive and load datasets:
       from google.colab import drive
       drive.mount('/content/drive')
       iris = pd.read_csv("/content/drive/My Drive/Colab Notebooks/Data/iris.csv")
       covid = pd.read_csv("/content/drive/My Drive/Colab Notebooks/Data/COVID.csv")
4. Run cells sequentially to reproduce all analyses and plots.


REFERENCES
-----------------------------------------------------
- Han, H. (2021). Learning Hardness Index (LHI): A Quantitative Evaluation for Data Learnability.
