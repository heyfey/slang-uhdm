package p;
  typedef bit unsigned [64-1:0] T;
endpackage
package q;
  import p::*;
  class C;
    function void get();
      T v;
      T w;
      v = 0;
    endfunction
  endclass
endpackage
module top;
endmodule
