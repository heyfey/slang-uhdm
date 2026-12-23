package p;
  class g #(type T=int);
    T m;
    function void sc(g::T c);
      m = c;
    endfunction
  endclass
endpackage
module top; endmodule
