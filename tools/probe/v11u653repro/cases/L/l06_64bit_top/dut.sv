module top(output logic [63:0] o);
  enum logic [63:0] {G0 = 64'hFFFF_FFFF_FFFF_FFF0, G1} gv;
  assign gv = G0;
  assign o = gv;
endmodule
