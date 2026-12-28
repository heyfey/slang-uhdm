// § castParenParamDeclTs850 pair of b01: the unparenthesized width keeps the cast's own typespec
module dut #(parameter int N = 8) (input logic [3:0] a, output logic [7:0] y);
  localparam int W = N + 0;
  assign y = W'(a);
endmodule
