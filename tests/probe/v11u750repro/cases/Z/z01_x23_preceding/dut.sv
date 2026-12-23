package pk;
  parameter int A0 = 1;
  parameter logic [3:0] N = 4'hA;
  parameter int Z = 5;
endpackage
module m import pk::*; (input logic [31:0] a, output logic [31:0] y);
  localparam logic [3:0] N = pk::N;
  assign y = a + N;
endmodule
module top (input logic [31:0] a, output logic [31:0] y);
  m u (.a(a), .y(y));
endmodule
