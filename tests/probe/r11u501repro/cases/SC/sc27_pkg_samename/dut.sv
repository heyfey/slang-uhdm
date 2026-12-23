package C;
  function int f(int a); return a + 5; endfunction
endpackage
module top(output int r);
  initial r = C::f(3);
endmodule
