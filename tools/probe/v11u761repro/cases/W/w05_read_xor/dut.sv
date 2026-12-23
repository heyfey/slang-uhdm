package pk;
  typedef logic [127:0] k_t;
  parameter logic [127:0] K = 128'h14e8cecae3040d5e12286bb3cc113298;
endpackage
module m import pk::*; #(
  parameter logic [127:0] P = K
) (output logic [127:0] o);
  assign o = P ^ 128'h1;
endmodule
module top(output logic [127:0] o);
  m u(.o(o));
endmodule
