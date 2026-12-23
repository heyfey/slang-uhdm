package p;
  typedef struct packed { int a; int b; } cfg_t;
  typedef struct packed { cfg_t i; int k; } outer_t;
  localparam outer_t O = '{i: '{a: 1, b: 2}, k: 3};
  localparam cfg_t C = '{a: 5, b: O.k};
endpackage
interface ifc; import p::*; localparam cfg_t L = '{a: 1, b: O.k}; int x; initial x = L.a; endinterface
module top; ifc u(); endmodule
