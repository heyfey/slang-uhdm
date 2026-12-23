package p;
  function automatic int f(int a = 1, int b = 2); return a + b; endfunction
endpackage
module top;
  int r;
  initial r = p::f(, 5);
endmodule
