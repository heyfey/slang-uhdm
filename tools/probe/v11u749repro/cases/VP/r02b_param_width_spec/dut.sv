module top ();
  virtual class C #(int W = 4);
    typedef logic [W-1:0] T;
    pure virtual function void f(T a);
  endclass
  class D extends C#(8);
    virtual function void f(logic [7:0] a);
    endfunction
  endclass
  D d;
endmodule
