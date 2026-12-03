parameter int unsigned B = 2;
parameter int unsigned A = B;
module m(output logic [31:0] o);
  localparam int unsigned M = A;
  assign o = M;
endmodule
module top(output logic [31:0] o);
  m u(.o(o));
endmodule
