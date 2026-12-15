package p;
  parameter int W = 64;
  typedef bit unsigned [W-1:0] T;
  class C;
    function void get();
      T v;
      v = 0;
    endfunction
  endclass
endpackage
module top;
endmodule
