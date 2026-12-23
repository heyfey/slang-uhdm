module top (output logic [31:0] q);
  localparam real P = 3.0;
  real r;
  assign r = P;
  assign q = 0;
endmodule
