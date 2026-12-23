// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: two included modules, the second after a timescale change in the includer)
`timescale 1ps/1fs
`include "a.svh"
`timescale 1us/1ns
`include "b.svh"
