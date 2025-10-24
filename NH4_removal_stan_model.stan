//
// This Stan program defines a simple model, with a
// vector of values 'y' modeled as normally distributed
// with mean 'mu' and standard deviation 'sigma'.
//
// Learn more about model development with Stan at:
//
//    http://mc-stan.org/users/interfaces/rstan.html
//    https://github.com/stan-dev/rstan/wiki/RStan-Getting-Started
//

// The input data is a vector 'y' of length 'N'.
data {
  
  int <lower=1> N; //number of data points, ammonium
    
    int <lower=1> groupN; //number of ammonium additions for all streams and dates
    int <lower=1> siteN; //number of streams
    
    vector [N] amm;//normalized NH4 concentration
    vector [N] stationcorr;// stations, start from 0
    vector [groupN] Q; //discharge
    vector [groupN] w; //width
      
    int <lower=0> group[N]; //group number for indexing vector
    //int   <lower=0> groupnum[groupN]; vector of 1-4 for indexing the groups to sites
    int <lower=0> streamnum[groupN]; //index vector for stream

}

// The parameters accepted by the model. Our model
// accepts two parameters 'mu' and 'sigma'.
parameters {
 
 vector <lower=0> [groupN] logvf;
    real<lower=0> sigma_amm; // error in ammonium
    real<lower=0> A_naught;

    vector <lower=0> [siteN] streammeanlogvf; // constrained above 0; intercept for each of the 4 streams, random effect b/c streams aren't replicated
    real<lower=0> sigma_stream; // error in log vf within streams, residual error in the regression

    real meanvf; //meanlogvf
    real<lower=0> sigma_logvf; // error in log vf among streams
 
}

transformed parameters{
    vector  [groupN] k;
    
    k = w .* exp(logvf) ./ Q; //use Q, vf, w to calculate k for each release; should be in meters.  .* means vector multiplication
    
    }

// The model to be estimated. We model the output
// 'y' to be normally distributed with mean 'mu'
// and standard deviation 'sigma'.
model {
     //priors. 
    A_naught~normal(1,0.1);
    sigma_amm~normal(0,3);
    
for (j in 1:groupN){
    logvf[j] ~ normal(streammeanlogvf[streamnum[j]], sigma_stream);
}

    sigma_stream ~ normal (0,10); 

    streammeanlogvf~normal(meanvf, sigma_logvf);
    
    sigma_logvf ~ normal(0, 0.5);  //Too tight?
    
    meanvf~normal(log(4.4), 1.3); //from prior studies
    

  
    //likelihood    	
    for (i in 1:N) {
    amm[i] ~ normal(A_naught*exp(-k[group[i]]*stationcorr[i]) , sigma_amm); 
    }
    
    }
    
    generated quantities {
    
    vector [N] amm_tilde;
    
    for (n in 1:N) amm_tilde[n] = normal_rng(A_naught*exp(-k[group[n]]*stationcorr[n]) , sigma_amm);
    
    
}

