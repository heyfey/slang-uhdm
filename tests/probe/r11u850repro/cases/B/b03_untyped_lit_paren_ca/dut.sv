// § castParenParamDeclTs850: an untyped literal localparam; its reference has no full name
module dut #(parameter int N = 8) (input logic [3:0] a, output logic [7:0] y);
  localparam W = 8;
  assign y = (W)'(a);
endmodule
