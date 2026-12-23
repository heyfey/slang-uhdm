package p;
  class lru #(type K=int);
    extern function void f();
  endclass
  function void lru::f();
    int n;
    int loc[K];
    foreach (loc[key]) n++;
  endfunction
endpackage
module top;
  p::lru#(int) l;
  initial l = new;
endmodule
