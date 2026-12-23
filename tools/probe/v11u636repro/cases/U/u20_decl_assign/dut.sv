parameter int UP = 5;
module top(input logic [7:0] a, output logic [7:0] o);
  wire [7:0] w = UP;
  assign o = w;
endmodule
