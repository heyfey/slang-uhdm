package p;
  class g #(type T=int);
    T m;
    extern function new(g::T c);
    extern function g::T gc();
  endclass
  function g::new(g::T c);
    m = c;
  endfunction
  function g::T g::gc();
    return m;
  endfunction
  g #(byte) gb;
endpackage
module top; endmodule
