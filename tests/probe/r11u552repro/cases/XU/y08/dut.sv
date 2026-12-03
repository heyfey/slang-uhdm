parameter int unsigned B = 2;
parameter int unsigned A = B;
module m(output logic [31:0] o);
  localparam int unsigned M = A;
  assign o = 32'd0;
endmodule
module top(output logic [31:0] o);
  m u(.o(o));
endmodule
