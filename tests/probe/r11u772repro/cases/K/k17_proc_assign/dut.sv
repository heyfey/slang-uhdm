package p;
  typedef bit [3:0] f_t;
  parameter f_t A = (1<<1);
  parameter f_t E = (1<<2);
  parameter f_t B = E+2;
endpackage
import p::*;
module top;
  function f_t m(f_t x);
    f_t y;
    y = B;
    return y;
  endfunction
  initial $display(m(1));
endmodule
