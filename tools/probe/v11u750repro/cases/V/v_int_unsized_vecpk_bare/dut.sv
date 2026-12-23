package pk;
  parameter logic [3:0] N = 10;
endpackage
module m import pk::*; (input logic [31:0] a, output logic [31:0] y);
  localparam int N = pk::N;
  assign y = N;
endmodule
module top (input logic [31:0] a, output logic [31:0] y);
  m u (.a(a), .y(y));
endmodule
