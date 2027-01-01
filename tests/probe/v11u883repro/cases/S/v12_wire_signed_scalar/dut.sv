module t(input logic [7:0] a, output logic [7:0] y);
  wire signed [7:0] w;
  assign w = a;
  assign y = w;
endmodule
