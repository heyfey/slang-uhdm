module top ();
  interface class ihello;
    typedef int int_t;
  endclass
  class Hello implements ihello;
    virtual function void hello(ihello::int_t val);
    endfunction
  endclass
endmodule
