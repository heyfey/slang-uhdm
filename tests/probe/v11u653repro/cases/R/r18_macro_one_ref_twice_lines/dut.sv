`define MM RB
module top(output logic o, output logic p);
  enum logic [2:0] {RA, RB = 3'd5, RC} [1:0] rv;
  assign rv = '0;
  assign o = (rv[0] == `MM);
  assign p = (rv[1] == `MM);
endmodule
