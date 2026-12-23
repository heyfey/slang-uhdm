package pk;
  parameter logic [3:0] N = 4'hA;
endpackage
module m import pk::*; (input logic [31:0] a, output logic [31:0] y);
  localparam  N = pk::N;
  assign y = N[0] ? a : 0;
endmodule
module top (input logic [31:0] a, output logic [31:0] y);
  m u (.a(a), .y(y));
endmodule
