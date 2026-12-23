interface lnk (input logic clk);
  typedef struct packed { logic [3:0] tag; logic ok; } msg_t;
  msg_t box [0:1];
  logic [3:0] w;
  modport rd (input box, output w);
endinterface
module sink (lnk.rd r, output logic o);
  assign r.w = 4'd3;
  assign o = r.box[0].ok;
endmodule
module top (input logic clk, output logic o0, o1, o2);
  lnk l0 (.clk(clk));
  lnk l1 (.clk(clk));
  lnk l2 (.clk(clk));
  sink s2 (.r(l2), .o(o2));
  sink s0 (.r(l0), .o(o0));
  sink s1 (.r(l1), .o(o1));
endmodule
