package pk; typedef logic [5:0] t6; endpackage
module inner #(parameter type T = logic) (input T d, output logic [7:0] w);
  assign w = $bits(pk::t6);
endmodule
module dut(input logic [31:0] d, output logic [7:0] w);
  inner #(logic [31:0]) i1 (.d(d), .w(w));
endmodule
