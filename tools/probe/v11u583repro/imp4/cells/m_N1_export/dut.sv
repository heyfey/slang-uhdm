package p;
  typedef struct packed { int a; int b; } cfg_t;
  typedef struct packed { cfg_t i; int k; } outer_t;
  localparam outer_t O = '{i: '{a: 1, b: 2}, k: 3};
  localparam cfg_t C = '{a: 5, b: O.k};
endpackage
package q; import p::*; export p::*; localparam int Q = C.b; endpackage
module top; import q::*; int x; initial x = C.b + Q; endmodule
