module top(input logic clk, input logic [7:0] i, input logic [1:0] s, output logic [7:0] o);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  s_t st;
  assign st = '{a: $bits(4'h1), b: 4'h0};
  assign o = st;
endmodule
