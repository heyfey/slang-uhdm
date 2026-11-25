typedef logic [15:0] h_t;
module inner #(parameter type T = logic) (input T d, output T q, output logic [7:0] w);
  assign q = d;
  assign w = $bits(T);
endmodule
module dut(input logic [15:0] d, output logic [15:0] q, output logic [7:0] w);
  inner #(h_t) i1 (.d(d), .q(q), .w(w));
endmodule
