module top (output logic [31:0] q);
  localparam real A = 3.0;
  localparam real P = A;
  assign q = P;
endmodule
