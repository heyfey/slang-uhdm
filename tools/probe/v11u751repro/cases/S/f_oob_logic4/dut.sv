package p;
  class g #(type T=logic [3:0]);
    T m;
    extern function void sf(g::T c);
  endclass
  function void g::sf(g::T c);
    m = c;
  endfunction
endpackage
module top; endmodule
