module top (output logic [31:0] q);
  localparam longint P = 10000000000;
  wire [7:0] n = P;
  assign q = n;
endmodule
