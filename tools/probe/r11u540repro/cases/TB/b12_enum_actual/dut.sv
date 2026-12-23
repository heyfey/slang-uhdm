typedef enum logic [2:0] {A, B} e_t;
module inner #(parameter type T = logic) (output logic [7:0] w);
  assign w = $bits(T);
endmodule
module dut(output logic [7:0] w);
  inner #(.T(e_t)) i1 (.w(w));
endmodule
