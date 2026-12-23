package pk;
  parameter logic [3:0] Mask = 4'hA;
  parameter int Z = 5;
endpackage
module m import pk::*; (input logic [31:0] a, output logic [31:0] y);
  localparam logic [3:0] Mask = pk::Mask;
  assign y = a + Mask;
endmodule
module top (input logic [31:0] a, output logic [31:0] y);
  m u (.a(a), .y(y));
endmodule
