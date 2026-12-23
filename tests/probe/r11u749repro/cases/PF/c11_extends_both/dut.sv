module top ();
  interface class ihello;
    typedef int int_t;
    pure virtual function void hello(int_t val);
  endclass
  interface class ihello_ex extends ihello;
    typedef byte b_t;
    pure virtual function void hello_ex(int_t v1, b_t v2);
  endclass
endmodule
