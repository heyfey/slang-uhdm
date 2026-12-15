module top ();
  interface class ihello;
    typedef int int_t;
    pure virtual function void hello(int_t val);
    pure virtual function void bye(int_t val);
  endclass
endmodule
