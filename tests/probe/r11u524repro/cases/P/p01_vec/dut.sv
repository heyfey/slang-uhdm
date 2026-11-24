module inner #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module dut(input logic [31:0] d, output logic [31:0] q);
  inner #(logic [31:0]) i1 (.d(d), .q(q));
endmodule
