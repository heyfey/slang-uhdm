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
  localparam logic [31:0] P = 3;
  wire [31:0] w = P;
endmodule
