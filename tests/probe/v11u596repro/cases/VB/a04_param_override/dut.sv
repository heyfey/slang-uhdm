interface pchan #(parameter int W = 4);
  logic [W-1:0] data;
  logic vld;
endinterface
module sink (interface port_a, input logic clk, output logic q);
  always_ff @(posedge clk) q <= port_a.vld;
endmodule
module top (input logic clk, output logic q);
  pchan #(.W(8)) c0 ();
  sink s (.port_a(c0), .clk(clk), .q(q));
endmodule
