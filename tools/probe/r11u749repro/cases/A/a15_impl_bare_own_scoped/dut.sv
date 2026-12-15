module top ();
  interface class ihello;
    typedef int int_t;
    pure virtual function void hello(ihello::int_t val);
  endclass
endmodule
