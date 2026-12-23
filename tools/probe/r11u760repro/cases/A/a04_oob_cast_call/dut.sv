package p;
  class res #(type T=int);
    T v;
    function T read(); return v; endfunction
  endclass
  class comp;
    int detail;
    extern function void get();
  endclass
  function void comp::get();
    res#(int) x;
    detail = x.read();
  endfunction
endpackage
module top;
endmodule
