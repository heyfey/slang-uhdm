module inner #(parameter type T = logic) (input T d, output T q, output logic [7:0] w);
  assign q = d;
  assign w = $bits(T) + 1;
endmodule
module dut(input logic [31:0] d, output logic [31:0] q, output logic [7:0] w);
  inner #(logic [31:0]) i1 (.d(d), .q(q), .w(w));
endmodule
