module top ();
  interface class ihello;
    typedef logic [3:0] int_t;
    pure virtual function void hello(int_t val);
  endclass
endmodule
