package pk;
  parameter logic signed [3:0] N = 4'sh5;
endpackage
module m import pk::*; (input logic [31:0] a, output logic [31:0] y);
  localparam logic signed [3:0] N = pk::N;
  assign y = N;
endmodule
module top (input logic [31:0] a, output logic [31:0] y);
  m u (.a(a), .y(y));
endmodule
