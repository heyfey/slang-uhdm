package p;
  function automatic int f (int a, int b = 3); return a + b; endfunction
  class k;
    function int c (int x); return f(x); endfunction
  endclass
endpackage
module top; endmodule
