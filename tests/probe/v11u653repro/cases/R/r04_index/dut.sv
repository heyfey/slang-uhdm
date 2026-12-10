module top(output logic o);
  enum logic [2:0] {RA, RB = 3'd5, RC} [1:0] rv;
  logic [7:0] tbl;
  assign rv = '0;
  assign tbl = 8'hA5;
  assign o = tbl[RB];
endmodule
