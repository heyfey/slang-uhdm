package p;
  typedef bit [3:0] f_t;
  localparam f_t A = (1<<1);
  localparam f_t E = (1<<2);
  localparam f_t B = E+2;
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
