module inner #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module dut(input logic [7:0] d, output logic [7:0] q);
  typedef logic [7:0] byte_t;
  inner #(byte_t) i1 (.d(d), .q(q));
endmodule
