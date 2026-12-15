package p;
  class k; endclass
  class g #(type T=string);
    T m;
    extern function new(g::T c);
    extern function g::T gc();
    extern function void sl();
  endclass
  function g::new(g::T c);
    m = c;
  endfunction
  function g::T g::gc();
    return m;
  endfunction
  function void g::sl();
    g::T c;
    m = c;
  endfunction
endpackage
module top; endmodule
