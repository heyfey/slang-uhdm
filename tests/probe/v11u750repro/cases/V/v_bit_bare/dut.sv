package pk;
  parameter bit N = 1'b1;
endpackage
module m import pk::*; (input logic [31:0] a, output logic [31:0] y);
  localparam bit N = pk::N;
  assign y = N;
endmodule
module top (input logic [31:0] a, output logic [31:0] y);
  m u (.a(a), .y(y));
endmodule
