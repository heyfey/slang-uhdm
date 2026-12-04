module top;
  int r;
  task automatic t(int a = 1, int b = 2); r = a + b; endtask
  initial t(, 5);
endmodule
