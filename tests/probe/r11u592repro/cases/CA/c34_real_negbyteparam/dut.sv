module top (output logic [31:0] q);
  localparam byte P = -3;
  real a;
  assign a = P;
  assign q = 0;
endmodule
