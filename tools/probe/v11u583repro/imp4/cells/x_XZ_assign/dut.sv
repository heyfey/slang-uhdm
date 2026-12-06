package p;
  typedef struct packed { int a; int b; } cfg_t;
  typedef struct packed { logic [31:0] i; int j; int k; } flat_t;
  localparam flat_t O = '{i: 32'hxxxx_0000, j: 2, k: 3};
  localparam cfg_t C = '{a: 5, b: O.k};
endpackage
module top (output int o); import p::*; assign o = C.b; endmodule
