interface chan;
  logic [7:0] data;
  logic vld;
  modport src (output data, output vld);
  modport snk (input data, input vld);
endinterface
module sink (interface port_a, input logic clk, output logic [7:0] q);
  always_ff @(posedge clk) if (port_a.vld) q <= port_a.data;
endmodule
module drv (interface port_d, input logic [7:0] v);
  assign port_d.data = v;
  assign port_d.vld = 1'b1;
endmodule
module top (input logic clk, input logic [7:0] v, output logic [7:0] q);
  chan c0 ();
  drv d (.port_d(c0), .v(v));
  sink s (.port_a(c0), .clk(clk), .q(q));
endmodule
