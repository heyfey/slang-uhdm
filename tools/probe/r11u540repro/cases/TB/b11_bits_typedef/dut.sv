module inner #(parameter int N = 4) (input logic [7:0] d, output logic [7:0] w);
  typedef logic [N-1:0] t_t;
  assign w = $bits(t_t);
endmodule
module dut(input logic [7:0] d, output logic [7:0] w);
  inner #(5) i1 (.d(d), .w(w));
endmodule
