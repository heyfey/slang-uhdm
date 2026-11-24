module inner #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module dut(input logic [3:0] d, output logic [3:0] q, output logic [3:0] r);
  inner #(logic [3:0]) u_a (.d(d), .q(q)), u_b (.d(d), .q(r));
endmodule
