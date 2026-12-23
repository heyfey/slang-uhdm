package p;
  typedef bit unsigned [64-1:0] T;
  class C;
    int m[T];
    function void get();
      T w;
      foreach (m[k]) w = k;
    endfunction
  endclass
endpackage
module top;
endmodule
