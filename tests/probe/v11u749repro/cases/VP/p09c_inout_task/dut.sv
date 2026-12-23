module top ();
  virtual class C;
    typedef int T;
    pure virtual task t(inout T a);
  endclass
endmodule
