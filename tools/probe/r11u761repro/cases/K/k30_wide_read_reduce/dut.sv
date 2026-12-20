package pk;
  parameter int unsigned W = 128;
  parameter logic [W-1:0] K =
      128'h14e8cecae3040d5e12286bb3cc113298;
endpackage
module m import pk::*; #(
  parameter logic [W-1:0] P = K
) (input logic a, output logic o);
  logic u = a & (|P);
  assign o = u;
endmodule
module top(input logic a, output logic o);
  m u(.a(a), .o(o));
endmodule
