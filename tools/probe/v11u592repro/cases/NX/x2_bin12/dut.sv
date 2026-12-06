module top (output logic [31:0] q);
  localparam logic [11:0] P = 12'b000100101100;
  wire [7:0] n = P;
  assign q = n;
endmodule
