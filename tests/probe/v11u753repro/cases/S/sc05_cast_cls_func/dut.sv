package p;
  class c;
    function int f(int n);
      typedef logic [3:0] it_t;
      return it_t'(n);
    endfunction
  endclass
endpackage
module top;
  import p::*;
endmodule
