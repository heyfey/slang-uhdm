package p;
  typedef bit [3:0] f_t;
  parameter f_t A = (1<<1);
  parameter f_t E = (1<<2);
  parameter f_t B = E+2;
endpackage
import p::*;
module top;
  task m(f_t x);
    case (x)
      A: $display("a");
      B: $display("b");
    endcase
  endtask
  initial m(1);
endmodule
