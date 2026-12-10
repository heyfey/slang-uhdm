module top(output logic [31:0] o);
  enum logic [31:0] {B0 = 'hFFFF_FFF0, B1} bv;
  assign bv = B1;
  assign o = bv;
endmodule
