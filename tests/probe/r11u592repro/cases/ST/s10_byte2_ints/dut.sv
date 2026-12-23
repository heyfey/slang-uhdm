module top (output logic [31:0] q);
  struct { byte a; byte b; } s = '{1, 2};
  assign q = 0;
endmodule
