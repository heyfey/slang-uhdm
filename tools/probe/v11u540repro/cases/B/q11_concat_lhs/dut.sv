module inner #(parameter type T = logic) (input T d, output T q, output logic [7:0] w);
  logic [3:0] a, b;
  assign q = d;
  assign {a, b} = $bits(T);
  assign w = {a, b};
endmodule
module dut(input logic [31:0] d, output logic [31:0] q, output logic [7:0] w);
  inner #(logic [31:0]) i1 (.d(d), .q(q), .w(w));
endmodule
