module top (output logic [31:0] q);
  struct { shortreal r; int b; } s = '{1.5, 2};
  assign q = 0;
endmodule
