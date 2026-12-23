package pk;
  class c;
    typedef bit b_t;
    function b_t f(); return 1'b1; endfunction
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
