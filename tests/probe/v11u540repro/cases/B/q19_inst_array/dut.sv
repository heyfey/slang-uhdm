module inner #(parameter type T = logic) (input T d, output T q, output logic [7:0] w);
  assign q = d;
  assign w = $bits(T);
endmodule
module dut(input logic [31:0] d, output logic [31:0] q [2], output logic [7:0] w [2]);
  inner #(logic [31:0]) i1 [1:0] (.d(d), .q(q), .w(w));
endmodule
