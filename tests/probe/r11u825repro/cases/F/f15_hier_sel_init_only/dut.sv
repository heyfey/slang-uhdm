// § forInitPathBaseLhs825: an element of a child instance's array as the for-init target, the loop counted by a local
module sub; int x [2]; endmodule
module top(output int o);
  sub u();
  initial begin o = 0; for (u.x[1] = 0; o < 2; o++) o = o; end
endmodule
