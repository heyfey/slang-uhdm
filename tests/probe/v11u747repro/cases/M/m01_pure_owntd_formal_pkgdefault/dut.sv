package p;
  parameter int W = 8;
  virtual class c;
    typedef int w_t;
    pure virtual function void f(w_t a = W);
  endclass
endpackage
module top; endmodule
