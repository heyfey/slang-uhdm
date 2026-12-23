package p;
  typedef bit [3:0] f_t;
  function automatic int dbl(int v);
    return v * 2;
  endfunction
  parameter f_t A = (1<<1);
  parameter f_t E = (1<<2);
  parameter f_t B = dbl(3);
endpackage
import p::*;
module top;
  function void m(f_t x);
    case (x)
      A: $display("a");
      B: $display("b");
    endcase
  endfunction
  initial m(1);
endmodule
