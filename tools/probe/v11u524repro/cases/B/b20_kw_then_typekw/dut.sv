module inner #(parameter type T = logic, type U = logic) (input T d, output U q);
  assign q = d;
endmodule
module dut(input logic [3:0] d, output logic [3:0] q);
  inner #(logic [3:0], logic [3:0]) u_in (.d(d), .q(q));
endmodule
