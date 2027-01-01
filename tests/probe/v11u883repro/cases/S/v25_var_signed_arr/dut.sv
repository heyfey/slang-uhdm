module t(input logic [7:0] a, output logic [7:0] y);
  var logic signed [7:0] m [4];
  assign y = m[0];
endmodule
