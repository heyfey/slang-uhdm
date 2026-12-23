interface chan;
  logic [7:0] data;
  logic vld;
  modport src (output data, output vld);
  modport snk (input data, input vld);
endinterface
module sink (interface port_a, input logic clk, output logic [7:0] q);
  always_ff @(posedge clk) if (port_a.vld) q <= port_a.data;
endmodule
module wrap #(parameter int P = 0) (input logic clk, output logic [7:0] q);
  chan c0 ();
  assign c0.data = P;
  sink s (.port_a(c0), .clk(clk), .q(q));
endmodule
module top (input logic clk, output logic [7:0] q, output logic [7:0] r);
  wrap #(.P(1)) w1 (.clk(clk), .q(q));
  wrap #(.P(2)) w2 (.clk(clk), .q(r));
endmodule
