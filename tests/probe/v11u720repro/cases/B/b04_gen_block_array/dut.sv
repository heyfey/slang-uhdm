interface lnk #(parameter bit EN = 1) (input logic clk);
  typedef struct packed { logic [3:0] tag; logic ok; } msg_t;
  msg_t box [0:2];
  if (EN) begin : g
    msg_t inner [4];
  end
endinterface
module top (input logic clk, output logic o);
  lnk l0 (.clk(clk));
  assign o = clk;
endmodule
