package p;
  class g #(type T=int);
    T m;
    extern function void sf(g#(int)::T c);
  endclass
  function void g::sf(g#(int)::T c);
  endfunction
endpackage
module top; endmodule
