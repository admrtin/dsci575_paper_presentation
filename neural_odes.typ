#import "@preview/diatypst:0.9.1": *
#show figure.caption: set text(size: 0.6em)
#show math.equation: set text(size: 1em)
// Title slide
#show: slides.with(
  title: "Neural Ordinary Differential Equations",
  subtitle: link("https://papers.nips.cc/paper/2018/hash/69386f6bb1dfed68692a24c8686939b9-Abstract.html")[Chen et. al, NeurIPS 2018],
  date: "DSCI 575 Paper Presentation",
  authors: "Adam Martin",
  theme: "full",
  title-color: rgb("#9d2933"),
)
//-------------------------------------------------
= Introduction
== Motivation
// REVIEW THIS SLIDE, think i made some false statements.
Deep neural networks are powerful tools for modelling complex data.

Physical models are often *continuous*.
- Neural networks almost always built from discrete data: 
  - MLPs, ResNets, RNNs, Normalizing Flows, etc.

How can we augment neural networks to transform them from discrete to continuous?

== Deep learning models
*Residual Networks (ResNets):*

*Recurrent Neural Networks (RNNs):*

*Normalizing Flow*:

//-------------------------------------------------
= Background
== Ordinary differential equations
*An _ordinary differential equation_ (ODE) is defined as:*

#align(center)[$equation(frac(d y(x), d t)= f(y(x),x))$]

- $y(x)$ is the model state given independent variable $x$
- $frac(d y(x), d x)$ is the difference between model states $y(x)$ and  $y(x+ Delta x)$  
- $f(dot)$ is the function that defines how the state will change
- Requires an initial condition $y(x_0)$ to evolve the state.

*Many choices for $f(dot)$ depending on problem type and precision requirements:*
- Fixed solvers
  - Next state depends on a constant $Delta x$. E.g., the simple Euler method: 
  #align(center)[$equation(f(y(x), x)=y(x)+ Delta x)$]
- Adaptive timestep solvers
  - Next state depends on a dynamic $Delta x$ that are a function of the error
 

== Residual networks (ResNets)
*Residual networks and similar deep learning models follow the form:*

#align(center)[$equation(bold(h_(t+1))=bold(h_(t))+f(bold(h_t), bold(theta)))$]

- *$h_(t+1)$*, *$h_t$* are the vectors of hidden states of the neural network at $t+1$ and $t$, respectively.
- *$theta$* is the model parameter vector. 

*This equation is  _eerily_ similar to our definition of an ODE.*

- What if we add more hidden layers to the network, and take much smaller steps?
~
#align(center)[$equation(frac(d bold(h(t)), d t))=f(bold(h(t)), t, bold(theta))$]
~
#align(center)[*This is an ODE!*]

//-------------------------------------------------
= Chen et. al, NeurIPS 2018

== The key idea

*_Neural Ordinary Differential Equations_ (Chen et. al, NeurIPS 2018)* are a new class of deep learning models.
#grid(
  columns: (1fr, 2fr),
  gutter: 1em,
  align(horizon)[
    *They are also called*:
    - Neural ODEs
    - NODEs

    *Goal*:
    - Enable continuous-time modelling using neural networks.

    *Solution*:
    - Hidden states of the neural network $->$ solutions to an ODE.
  ],
  figure(image("figs/trajectories.png", height: 80%))
)
== Adjoint method

== Results
//-------------------------------------------------
= Applications
== Areas
== Implementation
`torchdiffeq`, `neuromancer`
//-------------------------------------------------
= My Research
