module m(output logic [31:0] o);
  localparam int unsigned A = 2;
  localparam int unsigned M = A;
  assign o = M;
endmodule
module top(output logic [31:0] o);
  m u(.o(o));
endmodule
