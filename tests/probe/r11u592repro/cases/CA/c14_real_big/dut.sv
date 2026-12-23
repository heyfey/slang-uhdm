module top (output logic [31:0] q);
  real a;
  assign a = 64'hFFFF_FFFF_FFFF;
  assign q = 0;
endmodule
