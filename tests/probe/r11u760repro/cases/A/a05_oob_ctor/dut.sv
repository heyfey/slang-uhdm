package p;
  class res #(type T=int);
    T v;
    function T read(); return v; endfunction
  endclass
  class comp;
    int detail;
    extern function new();
  endclass
  function comp::new();
    res#(int) x;
    detail = x.read();
  endfunction
endpackage
module top;
endmodule
