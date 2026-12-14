interface lnk (input logic clk);
  typedef struct packed { logic [3:0] tag; logic ok; } msg_t;
  msg_t [1:0] box [0:2];
endinterface
module top (input logic clk, output logic o);
  lnk l0 (.clk(clk));
  assign o = l0.box[0][1].ok;
endmodule
