package p;
  class res #(type T=int);
    T v;
    function T read(); return v; endfunction
  endclass
  class comp;
    int detail;
    function void get(res#(int) r);
      res#(int) x;
      void'($cast(x, r));
    endfunction
  endclass
endpackage
module top;
endmodule
