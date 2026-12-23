package p;
  class g #(type T=int);
    T m;
    extern function void sf(T c);
  endclass
  function void g::sf(T c);
    m = c;
  endfunction
endpackage
module top; endmodule
