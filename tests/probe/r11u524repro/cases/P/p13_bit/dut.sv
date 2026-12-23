module inner #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module dut(input bit [9:0] d, output bit [9:0] q);
  inner #(bit [9:0]) i1 (.d(d), .q(q));
endmodule
