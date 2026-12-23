interface chan;
  logic [7:0] data;
  logic vld;
  modport src (output data, output vld);
  modport snk (input data, input vld);
endinterface
module sink (interface port_a, input logic clk, output logic [7:0] q);
  always_ff @(posedge clk) if (port_a.vld) q <= port_a.data;
endmodule
module top (input logic clk, output logic [7:0] q);
  chan c0 ();
endmodule
bind top sink s (.port_a(c0), .clk(clk), .q(q));
