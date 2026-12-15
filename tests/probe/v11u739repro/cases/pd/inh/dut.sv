package pk;
  typedef bit [31:0] addr_t;
  class base_c;
    addr_t lo;
  endclass
  class kid_c extends base_c;
    addr_t hi;
    function void f();
      hi = lo;
    endfunction
  endclass
endpackage
module top;
endmodule
