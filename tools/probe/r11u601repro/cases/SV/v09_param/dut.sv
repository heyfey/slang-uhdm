module top (output logic [31:0] q);
  localparam int P = 2;
  struct { int a; int b; int c; } s = '{1, P, 3};
  assign q = 0;
endmodule
