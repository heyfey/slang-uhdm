module inner #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module dut(input shortint d, output shortint q);
  inner #(shortint) u_in (.d(d), .q(q));
endmodule
