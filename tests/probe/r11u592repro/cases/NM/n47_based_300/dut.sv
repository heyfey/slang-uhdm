module top (output logic [31:0] q);
  localparam logic [63:0] P = 64'd300;
  wire [7:0] n = P;
  assign q = n;
endmodule
