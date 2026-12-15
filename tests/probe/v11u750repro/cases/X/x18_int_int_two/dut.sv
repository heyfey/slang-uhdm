package pk;
  parameter int N = 12;
  parameter int Z = 5;
endpackage
module m (input logic [31:0] a, output logic [31:0] y);
  import pk::*;
  localparam int N = pk::N;
  assign y = a + N;
endmodule
module top (input logic [31:0] a, output logic [31:0] y, output logic [31:0] y2);
  m u (.a(a), .y(y));
  m u2 (.a(a), .y(y2));
endmodule
