package pk;
  class c;
    typedef logic [7:0] b_t;
    function int f(); b_t x; x = 1; return x; endfunction
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
