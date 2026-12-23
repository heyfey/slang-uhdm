module inner #(parameter type T = logic [3:0]) (input T d, output T q, output logic [7:0] w);
  assign q = d;
  assign w = $bits(T);
endmodule
module dut(input logic [3:0] d, output logic [3:0] q, output logic [7:0] w);
  inner i1 (.d(d), .q(q), .w(w));
endmodule
