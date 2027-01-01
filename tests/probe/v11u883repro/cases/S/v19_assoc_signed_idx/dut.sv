module t(input logic [7:0] a, output logic [7:0] y);
  logic signed [7:0] m [int];
  initial m[1] = a;
  assign y = m[1];
endmodule
