module inner #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module dut(input logic [1:0] d, output logic [1:0] q);
  inner #(enum logic [1:0] {A, B, C}) u_in (.d(d), .q(q));
endmodule
