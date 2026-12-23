module inner #(parameter type T = logic, parameter int N = 1) (input T d, output T q, output logic [7:0] n);
  assign q = d;
  assign n = N;
endmodule
module dut(input logic [3:0] d, output logic [3:0] q, output logic [7:0] n);
  inner #(logic [3:0], 6) i1 (.d(d), .q(q), .n(n));
endmodule
