module top (output logic [31:0] q);
  localparam logic [11:0] P = {4'h1, 8'h2c};
  wire [7:0] n = P;
  assign q = n;
endmodule
