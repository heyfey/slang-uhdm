package pk;
  class c;
    typedef bit signed [3:0] s_t;
    function int f(); s_t x; x = -1; return x; endfunction
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
