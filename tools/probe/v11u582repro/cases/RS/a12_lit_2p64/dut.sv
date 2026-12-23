module top (output logic [31:0] q);
  localparam real P = 18446744073709551616.0;
  assign q = P;
endmodule
