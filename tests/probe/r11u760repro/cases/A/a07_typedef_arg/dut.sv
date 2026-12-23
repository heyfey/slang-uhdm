package p;
  typedef logic signed [63:0] integral_t;
  class res #(type T=int);
    T v;
    function T read(); return v; endfunction
  endclass
  class comp;
    integral_t detail;
    function void get();
      res#(integral_t) x;
      detail = x.read();
    endfunction
  endclass
endpackage
module top;
endmodule
