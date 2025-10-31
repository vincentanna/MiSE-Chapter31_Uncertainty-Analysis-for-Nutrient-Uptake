A Bayesian analytical approach following short-term nutrient additions can be used to better understand uncertainty in nutrient uptake estimates and can compensate for limited replication (Gelman and Hill 2007, Vincent et al. 2025).
Variability in short-term additions can be introduced within a given release, among releases in a given stream, and across streams.

In this repository, we provide two sample datasets that represent two different sampling scenarios: four short-term additions conducted in the same stream (temporal variation), or four releases conducted in four different streams (among-stream variation)

The R code contains steps to load data and run the Bayesian uptake model for either scenario. Both scenarios utilize the same Stan model.

We provide two user guides (HTML files) that show the expected output for each scenario.

These two examples were prepared using ammonium data. However, the code and associated Stan model can be modified by substituting ammnonium for another analyte, such as nitrate, soluble reactive phosphorus, gene copies, or others.
