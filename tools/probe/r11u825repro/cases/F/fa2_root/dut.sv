// § forInitPathBaseLhs825: a `$root` path as the for-init target
module top(output int o);
  int i;
  initial begin o = 0; for ($root.top.i = 0; $root.top.i < 3; $root.top.i++) o++; end
endmodule
