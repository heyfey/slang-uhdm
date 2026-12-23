module top ();
  virtual class C;
    typedef int T;
    pure virtual task t(ref T a);
  endclass
endmodule
