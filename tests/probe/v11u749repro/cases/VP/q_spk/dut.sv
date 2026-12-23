module top ();
  virtual class C;
    typedef struct packed { logic [1:0] x; } T;
    pure virtual function void f(T a);
  endclass
endmodule
