package p;
  class base;
    typedef enum bit [1:0] {X0, X1, X2} st_t;
  endclass
  class leaf extends base;
  endclass
  function automatic int f(leaf::st_t s);
    return s;
  endfunction
endpackage
module top;
  int r;
  initial r = 0;
endmodule
