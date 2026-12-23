module top (output logic [31:0] q);
  localparam real P = 3.0;
  assign q = int'(P);
endmodule
