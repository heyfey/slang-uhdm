// § forInitPathBaseLhs825: a hierarchical name into a child instance as the for-init target
module sub; int x; endmodule
module top(output int o);
  sub u();
  initial begin o = 0; for (u.x = 0; u.x < 2; u.x++) o++; end
endmodule
