package p;
  class g #(type T=int);
    T m;
    extern function void sf(int a, g::T c);
  endclass
  function void g::sf(int a, g::T c);
    m = c;
  endfunction
endpackage
module top; endmodule
