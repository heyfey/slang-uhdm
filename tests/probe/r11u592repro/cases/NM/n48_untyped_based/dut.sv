module top (output logic [31:0] q);
  localparam P = 'd300;
  wire [7:0] n = P;
  assign q = n;
endmodule
