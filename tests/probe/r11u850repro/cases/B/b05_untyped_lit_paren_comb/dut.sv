// § castParenParamDeclTs850: in a process the untyped literal localparam's reference has no full name either
module dut #(parameter int N = 8) (input logic [3:0] a, output logic [7:0] y);
  localparam W = 8;
  always_comb y = (W)'(a);
endmodule
