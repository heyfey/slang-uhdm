// § forInitPathBaseLhs825: the hierarchical twin of fa1_pkg (a child instance instead of a package)
module pv; int x; endmodule
module top(output int o);
  pv u();
  initial begin o = 0; for (u.x = 0; u.x < 3; u.x++) o++; end
endmodule
