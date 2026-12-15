module top ();
  virtual class C;
    typedef logic [3:0] T;
    pure virtual function void f(T a = 4'd3);
  endclass
endmodule
