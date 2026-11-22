package p;
  class c;
    function void f;
      input int a;
      int k = a;
      if (k) k = 2;
    endfunction
  endclass
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
