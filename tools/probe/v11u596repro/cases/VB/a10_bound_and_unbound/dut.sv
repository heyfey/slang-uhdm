interface chan;
  logic [7:0] data;
  logic vld;
  modport src (output data, output vld);
  modport snk (input data, input vld);
endinterface
module sink (interface port_a, input logic clk, output logic [7:0] q);
  always_ff @(posedge clk) if (port_a.vld) q <= port_a.data;
endmodule
module top (input logic clk, output logic [7:0] q, output logic [7:0] r);
  chan c0 ();
  chan ca [2] ();
  sink s1 (.port_a(c0), .clk(clk), .q(q));
  sink s2 (.port_a(ca[1]), .clk(clk), .q(r));
endmodule
