module top ();
  virtual class C;
    typedef shortint s_t;
    typedef longint l_t;
    typedef bit signed [2:0] b_t;
    pure virtual function void f(s_t a, l_t b, b_t c);
  endclass
endmodule
