module inner #(parameter type T = logic, parameter int W = $bits(T)) (input T d, output logic [W-1:0] q);
  assign q = d;
endmodule
module dut(input logic [5:0] d, output logic [5:0] q);
  inner #(logic [5:0]) u_in (.d(d), .q(q));
endmodule
