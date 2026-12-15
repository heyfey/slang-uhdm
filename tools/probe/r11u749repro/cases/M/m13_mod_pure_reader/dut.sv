module top ();
  interface class ic;
    typedef int T;
  endclass
  interface class jc;
    pure virtual function void g(ic::T a);
  endclass
endmodule
