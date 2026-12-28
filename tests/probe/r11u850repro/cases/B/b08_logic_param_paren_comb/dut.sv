// § castParenParamDeclTs850: a logic-typed parameter width in a process reuses its logic_typespec
module dut #(parameter logic [3:0] W = 8) (input logic [3:0] a, output logic [7:0] y);
  always_comb y = (W)'(a);
endmodule
