package pk;
  typedef logic [127:0] k_t;
  parameter logic [127:0] K = 128'h14e8cecae3040d5e12286bb3cc113298;
endpackage
module m import pk::*; #(
  parameter logic [127:0] P = K
) (output logic [127:0] o);
  assign o = '0;
endmodule
module top(output logic [127:0] o, output logic [127:0] o2);
  m u(.o(o));
  m #(.P(128'h5)) u2(.o(o2));
endmodule
