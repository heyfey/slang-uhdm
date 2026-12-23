package p;
  class res #(type T=int);
    T v;
    function T read(); return v; endfunction
  endclass
  class comp;
    int detail;
    function void get();
      res#(int) x;
      detail = x.read();
    endfunction
  endclass
endpackage
module top;
  import p::*;
  comp c;
  initial begin c = new; c.get(); end
endmodule
