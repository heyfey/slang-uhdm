package p;
  typedef bit [3:0] f_t;
  parameter f_t A = (1<<1);
  parameter f_t E = (1<<2);
  parameter f_t B = E+2;
endpackage
import p::*;
class c;
  function void m(f_t x);
    case (x)
      A: $display("a");
      B: $display("b");
    endcase
  endfunction
endclass
module top;
  c o;
  initial begin
    o = new;
    o.m(1);
  end
endmodule
