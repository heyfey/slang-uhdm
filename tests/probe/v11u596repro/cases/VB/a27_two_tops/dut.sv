interface chan;
  logic [7:0] data;
  logic vld;
  modport src (output data, output vld);
  modport snk (input data, input vld);
endinterface
module sink (interface port_a, input logic clk, output logic [7:0] q);
  always_ff @(posedge clk) if (port_a.vld) q <= port_a.data;
endmodule
module wrap (input logic clk, output logic [7:0] q);
  chan c0 ();
  sink s (.port_a(c0), .clk(clk), .q(q));
endmodule
module topa (input logic clk, output logic [7:0] q);
  wrap w (.clk(clk), .q(q));
endmodule
module topb (input logic clk, output logic [7:0] q);
  wrap w (.clk(clk), .q(q));
endmodule
