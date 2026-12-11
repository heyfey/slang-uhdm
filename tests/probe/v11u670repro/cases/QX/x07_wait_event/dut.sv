class C;
  event e;
  extern task t(int a);
endclass
task C::t(int a);
  int b;
  b = a;
  wait (b > 1);
  @(e);
  if (b) b--;
endtask
module top;
  initial begin C c = new; c.t(2); end
endmodule
