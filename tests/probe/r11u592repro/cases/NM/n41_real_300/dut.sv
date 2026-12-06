module top (output logic [31:0] q);
  localparam real P = 300.0;
  wire [7:0] n = P;
  assign q = n;
endmodule
