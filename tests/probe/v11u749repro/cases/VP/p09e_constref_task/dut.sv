module top ();
  virtual class C;
    typedef int T;
    pure virtual task t(const ref T a);
  endclass
endmodule
