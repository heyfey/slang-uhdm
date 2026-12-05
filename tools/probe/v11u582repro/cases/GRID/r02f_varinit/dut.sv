module top (output logic [31:0] q);
  localparam real P = 3.5;
  logic [7:0] n = P;
  assign q = n;
endmodule
