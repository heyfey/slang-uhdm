package pk;
  parameter int N = 12;
  parameter logic [7:0] K = 7;
endpackage
package q;
  parameter shortint L = 9;
endpackage
module m (input logic [31:0] a, output logic [31:0] y);
  import pk::*;
  localparam int N = pk::N + 1;
  assign y = a + N;
endmodule
module top (input logic [31:0] a, output logic [31:0] y);
  m u (.a(a), .y(y));
endmodule
