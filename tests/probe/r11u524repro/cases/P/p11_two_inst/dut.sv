module inner #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module dut(input logic [31:0] d, output logic [31:0] q1, output logic [31:0] q2, output logic q3);
  inner #(logic [31:0]) i1 (.d(d), .q(q1));
  inner #(.T(logic [31:0])) i2 (.d(d), .q(q2));
  inner i3 (.d(d[0]), .q(q3));
endmodule
