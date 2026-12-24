// § forInitPathBaseLhs825: a `$root` path to a logic vector as the for-init target (the twin of fa2_root)
module top(output int o);
  logic [3:0] i;
  initial begin o = 0; for ($root.top.i = 0; $root.top.i < 3; $root.top.i++) o++; end
endmodule
