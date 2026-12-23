module inner #(parameter int N = 1) (input logic [31:0] d, output logic [7:0] w);
  parameter type T = logic [N-1:0];
  assign w = $bits(T);
endmodule
module dut(input logic [31:0] d, output logic [7:0] w);
  inner #(.N(12)) i1 (.d(d), .w(w));
endmodule
