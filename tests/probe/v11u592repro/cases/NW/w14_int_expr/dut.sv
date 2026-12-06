module top (output logic [31:0] q);
  localparam int P = 300;
  wire [7:0] n = P+0;
  assign q = n;
endmodule
