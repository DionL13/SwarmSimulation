## Defining class containing position, velocity and acceleration of each agent 

# Class attributes (stored as rows of matrices for each agent)
  # x         : Nx3 Matrix with each row as a 3-dimensional position vector
  # v       ` : Nx3 Matrix with each row as a 3-dimensional velocity vector 
  # a         : Nx3 Matrix with each row as a 3-dimensional acceleration vector
  # indices   : Nx3 Matrix with each row as a 3-element tuple (i,j,k) of grid position
  # prey      : scalar from 0 (prey) to 1 (predator) for how predatory agents are

# ----------------------------------------------------------------------------

# Defining State as a class containing state attributes for each agent
Agents <- setClass("Agents", slots = c(x = "matrix", 
                                     v = "matrix", 
                                     a = "matrix",
                                     indices = "matrix",
                                     prey = "numeric"));

# ----------------------------------------------------------------------------
## Class Methods


  # Initialize 
    # Defining initialize method, where new() initializes new State object as .Object, 
    # then calls initialize() with the function associated with the State class (i.e. its
    # method). An instance of the class is a single agent.


setMethod("initialize", "Agents", 
          function(.Object,n, x = matrix(runif(3*n), nrow = n, ncol = 3),
                              v = matrix(runif(3*n),nrow = n, ncol = 3),
                              a = matrix(runif(3*n),nrow = n, ncol = 3))
                                  {
            .Object@x <- x;
            .Object@v <- v;
            .Object@a <- a;
            
            return(.Object) # Returns object to be used
          })
