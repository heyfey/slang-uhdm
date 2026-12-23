module inner #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module dut #(parameter int N = 6) (input logic [N-1:0] d, output logic [N-1:0] q);
  inner #(logic [N-1:0]) u_in (.d(d), .q(q));
endmodule
