module top ();
  interface class ic #(type T = int);
    typedef logic [3:0] int_t;
    pure virtual function void f(int_t v, T w);
  endclass
  class K implements ic #(bit);
    virtual function void f(ic#(bit)::int_t v, bit w);
    endfunction
  endclass
endmodule
