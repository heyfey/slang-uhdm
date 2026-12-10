module top(output logic [31:0] o);
  enum logic [31:0] {T0 = 32'hFFFF_FFF0, T1} tv;
  assign tv = T1;
  assign o = tv;
endmodule
