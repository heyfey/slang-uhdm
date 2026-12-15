package p;
  class o #(type T=int);
  endclass
  class g #(type T=int);
    T m;
    extern function void sf(o::T c);
  endclass
  function void g::sf(o::T c);
  endfunction
endpackage
module top; endmodule
