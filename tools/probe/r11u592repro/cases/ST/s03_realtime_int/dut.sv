module top (output logic [31:0] q);
  struct { realtime r; int b; } s = '{1.5, 2};
  assign q = 0;
endmodule
