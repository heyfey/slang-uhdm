module top ();
  interface class ihello;
    typedef int int_t;
  endclass
  class Hello;
    function void hello(ihello::int_t val);
    endfunction
  endclass
endmodule
