module inner #(parameter int N = 1, parameter type T = logic) (input T d, output T q, output logic [7:0] n);
  assign q = d;
  assign n = N;
endmodule
module dut(input logic [3:0] d, output logic [3:0] q, output logic [7:0] n);
  inner #(5, logic [3:0]) i1 (.d(d), .q(q), .n(n));
endmodule
