package p;
  class g #(type T=int);
    T m;
    typedef T tt;
    extern function void sf(g::tt c);
  endclass
  function void g::sf(g::tt c);
  endfunction
endpackage
module top; endmodule
