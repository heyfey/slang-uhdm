module top ();
  class ihello;
    typedef int int_t;
  endclass
  class Hello extends ihello;
    function void hello(ihello::int_t val);
    endfunction
  endclass
endmodule
