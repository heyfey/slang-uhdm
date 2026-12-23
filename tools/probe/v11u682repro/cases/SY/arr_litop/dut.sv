module top(input logic [7:0] i, output logic [7:0] o);
  logic [7:0] m [64];
  assign m[0 + 1] = i;
  assign o = m[1];
endmodule
