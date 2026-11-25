module inner #(parameter type T = logic, parameter type U = logic [1:0]) (input T d, output logic [7:0] w, v);
  assign w = $bits(T);
  assign v = $bits(U);
endmodule
module dut(input logic [31:0] d, output logic [7:0] w, v);
  inner #(logic [31:0], logic [6:0]) i1 (.d(d), .w(w), .v(v));
endmodule
