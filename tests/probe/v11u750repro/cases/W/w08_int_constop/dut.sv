package pk;
  parameter int N = 10;
endpackage
module m import pk::*; (input logic [31:0] a, output logic [31:0] y, output logic [3:0] y4);
  localparam int N = pk::N;
  assign y = 1 + N;
  assign y4 = a[3:0];
endmodule
module top (input logic [31:0] a, output logic [31:0] y, output logic [3:0] y4);
  m u (.a(a), .y(y), .y4(y4));
endmodule
