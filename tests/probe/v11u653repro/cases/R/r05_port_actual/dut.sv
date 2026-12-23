module sub(input logic [2:0] i, output logic [2:0] q);
  assign q = i;
endmodule
module top(output logic [2:0] q);
  enum logic [2:0] {RA, RB = 3'd5, RC} [1:0] rv;
  assign rv = '0;
  sub u(.i(RB), .q(q));
endmodule
