module top(output logic o);
  enum logic {M0 = 1'B0, M1 = 1'B1} mv;
  assign mv = M0;
  assign o = mv;
endmodule
