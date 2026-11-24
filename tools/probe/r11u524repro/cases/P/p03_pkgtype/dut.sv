package p;
  typedef logic [5:0] w_t;
endpackage
module inner #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module dut(input logic [5:0] d, output logic [5:0] q);
  inner #(p::w_t) i1 (.d(d), .q(q));
endmodule
