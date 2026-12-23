package pk;
  parameter logic [127:0] K = 128'h14e8cecae3040d5e12286bb3cc113298;
endpackage
interface m import pk::*; #(
  parameter logic [127:0] P = K
) ();
endinterface
module top;
  m u();
endmodule
