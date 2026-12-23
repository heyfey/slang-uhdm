package pm;
  typedef struct packed { logic [3:0] tag; logic ok; } msg_t;
endpackage
interface lnk (input logic clk);
  pm::msg_t box [0:1];
  modport rd (input box);
endinterface
module sink (lnk.rd r, output logic o);
  assign o = r.box[0].ok;
endmodule
module top (input logic clk, output logic o0, o1);
  lnk l0 (.clk(clk));
  lnk l1 (.clk(clk));
  sink s1 (.r(l1), .o(o1));
  assign o0 = l0.box[1].ok;
endmodule
