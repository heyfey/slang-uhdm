package p;
  typedef struct packed { int a; int b; } cfg_t;
  typedef enum int { RED, GRN } col_e;
  typedef struct packed { col_e i; int j; int k; } flat_t;
  localparam flat_t O = '{i: GRN, j: 2, k: 3};
  localparam cfg_t C = '{a: 5, b: O.k};
endpackage
module top; import p::*; int x; initial x = C.a; endmodule
