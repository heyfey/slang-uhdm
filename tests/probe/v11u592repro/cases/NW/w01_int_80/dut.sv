module top (output logic [31:0] q);
  localparam int P = 300;
  wire [79:0] n = P;
  assign q = n[7:0];
endmodule
