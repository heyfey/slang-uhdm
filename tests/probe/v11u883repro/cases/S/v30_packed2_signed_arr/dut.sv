module t(input logic [7:0] a, output logic [7:0] y);
  logic signed [1:0][3:0] m [2];
  assign y = m[0];
endmodule
