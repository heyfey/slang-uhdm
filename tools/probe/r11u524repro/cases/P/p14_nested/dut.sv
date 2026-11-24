module leaf #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module inner #(parameter type T = logic) (input T d, output T q);
  leaf #(T) l (.d(d), .q(q));
endmodule
module dut(input logic [11:0] d, output logic [11:0] q);
  inner #(logic [11:0]) i1 (.d(d), .q(q));
endmodule
