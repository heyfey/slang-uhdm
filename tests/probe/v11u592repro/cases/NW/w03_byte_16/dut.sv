module top (output logic [31:0] q);
  localparam byte P = 100;
  wire [15:0] n = P;
  assign q = n[7:0];
endmodule
