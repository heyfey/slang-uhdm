// § forInitPathBaseLhs825: an element of a child instance's array as the for-init target
module sub; int x [2]; endmodule
module top(output int o);
  sub u();
  initial begin o = 0; for (u.x[0] = 0; u.x[0] < 2; u.x[0]++) o++; end
endmodule
