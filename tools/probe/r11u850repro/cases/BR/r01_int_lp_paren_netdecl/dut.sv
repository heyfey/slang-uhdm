// § castParenParamDeclTs850 abstention (residue): a net declaration's initializer; golden mints a fresh integer_typespec
module dut #(parameter int N = 8) (input logic [3:0] a, output logic [7:0] y);
  localparam int W = N + 0;
  wire [7:0] w = (W)'(a);
  assign y = w;
endmodule
