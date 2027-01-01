module t(input logic [7:0] a, output logic [7:0] y);
  wire signed [7:0] w [4];
  assign w[0] = a;
  assign y = w[0];
endmodule
