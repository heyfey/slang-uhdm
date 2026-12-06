package p;
  typedef struct packed { int a; int b; } cfg_t;
  typedef struct packed { int k; cfg_t i; } outer_t;
  localparam outer_t O = '{k: 3, i: '{a: 1, b: 2}};
  localparam cfg_t C = '{a: 5, b: O.k};
endpackage
interface ifc; import p::*; int x; initial x = C.b; endinterface
module top; ifc u(); endmodule
