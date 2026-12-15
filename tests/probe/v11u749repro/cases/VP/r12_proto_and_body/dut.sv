module top ();
  virtual class C;
    typedef logic [3:0] T;
    pure virtual function void f(T a);
    virtual function void g(T a);
    endfunction
  endclass
endmodule
