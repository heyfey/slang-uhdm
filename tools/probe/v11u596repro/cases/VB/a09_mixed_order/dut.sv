interface chan;
  logic [7:0] data;
  logic vld;
  modport src (output data, output vld);
  modport snk (input data, input vld);
endinterface
interface ctl; logic go; endinterface
module mix (input logic clk, ctl tc, interface g1, output logic [7:0] q, interface g2);
  always_ff @(posedge clk) if (tc.go) q <= g1.data + g2.data;
endmodule
module top (input logic clk, output logic [7:0] q);
  chan c0 ();
  chan c1 ();
  ctl k ();
  mix x (.clk(clk), .tc(k), .g1(c0), .q(q), .g2(c1));
endmodule
