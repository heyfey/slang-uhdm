module inner #(parameter type T = logic) (input T d, output T q, output logic [7:0] w);
  assign q = d;
  assign w = $bits(T);
endmodule
module dut(input logic [31:0] d, output logic [31:0] q1, q2, output logic [7:0] w1, w2);
  inner #(logic [31:0]) i1 (.d(d), .q(q1), .w(w1));
  inner #(logic [31:0]) i2 (.d(d), .q(q2), .w(w2));
endmodule
