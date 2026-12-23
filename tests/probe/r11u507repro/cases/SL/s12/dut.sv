package p;
  class c;
    function void f;
      static bit first = 1;
      int k = 2;
      if (first) k = 3;
    endfunction
  endclass
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
