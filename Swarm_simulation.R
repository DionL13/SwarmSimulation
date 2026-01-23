simulate <- function(num_agents, vis_dist){
  # Function simulates swarming, producing an animation of behaviour. Defines a 
  # class containing each object's position, velocity and 
  # acceleration in a single system instance at each time step and updates iteratively. 
  
  # Inputs:
    # num_agents: number of agents in the swarm (positive scalar)
    # p         : radial acceleration exponent for power law (positive scalar)
    # attr_str  : strength of attraction between objects (scalar)
    # bounds    : boundaries of simulation in each dimension (3 2-element arrays)
    # rep_dist  : repulsive distance (positive scalar)
    # vis_dist  : distance of visibility for each object (positive scalar)
    # iters     : number of iterations to simulate (positive scalar)
    # t         : time to simulate (positive scalar)
  
  # Variable inputs: 
    # start_pos : starting position of the n objects. Default is random.

  #%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    # Importing .R files containing relevant classes
    source("Agent_class.R"); 
    source("SpatialGridHash_class.R");
    source("Helpers.R");
    
    set.seed(1); # Ensures reproducibility
    # --------------------------------------------------------------------------
    ## Defining starting set up
    
      # Initializing system 
  system <- new("Agents", n=num_agents);
    
     # Initializing starting grid
  grid <- new("SpatialGridHash", bounds = list(c(0,1),c(0,1), c(0,1)), 
                                 dimensions = (2/3)*vis_dist); 
  #     # Setting hash locations of all agents in the system
  #   tiles <- grid@dimensions;
  #   for (i in 1:num_agents){
  #     system <- hashLocation(system[[i]], tiles, system)
  #   }
  #   # Initializing agent locations in the grid
  #   for (i in 1:num_agents){
  #     grid <- updateGrid(system[[i]], grid, first=TRUE); 
  #   }
  #   # List of nearby agents
  #   nearby_agents <- findNearby(system,grid);
  # }) 
}

  
  



