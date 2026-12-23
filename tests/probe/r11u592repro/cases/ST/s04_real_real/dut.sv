module top (output logic [31:0] q);
  struct { real r; real b; } s = '{1.5, 2};
  assign q = 0;
endmodule
