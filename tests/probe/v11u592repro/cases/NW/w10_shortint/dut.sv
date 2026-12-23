module top (output logic [31:0] q);
  localparam shortint P = 300;
  wire [7:0] n = P;
  assign q = n[7:0];
endmodule
