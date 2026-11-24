module inner #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module dut(input logic [5:0] d, output logic [5:0] q);
  inner #(type(d)) u_in (.d(d), .q(q));
endmodule
