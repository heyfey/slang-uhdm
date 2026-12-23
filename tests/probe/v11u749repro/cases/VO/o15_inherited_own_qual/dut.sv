module top ();
  interface class i1;
    typedef int T;
  endclass
  interface class i2 extends i1;
  endclass
  class C;
    function void f(i1::T a);
    endfunction
  endclass
endmodule
