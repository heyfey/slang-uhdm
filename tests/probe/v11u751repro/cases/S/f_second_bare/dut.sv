package p;
  class g #(type T=int);
    T m;
    extern function void sf(int a, T c);
  endclass
  function void g::sf(int a, T c);
    m = c;
  endfunction
endpackage
module top; endmodule
