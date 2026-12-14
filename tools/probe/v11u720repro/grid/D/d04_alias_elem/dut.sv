interface lnk (input logic clk);
  typedef struct packed { logic [3:0] tag; logic ok; } msg_t;
  typedef msg_t alias_t;
  alias_t box [0:1];
endinterface
module top (input logic clk, output logic o0, o1);
  lnk l0 (.clk(clk));
  lnk l1 (.clk(clk));
  assign o0 = clk;
  assign o1 = clk;
endmodule
