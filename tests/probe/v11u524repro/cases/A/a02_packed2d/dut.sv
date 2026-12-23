module inner #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module dut(input logic [3:0][1:0] d, output logic [3:0][1:0] q);
  inner #(logic [3:0][1:0]) u_in (.d(d), .q(q));
endmodule
