module sub(output logic o);
  enum logic [2:0] {RA, RB = 3'd5, RC} [1:0] rv;
  assign rv[0] = RB;
  assign rv[1] = RA;
  assign o = (rv[0] == RC);
endmodule
module top(output logic a, output logic b);
  sub u1(.o(a));
  sub u2(.o(b));
endmodule
