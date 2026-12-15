package pk;
  parameter int N = 12;
endpackage
module m (input logic [31:0] a, output logic [31:0] y);
  localparam int M = pk::N + 1;
  assign y = a + M;
endmodule
module top (input logic [31:0] a, output logic [31:0] y);
  m u (.a(a), .y(y));
endmodule
