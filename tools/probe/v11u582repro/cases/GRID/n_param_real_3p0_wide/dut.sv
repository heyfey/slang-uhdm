module top (output logic [63:0] q);
  localparam real P = 3.0;
  wire [63:0] n = P;
  assign q = n;
endmodule
