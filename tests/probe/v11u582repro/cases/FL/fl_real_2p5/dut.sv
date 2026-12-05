module top (output logic [31:0] q);
  localparam real P = 2.5;
  real a;
  assign a = P;
  assign q = 0;
endmodule
