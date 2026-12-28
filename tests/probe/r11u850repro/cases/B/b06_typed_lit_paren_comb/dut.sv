// § castParenParamDeclTs850 pair of b05: a typed localparam keeps the full name
module dut #(parameter int N = 8) (input logic [3:0] a, output logic [7:0] y);
  localparam int W = 8;
  always_comb y = (W)'(a);
endmodule
