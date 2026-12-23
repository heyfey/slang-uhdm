module top (output logic [31:0] q);
  localparam real P = 1.0e10;
  wire [7:0] n = P;
  assign q = n;
endmodule
