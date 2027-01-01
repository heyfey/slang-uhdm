module t(input logic [7:0] a, output logic [7:0] y);
  logic signed [3:0] m [2][3];
  assign y = m[0][0];
endmodule
