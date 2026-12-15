package p;
  class g #(type T=int);
    T m;
    extern function void sc();
  endclass
  function void g::sc();
    g::T c;
    m = c;
  endfunction
endpackage
module top; endmodule
