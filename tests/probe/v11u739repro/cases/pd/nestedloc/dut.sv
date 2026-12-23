package pk;
  typedef bit [11:0] idx_t;
  class outer_c;
    idx_t o;
    class inner_c;
      function void f();
        idx_t i1;
        idx_t i2;
        i1 = i2;
      endfunction
    endclass
  endclass
endpackage
module top;
endmodule
