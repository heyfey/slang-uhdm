package q;
  typedef bit [3:0] f_t;
endpackage
package p;
  parameter q::f_t A = (1<<1);
  parameter q::f_t E = (1<<2);
  parameter q::f_t B = E+2;
endpackage
import p::*;
module top;
  function void m(q::f_t x);
    case (x)
      A: $display("a");
      B: $display("b");
    endcase
  endfunction
  initial m(1);
endmodule
