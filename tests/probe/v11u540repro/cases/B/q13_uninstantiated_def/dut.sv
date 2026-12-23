module inner #(parameter type T = logic) (input T d, output logic [7:0] w);
  assign w = $bits(T);
endmodule
module dut(input logic [31:0] d, output logic [7:0] w);
  inner #(logic [31:0]) i1 (.d(d), .w(w));
  inner #(logic [5:0]) i2 (.d(d[5:0]), .w());
endmodule
