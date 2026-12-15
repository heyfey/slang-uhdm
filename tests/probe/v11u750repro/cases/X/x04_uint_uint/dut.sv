package pk;
  parameter int unsigned N = 12;
  parameter int Z = 5;
endpackage
module m (input logic [31:0] a, output logic [31:0] y);
  import pk::*;
  localparam int unsigned N = pk::N;
  assign y = a + N;
endmodule
module top (input logic [31:0] a, output logic [31:0] y);
  m u (.a(a), .y(y));
endmodule
