module inner #(parameter type T = logic) (input T d, output T q, output logic [7:0] w);
  assign q = d;
  wire [7:0] w2 = $bits(T);
  assign w = w2;
endmodule
module dut(input logic [31:0] d, output logic [31:0] q, output logic [7:0] w);
  inner #(logic [31:0]) i1 (.d(d), .q(q), .w(w));
endmodule
