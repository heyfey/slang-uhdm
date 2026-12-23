package p;
  parameter int W = 8;
  class c;
    function void f(int a = W);
    endfunction
  endclass
endpackage
module top;
  import p::*;
endmodule
