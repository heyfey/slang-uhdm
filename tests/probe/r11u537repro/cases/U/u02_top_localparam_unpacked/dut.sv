module top (input logic [3:0] a, output logic [3:0] o);
  localparam int R = 2;
  logic [3:0] m [R:0];
  assign m[0] = a;
  assign o = m[0];
endmodule
