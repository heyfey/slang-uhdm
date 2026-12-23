module inner #(parameter type T = logic) (input T d, output T q, output logic [7:0] w);
  assign q = d;
  assign w = $bits(T);
endmodule
module dut(input int d, output int q, output logic [7:0] w);
  inner #(int) i1 (.d(d), .q(q), .w(w));
endmodule
