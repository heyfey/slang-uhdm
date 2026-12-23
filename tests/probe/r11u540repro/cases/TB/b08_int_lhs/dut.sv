module inner #(parameter type T = logic) (input T d, output int n);
  assign n = $bits(T);
endmodule
module dut(input logic [11:0] d, output int n);
  inner #(logic [11:0]) u (.d(d), .n(n));
endmodule
