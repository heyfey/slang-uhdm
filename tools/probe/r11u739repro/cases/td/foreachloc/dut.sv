package p;
  typedef bit unsigned [64-1:0] T;
  class C;
    function void get();
      T a[4];
      T w;
      foreach (a[i]) w = a[i];
    endfunction
  endclass
endpackage
module top;
endmodule
