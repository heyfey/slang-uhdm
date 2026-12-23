package p;
  class g #(type T=int);
    T m;
    extern function g::T gc();
  endclass
  function g::T g::gc();
    return m;
  endfunction
endpackage
module top; endmodule
