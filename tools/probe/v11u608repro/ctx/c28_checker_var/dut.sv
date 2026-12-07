checker chk(logic clk);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t a_t;
  a_t [1:0] v;
  assign v = 16'h1234;
endchecker
module top(input logic clk);
  chk ck(clk);
endmodule
