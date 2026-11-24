module inner #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module dut(input int d, output int q);
  inner #(int) i1 (.d(d), .q(q));
endmodule
