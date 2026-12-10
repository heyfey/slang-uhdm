module top(input logic s, output logic [2:0] o);
  enum logic [2:0] {RA, RB = 3'd5, RC} [1:0] rv;
  assign rv = '0;
  assign o = s ? RB : RC;
endmodule
