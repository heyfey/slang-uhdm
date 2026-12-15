module top ();
  virtual class C;
    typedef logic [7:0] int_t;
    pure virtual task f(output int_t a, ref int_t b, inout int_t c);
  endclass
endmodule
