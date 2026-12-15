package p;
  class g #(type T=real);
    T m;
    extern function void sf(g::T c);
  endclass
  function void g::sf(g::T c);
    m = c;
  endfunction
endpackage
module top; endmodule
