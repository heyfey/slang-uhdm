package p;
  parameter int W = 8;
  function automatic int g(int x); return x; endfunction
  class c;
    function void f(int a = g(W));
    endfunction
  endclass
endpackage
module top;
endmodule
