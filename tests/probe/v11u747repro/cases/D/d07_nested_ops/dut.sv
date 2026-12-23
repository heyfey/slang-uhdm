package p;
  parameter int W = 8;
  class c;
    function void f(int a = W * 2 + 1);
    endfunction
  endclass
endpackage
module top;
endmodule
