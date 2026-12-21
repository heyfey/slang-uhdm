package p;
  typedef bit [3:0] f_t;
  parameter f_t E = (1<<2);
endpackage
import p::*;
module sub #(parameter f_t A = (1<<1), parameter f_t B = E+2) ();
  function void m(f_t x);
    case (x)
      A: $display("a");
      B: $display("b");
    endcase
  endfunction
  initial m(1);
endmodule
module top;
  sub u0();
  sub #(.B(E+3)) u1();
endmodule
