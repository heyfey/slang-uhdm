package p;
  parameter int W = 8;
  virtual class c;
    typedef int w_t;
    virtual function void f(w_t a = W);
    endfunction
  endclass
endpackage
module top; endmodule
