package p;
  class o #(type T=int);
  endclass
  class g #(type T=int);
    T m;
    extern function void sf(int c);
  endclass
  function void g::sf(int c);
  endfunction
endpackage
module top; endmodule
