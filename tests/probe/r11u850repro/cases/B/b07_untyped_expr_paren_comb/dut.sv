// § castParenParamDeclTs850 pair of b05: an untyped localparam with a computed value keeps the full name
module dut #(parameter int N = 8) (input logic [3:0] a, output logic [7:0] y);
  localparam W = N + 0;
  always_comb y = (W)'(a);
endmodule
