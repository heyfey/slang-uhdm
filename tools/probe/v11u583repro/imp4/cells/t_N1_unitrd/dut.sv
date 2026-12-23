package p;
  typedef struct packed { int a; int b; } cfg_t;
  typedef struct packed { cfg_t i; int k; } outer_t;
  localparam outer_t O = '{i: '{a: 1, b: 2}, k: 3};
  localparam cfg_t C = '{a: 5, b: O.k};
endpackage
localparam p::cfg_t CU = '{a: 5, b: p::O.k};
module top; int x; initial x = CU.a; endmodule
