package p;
  parameter int W = 8;
  class c;
    function void f(int a = $clog2(W));
    endfunction
  endclass
endpackage
module top;
endmodule
