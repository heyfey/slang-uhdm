// § castParenParamDeclTs850 pair of b03: inside a generate block (already equal before the law)
module dut #(parameter int N = 8) (input logic [3:0] a, output logic [7:0] y);
  localparam W = 8;
  if (1) begin : g
    assign y = (W)'(a);
  end
endmodule
