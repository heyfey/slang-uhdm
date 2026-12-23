class C;
  int r;
  function new(int a = 1, int b = 2); r = a + b; endfunction
endclass
module top;
  C o;
  initial o = new(, 5);
endmodule
