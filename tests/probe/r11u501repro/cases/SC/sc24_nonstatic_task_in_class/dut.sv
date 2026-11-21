class C;
  static int n;
  static task t(int a); n = a; endtask
  task run(); C::t(4); endtask
endclass
module top;
  initial begin C c = new; c.run(); end
endmodule
