package p;
  typedef struct packed { int a; int b; } cfg_t;
  typedef struct packed { logic [1:0][15:0] i; int j; int k; } flat_t;
  localparam flat_t O = '{i: '{16'd1, 16'd2}, j: 2, k: 3};
  localparam cfg_t C = '{a: 5, b: O.k};
endpackage
interface ifc; import p::*; int x; initial x = C.b; endinterface
module top; ifc u(); endmodule
