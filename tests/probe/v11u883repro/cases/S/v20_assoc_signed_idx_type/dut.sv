module t(input logic [7:0] a, output logic [7:0] y);
  logic [7:0] m [logic signed [3:0]];
  initial m[1] = a;
  assign y = m[1];
endmodule
