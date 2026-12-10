module top(output logic [7:0] o);
  enum logic [7:0] {BB = 8'b1010_1010, BC} bv;
  assign bv = BB;
  assign o = bv;
endmodule
