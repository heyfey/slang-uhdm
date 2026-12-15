package p;
  class g #(type T=int);
    T m;
    extern function new(T c);
  endclass
  function g::new(T c);
    m = c;
  endfunction
endpackage
module top; endmodule
