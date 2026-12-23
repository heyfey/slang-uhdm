module inner #(parameter type T = logic) (input logic [31:0] d, output logic [31:0] q, output logic [7:0] w);
  T r;
  assign r = d;
  assign q = r;
  assign w = $bits(T);
endmodule
module dut(input logic [31:0] d, output logic [31:0] q, output logic [7:0] w);
  inner #(logic [15:0]) i1 (.d(d), .q(q), .w(w));
endmodule
