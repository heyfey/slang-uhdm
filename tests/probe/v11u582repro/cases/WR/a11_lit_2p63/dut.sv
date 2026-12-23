module top (output logic [31:0] q);
  localparam real P = 9223372036854775808.0;
  assign q = P;
endmodule
