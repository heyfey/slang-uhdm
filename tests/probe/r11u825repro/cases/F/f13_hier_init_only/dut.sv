// § forInitPathBaseLhs825: a child instance's variable as the for-init target, the loop counted by a local
module sub; int x; endmodule
module top(output int o);
  sub u();
  initial begin o = 0; for (u.x = 0; o < 2; o++) o = o; end
endmodule
