module inner #(parameter type T = logic) (input T d, output logic [7:0] w);
  T x;
  assign x = d;
  assign w = $bits(x);
endmodule
module dut(input logic [31:0] d, output logic [7:0] w);
  inner #(logic [31:0]) i1 (.d(d), .w(w));
endmodule
