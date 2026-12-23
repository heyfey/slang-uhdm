module top(output logic o, output logic p);
  enum logic [2:0] {RA, RB = 3'd5, RC} [1:0] rv;
  assign rv = '0;
  assign o = (rv[0] == RB);
  assign p = (rv[1] == RB);
endmodule
