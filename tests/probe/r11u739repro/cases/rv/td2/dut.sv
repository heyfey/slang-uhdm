package p;
  typedef bit unsigned [64-1:0] T;
  class C;
    function T f();
      f = 0;
      f = f + 1;
    endfunction
  endclass
endpackage
module top;
endmodule
