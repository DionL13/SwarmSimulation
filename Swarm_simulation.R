simulate <- function(num_agents, p, attr_str, vis_dist, iters, t){
  # Function simulates swarming, producing an animation of behaviour. Defines a 
  # class containing each object's position, velocity and 
  # acceleration at each time step and updates iteratively. 
  
    # Movement mechanism
  # So as to not keep track of each agent individually, subsets of agents are 
  # influenced by the distance of visibility, vis_dist, acting on all agents 
  # with position within vis_dist of other agents. No field of view component 
  # was included since swarms will usually be large enough that another agent 
  # will always be within the field of view, and if not, agents will look around
  # to find other agents. Thus a 360 degree field of view is assumed. 
  
  # To achieve this, a search for each time-step 
  # is performed for ANY agents within vis_dist of another agent by uniform grid 
  # hashing. That is, discretizes the space with grid spacing of (2*vis_dist)/1.5 
  # (since the distance to the outer grid from the centre is vis_dist and 
  # comprises 3 half-boxes), and checks the 26 (3^3 -1) neighbouring grid cells
  # for agents in this region. If agents lie in these cells, then the attraction 
  # term is switched on. Assumes constant acceleration between each time step,
  # reasonable due to small time-steps. 
  
  # ------------------------------------------------------------------------
  
    # Defining interactions between objects
  
  # Agent attraction:
    # Attraction implemented via a weak acceleration to all agents within the 
    # visible range. Acceleration goes as a radial inverse square. The 
    # rows of r represent the radial distance of each agent to the origin. The
    # radius of visibility, vis_rad, is r+vis_dist.
  
    # Updating acceleration by previous acceleration plus the attractive strength 
    # divided by the distance to the p-th power for each agent multiplied by the 
    # unit vector (vec_r/r) to the com (hence p+1). 
  
  # -------------------------------------------------------------------------
  
  # Inputs:
    # num_agents: number of agents in the swarm
    # p         : radial acceleration exponent for power law
    # attr_str  : strength of attraction between objects
    # rep_dist  : repulsive distance 
    # vis_dist  : distance of visibility for each object
    # iters     : number of iterations to simulate
    # t         : time to simulate
  
  # Variable inputs: 
    # start_pos : starting position of the n objects. Default is random.

  #%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
  
  source("State_class.R"); # Importing class file 
  set.seed(1);
  # --------------------------------------------------------------------------
  ## Defining starting set up 
  system <- new("State", n=num_agents); # Sets up system of n agents as a vector of matrices
  # -------------------------------------------------------------------------
  dt <- t/iters; # Defines time-steps
  
  for (i in 1:iters){
    
    # Running a single simulation iteration
    
    # Agent attraction
    r <- sqrt(rowSums(systems@x^2)); # radial position of each agent 
    
    # Discretizing space 
    spacing <- seq(from = 0, to = 1, by = vis_dist/3);
    grid <- array( ,c(1/(vis_dist/3),1/(vis_dist/3),1/(vis_dist/3)); 
    
    

    if 
  
    
    # Updating agents' accelerations, velocities and positions
    system@a <- system@a + attr_str*(vec_r/r^(p+1));
    system@v <- system@v + system@a*dt;
    system@x <- system@x + system@v*dt;
    
    

    
  }
}
 
    
    
# Com attraction (unused)
com <- colSums(system@x)/num_agents;
vec_r <- system@x-rep(com, each = nrow(system@x)); # rep() for recycling
r <- sqrt(rowSums(vec_r^2)); # row-wise distance  to com

    
  
  
  


