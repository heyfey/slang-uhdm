class C;
  localparam int K = 3;
  static task t(output int a); a = K; endtask
endclass
module top(output int r);
  initial C::t(r);
endmodule
