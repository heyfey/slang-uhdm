class C;
  static task t(output int o); o = 5; endtask
endclass
module top(output int r);
  initial C::t(r);
endmodule
