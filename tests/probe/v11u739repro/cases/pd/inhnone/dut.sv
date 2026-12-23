package pk;
  typedef bit [31:0] addr_t;
  class base_c;
    addr_t lo;
  endclass
  class kid_c extends base_c;
    function void f();
      lo = 1;
    endfunction
  endclass
endpackage
module top;
endmodule
