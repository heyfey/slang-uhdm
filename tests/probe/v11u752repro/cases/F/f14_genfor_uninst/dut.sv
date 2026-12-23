module sub(output logic [3:0] o); assign o = '0; endmodule
module top #(parameter int N = 0)(output logic [3:0] o [2]);
  for (genvar i = 0; i < N; i++) begin : g sub u(.o(o[i])); end
endmodule
