module top (output logic [31:0] q);
  localparam real P = 3.5;
  assign q = int'(P);
endmodule
