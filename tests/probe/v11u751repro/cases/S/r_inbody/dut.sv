package p;
  class g #(type T=int);
    T m;
    function g::T gc();
      return m;
    endfunction
  endclass
endpackage
module top; endmodule
