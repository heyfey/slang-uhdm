package pk;
  localparam int R = 3;
endpackage
module top(input logic [3:0] a, output logic [3:0] o);
  logic [3:0] m [pk::R:0];
  assign m[0] = a;
  assign o = m[0];
endmodule
