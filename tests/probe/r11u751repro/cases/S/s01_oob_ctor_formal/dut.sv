package p;
  class g #(type T=int);
    T m;
    extern function new(g::T c);
  endclass
  function g::new(g::T c);
    m = c;
  endfunction
endpackage
module top; endmodule
