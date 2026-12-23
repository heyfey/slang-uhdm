package p;
  typedef struct packed { bit [1:0] a; bit [1:0] b; } f_t;
  parameter f_t A = (1<<1);
  parameter f_t E = (1<<2);
  parameter f_t B = E+2;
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
