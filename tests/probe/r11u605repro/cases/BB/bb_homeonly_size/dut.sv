package p;
  function void f();
    int y;
    int x[$];
    int q[$];
    y = q.size;
  endfunction
endpackage
module top;
  import p::*;
endmodule
