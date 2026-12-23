interface lnk (input logic clk);
  typedef struct packed { logic [3:0] tag; logic ok; } msg_t;
  msg_t box [0:2];
  msg_t solo;
  assign solo = box[1];
endinterface
module top (input logic clk, output logic o);
  lnk l0 (.clk(clk));
  assign o = l0.solo.ok;
endmodule
