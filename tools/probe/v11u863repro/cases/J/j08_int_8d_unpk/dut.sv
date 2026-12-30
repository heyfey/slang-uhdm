module top (input logic [3:0] a, output logic [3:0] o);
  parameter int R = 8'd3;
  logic [3:0] m [R:0];
  assign m[0] = a;
  assign o = m[0];
endmodule
