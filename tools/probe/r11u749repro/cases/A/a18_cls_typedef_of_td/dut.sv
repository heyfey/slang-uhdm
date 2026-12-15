module top ();
  typedef int base_t;
  interface class ihello;
    typedef base_t int_t;
    pure virtual function void hello(int_t val);
  endclass
endmodule
