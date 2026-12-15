package p;
  typedef bit unsigned [64-1:0] T;
  class C;
    T v;
    function void get();
      T w;
      w = v;
    endfunction
  endclass
endpackage
module top;
endmodule
