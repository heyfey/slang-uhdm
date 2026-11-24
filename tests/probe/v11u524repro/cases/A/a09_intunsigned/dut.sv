module inner #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module dut(input int unsigned d, output int unsigned q);
  inner #(int unsigned) u_in (.d(d), .q(q));
endmodule
