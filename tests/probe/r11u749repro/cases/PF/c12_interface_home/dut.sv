interface ifc ();
  interface class ic;
    typedef int int_t;
    pure virtual function void f(int_t v);
  endclass
endinterface
module top ();
  ifc u ();
endmodule
