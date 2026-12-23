module top ();
  interface class ihello;
    typedef int int_t;
    pure virtual function void hello(int_t v1, int_t v2);
  endclass
endmodule
