package p;
  typedef struct packed { logic [31:0] a; } s_t;
  parameter s_t P = '{a: '0};
endpackage
module child #(parameter logic [31:0] R = '0) ();
endmodule
module top;
  import p::*;
  child c ();
  logic clk;
  typedef logic [P.a+1:0] t_t;
  wire [7:0] w;
  assign w = t_t'(0);
endmodule
