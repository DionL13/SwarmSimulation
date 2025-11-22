## Defining class containing position, velocity and acceleration of each agent 

# Class attributes (stored for each object)
  # x         : 3-dimensional position vector
  # v       ` : 3-dimensional velocity vector 
  # a         : 3-dimensional acceleration vector

# ----------------------------------------------------------------------------

# Defining State as a class containing state attributes for each agent
State <- setClass("State", slots = c(x = "matrix", 
                                     v = "matrix", 
                                     a = "matrix"));

# ----------------------------------------------------------------------------

## Methods


  # Initialize 
    # Defining initialize method, where new() initializes new State object as .Object, 
    # then calls initialize() with the function associated with the State class (i.e. its
    # method). An instance of the class is the entire system stored in a matrix
    # with the rows as the vector as the values for each agent in 3d space.

setMethod("initialize", "State", 
          function(.Object,n, x = matrix(runif(3*n),nrow=n,ncol=3), 
                              v = matrix(runif(3*n),nrow=n,ncol=3), 
                              a = matrix(runif(3*n),nrow=n,ncol=3)){
            .Object@x <- x;
            .Object@v <- v;
            .Object@a <- a;
            
            .Object # Returns object to be used
          })





