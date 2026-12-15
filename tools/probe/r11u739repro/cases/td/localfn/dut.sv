package p;
  function automatic int w(int n);
    return n * 2;
  endfunction
  typedef bit unsigned [w(32)-1:0] T;
  class C;
    function void get();
      T v;
      v = 0;
    endfunction
  endclass
endpackage
module top;
endmodule
