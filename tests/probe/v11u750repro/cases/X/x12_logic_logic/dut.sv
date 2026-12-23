package pk;
  parameter logic N = 1'b1;
  parameter int Z = 5;
endpackage
module m (input logic [31:0] a, output logic [31:0] y);
  import pk::*;
  localparam logic N = pk::N;
  assign y = a + N;
endmodule
module top (input logic [31:0] a, output logic [31:0] y);
  m u (.a(a), .y(y));
endmodule
