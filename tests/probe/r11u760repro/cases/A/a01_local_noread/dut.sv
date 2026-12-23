package p;
  class res #(type T=int);
    T v;
    function T read(); return v; endfunction
  endclass
  class comp;
    int detail;
    function void get();
      res#(int) x;
    endfunction
  endclass
endpackage
module top;
endmodule
