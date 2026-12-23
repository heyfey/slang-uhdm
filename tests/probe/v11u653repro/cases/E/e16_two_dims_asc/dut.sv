module top(output logic [11:0] o);
  enum logic [1:0] {DM0, DM1} [0:1][0:2] dv;
  assign dv = '0;
  assign o = dv;
endmodule
