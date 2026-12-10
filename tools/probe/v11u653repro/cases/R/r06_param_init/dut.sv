module top(output logic [2:0] o);
  enum logic [2:0] {RA, RB = 3'd5, RC} [1:0] rv;
  localparam logic [2:0] LP = RB;
  assign rv = '0;
  assign o = LP;
endmodule
