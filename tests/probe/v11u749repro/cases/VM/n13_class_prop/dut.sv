module top ();
  interface class ic;
    typedef int T;
  endclass
  class C;
    ic::T p;
  endclass
endmodule
