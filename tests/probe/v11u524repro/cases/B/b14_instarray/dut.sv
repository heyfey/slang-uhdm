module inner #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module dut(input logic [3:0] d [2], output logic [3:0] q [2]);
  inner #(logic [3:0]) u_in [1:0] (.d(d), .q(q));
endmodule
