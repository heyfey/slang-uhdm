module top ();
  virtual class C;
    typedef int T;
    pure virtual function void f(T a);
    pure virtual function void g(T b);
  endclass
  class D extends C;
    virtual function void f(T a);
    endfunction
    virtual function void g(T b);
    endfunction
  endclass
  D d;
endmodule
